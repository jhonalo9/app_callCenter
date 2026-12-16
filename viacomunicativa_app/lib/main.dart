import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

void main() => runApp(const ViaComunicativaApp());

class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}

class ApiClient {
  static const String _envBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8080',
  );
  static final String baseUrl = _envBaseUrl.endsWith('/')
      ? _envBaseUrl.substring(0, _envBaseUrl.length - 1)
      : _envBaseUrl;

  final HttpClient _client = HttpClient()
    ..connectionTimeout = const Duration(seconds: 15);

  Future<Map<String, dynamic>> login(String identifier, String password) {
    return _request(
      'POST',
      '/api/auth/login',
      body: {'identifier': identifier, 'password': password},
    );
  }

  Future<Map<String, dynamic>> changePassword(
    String token,
    String currentPassword,
    String newPassword,
  ) {
    return _request(
      'POST',
      '/api/auth/change-password',
      token: token,
      body: {'current_password': currentPassword, 'new_password': newPassword},
    );
  }

  Future<Map<String, dynamic>> changeEmailPassword(
    String token,
    String domain,
    String email,
    String newPassword,
  ) {
    return _request(
      'POST',
      '/api/cpanel/email-password',
      token: token,
      body: {'domain': domain, 'email': email, 'new_password': newPassword},
    );
  }

  Future<Map<String, dynamic>> changeCpanelAccountPassword(
    String token,
    String domain,
    String currentPassword,
    String newPassword,
  ) {
    return _request(
      'POST',
      '/api/cpanel/account-password',
      token: token,
      body: {
        'domain': domain,
        'current_password': currentPassword,
        'new_password': newPassword,
      },
    );
  }

  Future<Map<String, dynamic>> setCpanelSuspended(
    String token,
    String domain,
    String currentPassword,
    bool suspend,
  ) {
    return _request(
      'POST',
      suspend ? '/api/cpanel/suspend' : '/api/cpanel/unsuspend',
      token: token,
      body: {'domain': domain, 'current_password': currentPassword},
    );
  }

  Future<Map<String, dynamic>> me(String token) {
    return _request('GET', '/api/me', token: token);
  }

  Future<Map<String, dynamic>> domains(String token) {
    return _request('GET', '/api/domains', token: token);
  }

  Future<Map<String, dynamic>> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
    String? token,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    try {
      final req = await _client
          .openUrl(method, uri)
          .timeout(const Duration(seconds: 15));
      req.headers.set(HttpHeaders.acceptHeader, 'application/json');
      if (token != null && token.isNotEmpty) {
        req.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
      }
      if (body != null) {
        req.headers.contentType = ContentType.json;
        req.write(jsonEncode(body));
      }
      final res = await req.close().timeout(const Duration(seconds: 20));
      final text = await utf8.decoder.bind(res).join();
      Map<String, dynamic> data;
      try {
        final decoded = jsonDecode(text);
        data = decoded is Map<String, dynamic>
            ? decoded
            : {'ok': false, 'message': 'Respuesta inválida del servidor.'};
      } catch (_) {
        data = {'ok': false, 'message': 'Respuesta inválida del servidor.'};
      }
      if (res.statusCode >= 400 || data['ok'] == false) {
        throw ApiException(
          (data['message'] ?? 'Error del servidor (${res.statusCode}).')
              .toString(),
        );
      }
      return data;
    } on ApiException {
      rethrow;
    } on SocketException {
      throw ApiException(
        'No se pudo conectar con $baseUrl. Verifica que el backend esté activo.',
      );
    } on TimeoutException {
      throw ApiException('El servidor tardó demasiado en responder.');
    } on HttpException {
      throw ApiException('Error de conexión con el servidor.');
    } catch (_) {
      throw ApiException('No se pudo completar la solicitud.');
    }
  }
}

// =====================================================================
//  COLORES
// =====================================================================
class AppColors {
  static const bg = Color(0xFFF3F5FA);
  static const ink = Color(0xFF0F172A);
  static const muted = Color(0xFF8A97AD);
  static const subtitle = Color(0xFF9FB0D0);
  static const fieldBg = Color(0xFFF5F8FD);
  static const fieldBorder = Color(0xFFDFE6F1);
  static const primary = Color(0xFF2563EB);
  static const pink = Color(0xFFEC4899);
  static const purple = Color(0xFF8B5CF6);
  static const reqBg = Color(0xFFEAF2FF);
  static const reqBorder = Color(0xFFD2E2FA);
  static const disabledBtn = Color(0xFFDDE3EE);
  static const disabledText = Color(0xFF9AA8C0);
  static const segment = Color(0xFFE3E8F0);
  static const green = Color(0xFF10B981);
  static const orange = Color(0xFFF59E0B);
  static const red = Color(0xFFEF4444);
}

// =====================================================================
//  MODELOS + ESTADO
// =====================================================================
class Service {
  final String name;
  final String provider;
  final IconData icon;
  final bool active;
  DateTime? lastChange;

  Service(
    this.name,
    this.provider,
    this.icon, {
    this.active = true,
    this.lastChange,
  });
}

class Site {
  final String domain;
  final String name;
  final bool online;
  final List<Service> services;
  final Map<String, dynamic> data;
  Site(
    this.domain,
    this.name,
    this.online,
    this.services, {
    this.data = const {},
  });
}

class ActivityItem {
  final String title;
  final String subtitle;
  final DateTime date;
  ActivityItem(this.title, this.subtitle, this.date);
}

String _docValue(Object? value, {String fallback = '—'}) {
  if (value == null) return fallback;
  if (value is bool) return value ? 'Sí' : 'No';
  final text = value.toString().trim();
  return text.isEmpty ? fallback : text;
}

String _docDate(Object? value, {String fallback = '—'}) {
  final raw = _docValue(value, fallback: '');
  if (raw.isEmpty) return fallback;
  final parsed = DateTime.tryParse(raw);
  if (parsed == null) return raw;
  final day = parsed.day.toString().padLeft(2, '0');
  final month = parsed.month.toString().padLeft(2, '0');
  final year = parsed.year.toString();
  final hour = parsed.hour.toString().padLeft(2, '0');
  final minute = parsed.minute.toString().padLeft(2, '0');
  if (parsed.hour == 0 && parsed.minute == 0 && parsed.second == 0) {
    return '$day/$month/$year';
  }
  return '$day/$month/$year $hour:$minute';
}

String _xmlEscape(String value) {
  final cleaned = value.replaceAll(RegExp(r'[\x00-\x08\x0B\x0C\x0E-\x1F]'), '');
  return cleaned
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;')
      .replaceAll("'", '&apos;');
}

String _docRuns(
  String text, {
  bool bold = false,
  int size = 17,
  String? color,
}) {
  final lines = text.split('\n');
  final buffer = StringBuffer();
  for (var i = 0; i < lines.length; i++) {
    if (i > 0) buffer.write('<w:br/>');
    final props = StringBuffer();
    if (bold) props.write('<w:b/><w:bCs/>');
    if (color != null) props.write('<w:color w:val="$color"/>');
    props.write('<w:sz w:val="$size"/><w:szCs w:val="$size"/>');
    buffer.write(
      '<w:r><w:rPr>$props</w:rPr>'
      '<w:t xml:space="preserve">${_xmlEscape(lines[i])}</w:t></w:r>',
    );
  }
  return buffer.toString();
}

String _docParagraph(
  String runs, {
  String align = 'left',
  int before = 0,
  int after = 80,
}) {
  return '<w:p><w:pPr><w:spacing w:before="$before" w:after="$after"/>'
      '<w:jc w:val="$align"/></w:pPr>$runs</w:p>';
}

String _docCell(
  String text, {
  required int width,
  bool header = false,
  bool bold = false,
  String? fill,
  int size = 17,
}) {
  final shading = fill == null
      ? ''
      : '<w:shd w:val="clear" w:color="auto" w:fill="$fill"/>';
  return '<w:tc><w:tcPr><w:tcW w:w="$width" w:type="dxa"/>$shading'
      '<w:tcMar><w:top w:w="70" w:type="dxa"/>'
      '<w:left w:w="90" w:type="dxa"/>'
      '<w:bottom w:w="70" w:type="dxa"/>'
      '<w:right w:w="90" w:type="dxa"/></w:tcMar>'
      '<w:vAlign w:val="center"/></w:tcPr>'
      '<w:p><w:pPr><w:spacing w:before="0" w:after="0"/></w:pPr>'
      '${_docRuns(text, bold: header || bold, size: size, color: header ? '1E3A8A' : null)}'
      '</w:p></w:tc>';
}

String _docTableBorders() {
  return '<w:tblBorders>'
      '<w:top w:val="single" w:sz="4" w:space="0" w:color="D1D5DB"/>'
      '<w:left w:val="single" w:sz="4" w:space="0" w:color="D1D5DB"/>'
      '<w:bottom w:val="single" w:sz="4" w:space="0" w:color="D1D5DB"/>'
      '<w:right w:val="single" w:sz="4" w:space="0" w:color="D1D5DB"/>'
      '<w:insideH w:val="single" w:sz="4" w:space="0" w:color="D1D5DB"/>'
      '<w:insideV w:val="single" w:sz="4" w:space="0" w:color="D1D5DB"/>'
      '</w:tblBorders>';
}

String _docTableRow(
  List<String> cells,
  List<int> widths, {
  bool header = false,
  bool firstBold = false,
}) {
  final buffer = StringBuffer('<w:tr>');
  if (header) buffer.write('<w:trPr><w:tblHeader/></w:trPr>');
  for (var i = 0; i < cells.length; i++) {
    buffer.write(
      _docCell(
        cells[i],
        width: widths[i],
        header: header,
        bold: !header && firstBold && i == 0,
        fill: header ? 'DCE6F5' : (firstBold && i == 0 ? 'F2F5FA' : null),
      ),
    );
  }
  buffer.write('</w:tr>');
  return buffer.toString();
}

String _docSection(String title, List<List<String>> rows) {
  const widths = [3400, 6238];
  final table = StringBuffer(
    '<w:tbl><w:tblPr><w:tblW w:w="9638" w:type="dxa"/>'
    '${_docTableBorders()}</w:tblPr>'
    '<w:tblGrid><w:gridCol w:w="3400"/><w:gridCol w:w="6238"/></w:tblGrid>',
  );
  for (final row in rows) {
    table.write(_docTableRow(row, widths, firstBold: true));
  }
  table.write('</w:tbl>');
  final heading = _docParagraph(
    _docRuns(title, bold: true, size: 22, color: '1E40AF'),
    before: 220,
    after: 70,
  );
  return '$heading$table${_docParagraph('', after: 80)}';
}

String _docServices(List<Service> services) {
  final rows = <List<String>>[
    ['Servicio', 'Detalle', 'Estado'],
  ];

  for (final service in services) {
    rows.add([
      service.name,
      _docValue(service.provider),
      service.active ? 'Activo' : 'Inactivo',
    ]);
  }

  if (services.isEmpty) {
    rows.add(['—', 'Sin servicios registrados', '—']);
  }

  const widths = [2400, 4638, 2600];
  final table = StringBuffer(
    '<w:tbl><w:tblPr><w:tblW w:w="9638" w:type="dxa"/>'
    '${_docTableBorders()}</w:tblPr>'
    '<w:tblGrid><w:gridCol w:w="2400"/><w:gridCol w:w="4638"/>'
    '<w:gridCol w:w="2600"/></w:tblGrid>',
  );
  for (var i = 0; i < rows.length; i++) {
    table.write(_docTableRow(rows[i], widths, header: i == 0));
  }
  table.write('</w:tbl>');
  final heading = _docParagraph(
    _docRuns('Servicios', bold: true, size: 22, color: '1E40AF'),
    before: 220,
    after: 70,
  );
  return '$heading$table${_docParagraph('', after: 80)}';
}

Map<String, dynamic>? _asMap(Object? value) {
  if (value is Map) return Map<String, dynamic>.from(value);
  return null;
}

List<Map<String, dynamic>> _asMapList(Object? value) {
  if (value is! List) return const [];
  return value
      .whereType<Map>()
      .map((item) => Map<String, dynamic>.from(item))
      .toList();
}

String _cpanelStatusText(Object? status) {
  return switch (status?.toString()) {
    'ok' => 'Conectado',
    'partial' => 'Parcial',
    'error' => 'Error',
    _ => 'Sin probar',
  };
}

String _formatMb(Object? value) {
  if (value == null) return '—';
  if (value is num) {
    final text = value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(2);
    return '$text MB';
  }
  final text = value.toString().trim();
  return text.isEmpty ? '—' : text;
}

String _docMultiTable(
  String title,
  List<String> headers,
  List<List<String>> rows,
  List<int> widths,
) {
  if (rows.isEmpty) return '';
  final totalWidth = widths.fold<int>(0, (sum, width) => sum + width);
  final grid = widths.map((width) => '<w:gridCol w:w="$width"/>').join();
  final table = StringBuffer(
    '<w:tbl><w:tblPr><w:tblW w:w="$totalWidth" w:type="dxa"/>'
    '${_docTableBorders()}</w:tblPr><w:tblGrid>$grid</w:tblGrid>',
  );
  table.write(_docTableRow(headers, widths, header: true));
  for (final row in rows) {
    table.write(_docTableRow(row, widths));
  }
  table.write('</w:tbl>');
  final heading = _docParagraph(
    _docRuns(title, bold: true, size: 22, color: '1E40AF'),
    before: 220,
    after: 70,
  );
  return '$heading$table${_docParagraph('', after: 80)}';
}

String _docCpanel(Map<String, dynamic> data) {
  final cpanel = _asMap(data['cpanel']);
  if (cpanel == null) return '';

  final rows = <List<String>>[
    ['Conexión', _docValue(cpanel['label'])],
    [
      'Host',
      '${_docValue(cpanel['host'])}:${_docValue(cpanel['port'], fallback: '2083')}',
    ],
    ['Usuario', _docValue(cpanel['username'])],
    ['Estado', _cpanelStatusText(cpanel['status'])],
    ['Última verificación', _docDate(cpanel['last_checked_at'])],
    ['Última sincronización', _docDate(cpanel['last_synced_at'])],
    ['Dominio principal', _docValue(cpanel['primary_domain'])],
  ];

  final quota = _asMap(cpanel['quota']);
  if (quota != null) {
    rows.add(['Espacio usado', _formatMb(quota['used_mb'])]);
    rows.add(['Límite de espacio', _formatMb(quota['limit_mb'])]);
    rows.add([
      'Porcentaje usado',
      quota['percent'] == null ? '—' : '${quota['percent']} %',
    ]);
  }

  final connectionError = _docValue(cpanel['error'], fallback: '');
  if (connectionError.isNotEmpty) {
    rows.add(['Error de conexión', connectionError]);
  }

  final errors = cpanel['sync_errors'];
  if (errors is List && errors.isNotEmpty) {
    rows.add([
      'Advertencias de sincronización',
      errors.map((e) => e.toString()).join('\n'),
    ]);
  }

  final out = StringBuffer(_docSection('cPanel / Hosting real', rows));

  final domains = _asMapList(cpanel['domains']);
  out.write(
    _docMultiTable(
      'Dominios en cPanel',
      ['Dominio', 'Tipo', 'Ruta'],
      domains
          .map(
            (row) => [
              _docValue(row['domain']),
              _docValue(row['type']),
              _docValue(row['docroot']),
            ],
          )
          .toList(),
      [3400, 1800, 4438],
    ),
  );

  final emails = _asMapList(cpanel['emails']);
  out.write(
    _docMultiTable(
      'Correos en cPanel',
      ['Correo', 'Usado', 'Límite'],
      emails
          .map(
            (row) => [
              _docValue(row['email']),
              _formatMb(row['disk_used_mb']),
              _formatMb(row['disk_limit_mb']),
            ],
          )
          .toList(),
      [5600, 1900, 2138],
    ),
  );

  final ssl = _asMapList(cpanel['ssl']);
  out.write(
    _docMultiTable(
      'SSL en cPanel',
      ['Dominio', 'Emisor', 'Vencimiento'],
      ssl
          .map(
            (row) => [
              _docValue(row['domain']),
              _docValue(row['issuer']),
              _docDate(row['valid_until']),
            ],
          )
          .toList(),
      [3400, 3400, 2838],
    ),
  );

  return out.toString();
}

List<int>? _pngDimensions(List<int> bytes) {
  if (bytes.length < 24) return null;
  if (bytes[0] != 0x89 ||
      bytes[1] != 0x50 ||
      bytes[2] != 0x4E ||
      bytes[3] != 0x47) {
    return null;
  }
  int read32(int offset) =>
      (bytes[offset] << 24) |
      (bytes[offset + 1] << 16) |
      (bytes[offset + 2] << 8) |
      bytes[offset + 3];
  final width = read32(16);
  final height = read32(20);
  if (width <= 0 || height <= 0) return null;
  return [width, height];
}

String _docLogoParagraph(List<int> logoBytes) {
  final dimensions = _pngDimensions(logoBytes);
  const widthEmu = 904875;
  final heightEmu = dimensions == null
      ? widthEmu
      : (widthEmu * dimensions[1] / dimensions[0]).round();
  final drawing =
      '<w:r><w:drawing><wp:inline distT="0" distB="0" distL="0" distR="0">'
      '<wp:extent cx="$widthEmu" cy="$heightEmu"/>'
      '<wp:docPr id="1" name="Logo ViaComunicativa"/>'
      '<a:graphic><a:graphicData uri="http://schemas.openxmlformats.org/drawingml/2006/picture">'
      '<pic:pic><pic:nvPicPr><pic:cNvPr id="0" name="logo.png"/><pic:cNvPicPr/></pic:nvPicPr>'
      '<pic:blipFill><a:blip r:embed="rIdLogo"/><a:stretch><a:fillRect/></a:stretch></pic:blipFill>'
      '<pic:spPr><a:xfrm><a:off x="0" y="0"/>'
      '<a:ext cx="$widthEmu" cy="$heightEmu"/></a:xfrm>'
      '<a:prstGeom prst="rect"><a:avLst/></a:prstGeom></pic:spPr></pic:pic>'
      '</a:graphicData></a:graphic></wp:inline></w:drawing></w:r>';
  return _docParagraph(drawing, after: 100);
}

const String _docContentTypesXml =
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
    '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
    '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
    '<Default Extension="xml" ContentType="application/xml"/>'
    '<Default Extension="png" ContentType="image/png"/>'
    '<Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/>'
    '<Override PartName="/word/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.styles+xml"/>'
    '<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>'
    '<Override PartName="/docProps/app.xml" ContentType="application/vnd.openxmlformats-officedocument.extended-properties+xml"/>'
    '</Types>';

const String _docPackageRelsXml =
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
    '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
    '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>'
    '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>'
    '<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/extended-properties" Target="docProps/app.xml"/>'
    '</Relationships>';

const String _docStylesXml =
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
    '<w:styles xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
    '<w:docDefaults>'
    '<w:rPrDefault><w:rPr>'
    '<w:rFonts w:ascii="Calibri" w:hAnsi="Calibri" w:eastAsia="Calibri" w:cs="Calibri"/>'
    '<w:sz w:val="20"/><w:szCs w:val="20"/><w:lang w:val="es-PE"/>'
    '</w:rPr></w:rPrDefault>'
    '<w:pPrDefault><w:pPr><w:spacing w:after="0"/></w:pPr></w:pPrDefault>'
    '</w:docDefaults>'
    '<w:style w:type="paragraph" w:default="1" w:styleId="Normal">'
    '<w:name w:val="Normal"/><w:qFormat/>'
    '</w:style>'
    '</w:styles>';

const String _docAppXml =
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
    '<Properties xmlns="http://schemas.openxmlformats.org/officeDocument/2006/extended-properties"'
    ' xmlns:vt="http://schemas.openxmlformats.org/officeDocument/2006/docPropsVTypes">'
    '<Application>ViaComunicativa</Application>'
    '</Properties>';

List<int> buildSiteDocxBytes(Site site, {List<int>? logoBytes}) {
  final data = site.data;
  final monitoring = data['monitoring'] is Map
      ? Map<String, dynamic>.from(data['monitoring'] as Map)
      : <String, dynamic>{};

  final generatedAt = DateTime.now();
  final generatedLabel =
      '${generatedAt.day.toString().padLeft(2, '0')}/'
      '${generatedAt.month.toString().padLeft(2, '0')}/'
      '${generatedAt.year} '
      '${generatedAt.hour.toString().padLeft(2, '0')}:'
      '${generatedAt.minute.toString().padLeft(2, '0')}';
  final generatedIso = generatedAt.toUtc().toIso8601String();

  final logo = logoBytes == null || logoBytes.isEmpty ? null : logoBytes;
  final body = StringBuffer();

  if (logo != null) {
    body.write(_docLogoParagraph(logo));
  }

  body.write(
    _docParagraph(
      _docRuns(
        'Información del sitio web',
        bold: true,
        size: 36,
        color: '1E3A8A',
      ),
      after: 30,
    ),
  );
  body.write(
    _docParagraph(_docRuns(site.domain, bold: true, size: 24), after: 20),
  );
  body.write(
    _docParagraph(
      _docRuns('Generado el $generatedLabel', size: 17, color: '6B7280'),
      after: 180,
    ),
  );

  body.write(
    _docSection('Datos generales', [
      ['Dominio', site.domain],
      ['Cliente', site.name],
      ['Estado del dominio', _docValue(data['status'])],
      ['Sitio en línea', _docValue(data['online'])],
      ['Mantenimiento', _docValue(data['maintenance_status'])],
      ['Renovación automática', _docValue(data['auto_renew'])],
      ['Precio', _docValue(data['price'])],
      ['Último contacto', _docDate(data['last_contact'])],
      ['Actualizado', _docDate(data['updated_at'])],
    ]),
  );
  body.write(
    _docSection('Fechas', [
      ['Registro', _docDate(data['registration_date'])],
      ['Vencimiento', _docDate(data['expiration_date'])],
      ['Fecha de ejecución', _docDate(data['execution_date'])],
      ['Creado', _docDate(data['created_at'])],
    ]),
  );
  body.write(
    _docSection('Infraestructura', [
      ['Hosting', _docValue(data['hosting_info'] ?? data['provider'])],
      ['Proveedor de hosting', _docValue(data['provider'])],
      ['Registrador del dominio', _docValue(data['registrar'])],
      ['Servidores DNS', _docValue(data['dns_servers'])],
      ['Plugins', _docValue(data['plugins'])],
      ['Licencias', _docValue(data['licenses'])],
    ]),
  );
  body.write(
    _docSection('Contacto', [
      ['Teléfono', _docValue(data['phone'])],
      ['Teléfono de actualización', _docValue(data['update_phone'])],
      ['Correo de contacto', _docValue(data['email'])],
      ['Correos corporativos', _docValue(data['corporate_emails'])],
      ['Correos adicionales', _docValue(data['emails'])],
    ]),
  );
  body.write(
    _docSection('Monitoreo', [
      ['Estado de la web', _docValue(monitoring['status'])],
      ['Última verificación', _docDate(monitoring['last_checked_at'])],
      ['Código HTTP', _docValue(monitoring['http_code'])],
      ['Fallos consecutivos', _docValue(monitoring['consecutive_failures'])],
      ['Error', _docValue(monitoring['error'])],
      ['Última notificación', _docValue(monitoring['last_notified_status'])],
      ['Actualizado', _docDate(monitoring['updated_at'])],
    ]),
  );
  body.write(
    _docSection('Notas', [
      ['Notas del dominio', _docValue(data['domain_notes'])],
      ['Notas de actualización', _docValue(data['update_notes'])],
    ]),
  );
  body.write(_docServices(site.services));
  body.write(_docCpanel(data));

  final documentXml =
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"'
      ' xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"'
      ' xmlns:wp="http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing"'
      ' xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main"'
      ' xmlns:pic="http://schemas.openxmlformats.org/drawingml/2006/picture">'
      '<w:body>$body'
      '<w:sectPr><w:pgSz w:w="11906" w:h="16838"/>'
      '<w:pgMar w:top="1134" w:right="1134" w:bottom="1134" w:left="1134"'
      ' w:header="708" w:footer="708" w:gutter="0"/></w:sectPr>'
      '</w:body></w:document>';

  final documentRels = StringBuffer(
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
    '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
    '<Relationship Id="rIdStyles" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>',
  );
  if (logo != null) {
    documentRels.write(
      '<Relationship Id="rIdLogo" '
      'Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/image" '
      'Target="media/logo.png"/>',
    );
  }
  documentRels.write('</Relationships>');

  final title = _xmlEscape('Información de ${site.domain}');
  final coreXml =
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<cp:coreProperties'
      ' xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties"'
      ' xmlns:dc="http://purl.org/dc/elements/1.1/"'
      ' xmlns:dcterms="http://purl.org/dc/terms/"'
      ' xmlns:dcmitype="http://purl.org/dc/dcmitype/"'
      ' xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">'
      '<dc:title>$title</dc:title>'
      '<dc:creator>ViaComunicativa</dc:creator>'
      '<cp:lastModifiedBy>ViaComunicativa</cp:lastModifiedBy>'
      '<dcterms:created xsi:type="dcterms:W3CDTF">$generatedIso</dcterms:created>'
      '<dcterms:modified xsi:type="dcterms:W3CDTF">$generatedIso</dcterms:modified>'
      '</cp:coreProperties>';

  final archive = Archive()
    ..add(ArchiveFile.string('[Content_Types].xml', _docContentTypesXml))
    ..add(ArchiveFile.string('_rels/.rels', _docPackageRelsXml))
    ..add(ArchiveFile.string('word/document.xml', documentXml))
    ..add(ArchiveFile.string('word/styles.xml', _docStylesXml))
    ..add(
      ArchiveFile.string(
        'word/_rels/document.xml.rels',
        documentRels.toString(),
      ),
    )
    ..add(ArchiveFile.string('docProps/core.xml', coreXml))
    ..add(ArchiveFile.string('docProps/app.xml', _docAppXml));

  if (logo != null) {
    archive.add(ArchiveFile.bytes('word/media/logo.png', logo));
  }

  return ZipEncoder().encodeBytes(archive);
}

Future<File> buildSiteDocx(Site site) async {
  List<int>? logoBytes;
  try {
    final logoData = await rootBundle.load('assets/images/logo.png');
    logoBytes = logoData.buffer.asUint8List();
  } catch (_) {
    logoBytes = null;
  }

  final bytes = buildSiteDocxBytes(site, logoBytes: logoBytes);
  final directory = await getTemporaryDirectory();
  final safeDomain = site.domain.replaceAll(RegExp(r'[^A-Za-z0-9._-]+'), '_');
  final file = File('${directory.path}/informacion_$safeDomain.docx');
  await file.writeAsBytes(bytes, flush: true);
  return file;
}

IconData _iconForService(String name) {
  final value = name.toLowerCase();
  if (value.contains('dominio')) return Icons.language;
  if (value.contains('hosting')) return Icons.dns_outlined;
  if (value.contains('plugin')) return Icons.extension_outlined;
  if (value.contains('correo')) return Icons.mail_outline;
  return Icons.settings_outlined;
}

class AppState extends ChangeNotifier {
  final ApiClient api = ApiClient();

  String userEmail = '';
  String userName = '';
  String? token;
  bool mustChangePassword = false;
  bool loading = false;
  String? loadError;

  final List<Site> sites = [];
  final List<ActivityItem> activity = [];

  bool get isAuthenticated => token != null && token!.isNotEmpty;

  Future<void> signIn(String identifier, String password) async {
    final res = await api.login(identifier, password);
    final newToken = (res['token'] ?? '').toString();
    if (newToken.isEmpty) {
      throw ApiException('El servidor no devolvió un token válido.');
    }
    token = newToken;
    userEmail = (res['identifier'] ?? res['email'] ?? identifier).toString();
    userName = (res['name'] ?? '').toString();
    mustChangePassword = res['must_change_password'] == true;
    sites.clear();
    activity
      ..clear()
      ..insert(
        0,
        ActivityItem(
          'Inicio de sesión',
          'Acceso con usuario y contraseña',
          DateTime.now(),
        ),
      );
    notifyListeners();
    if (!mustChangePassword) {
      await loadData();
    }
  }

  Future<void> changeAccountPassword(
    String currentPassword,
    String newPassword,
  ) async {
    final res = await api.changePassword(
      token ?? '',
      currentPassword,
      newPassword,
    );
    final newToken = (res['token'] ?? '').toString();
    if (newToken.isEmpty) {
      throw ApiException('El servidor no devolvió un token válido.');
    }
    token = newToken;
    userEmail = (res['identifier'] ?? res['email'] ?? userEmail).toString();
    final newName = (res['name'] ?? '').toString();
    if (newName.isNotEmpty) {
      userName = newName;
    }
    mustChangePassword = false;
    activity.insert(
      0,
      ActivityItem(
        'Contraseña actualizada',
        'Contraseña de acceso modificada',
        DateTime.now(),
      ),
    );
    notifyListeners();
    await loadData();
  }

  Future<void> loadData() async {
    if (!isAuthenticated) return;
    loading = true;
    loadError = null;
    notifyListeners();
    try {
      final results = await Future.wait([api.me(token!), api.domains(token!)]);
      final me = results[0];
      final domainsRes = results[1];
      userName = (me['name'] ?? '').toString();

      final mapped = <Site>[];
      final rawDomains = domainsRes['domains'];
      if (rawDomains is List) {
        for (final raw in rawDomains) {
          if (raw is! Map) continue;
          final map = Map<String, dynamic>.from(raw);
          final services = <Service>[];
          final rawServices = map['services'];
          if (rawServices is List) {
            for (final rs in rawServices) {
              if (rs is! Map) continue;
              final sm = Map<String, dynamic>.from(rs);
              final serviceName = (sm['name'] ?? '').toString();
              services.add(
                Service(
                  serviceName,
                  (sm['detail'] ?? '').toString(),
                  _iconForService(serviceName),
                  active: sm['active'] != false,
                ),
              );
            }
          }
          final domain = (map['domain'] ?? '').toString();
          final clientName = (map['client_name'] ?? '').toString();
          mapped.add(
            Site(
              domain,
              clientName.isNotEmpty ? clientName : domain,
              map['online'] == true,
              services,
              data: map,
            ),
          );
        }
      }
      sites
        ..clear()
        ..addAll(mapped);
    } on ApiException catch (e) {
      loadError = e.message;
    } catch (_) {
      loadError = 'No se pudieron cargar tus dominios.';
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> changeEmailPassword(
    Site site,
    String email,
    String newPassword,
  ) async {
    await api.changeEmailPassword(token ?? '', site.domain, email, newPassword);
    activity.insert(
      0,
      ActivityItem(
        'Contraseña de correo actualizada',
        '$email · ${site.domain}',
        DateTime.now(),
      ),
    );
    notifyListeners();
  }

  Future<void> changeCpanelAccountPassword(
    Site site,
    String currentPassword,
    String newPassword,
  ) async {
    await api.changeCpanelAccountPassword(
      token ?? '',
      site.domain,
      currentPassword,
      newPassword,
    );
    activity.insert(
      0,
      ActivityItem(
        'Contraseña de cPanel actualizada',
        site.domain,
        DateTime.now(),
      ),
    );
    notifyListeners();
  }

  Future<void> setCpanelSuspended(
    Site site,
    String currentPassword,
    bool suspend,
  ) async {
    await api.setCpanelSuspended(
      token ?? '',
      site.domain,
      currentPassword,
      suspend,
    );
    activity.insert(
      0,
      ActivityItem(
        suspend ? 'Hosting suspendido' : 'Hosting reactivado',
        site.domain,
        DateTime.now(),
      ),
    );
    notifyListeners();
    await loadData();
  }

  void signOut() {
    token = null;
    userEmail = '';
    userName = '';
    mustChangePassword = false;
    sites.clear();
    activity.clear();
    loadError = null;
    loading = false;
    notifyListeners();
  }
}

final appState = AppState();

String timeAgo(DateTime d) {
  final diff = DateTime.now().difference(d);
  if (diff.inMinutes < 1) return 'Hace un momento';
  if (diff.inHours < 1) return 'Hace ${diff.inMinutes} min';
  if (diff.inDays < 1) return 'Hace ${diff.inHours} h';
  if (diff.inDays == 1) return 'Ayer';
  if (diff.inDays < 30) return 'Hace ${diff.inDays} días';
  final months = diff.inDays ~/ 30;
  return 'Hace $months ${months == 1 ? 'mes' : 'meses'}';
}

// =====================================================================
//  APP
// =====================================================================
class ViaComunicativaApp extends StatelessWidget {
  const ViaComunicativaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ViaComunicativa',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      home: const LoginPage(),
    );
  }
}

// =====================================================================
//  COMPONENTES COMPARTIDOS
// =====================================================================
class KPage extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final bool showBack;
  final Widget child;

  const KPage({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.child,
    this.showBack = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF14102B), Color(0xFF0A0A16), Color(0xFF0C1230)],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (showBack) ...[
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                      const _Logo(),
                      const Spacer(),
                      Container(
                        width: 34,
                        height: 34,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF232A4A),
                        ),
                        child: const Text(
                          'SM',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 2.5,
                        backgroundColor: AppColors.pink,
                      ),
                      const SizedBox(width: 7),
                      Text(
                        eyebrow.toUpperCase(),
                        style: const TextStyle(
                          color: AppColors.pink,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.subtitle,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: ColoredBox(
            color: const Color(0xFF0C1230),
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.bg,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
                child: child,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          'assets/images/logo.png',
          height: 32,
          fit: BoxFit.contain,
          semanticLabel: 'ViaComunicativa',
        ),
        const SizedBox(width: 8),
        const Text(
          'ViaComunicativa',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 15,
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }
}

class KCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  const KCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E293B).withAlpha(15),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class KPasswordField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool hidden;
  final VoidCallback onToggle;

  const KPasswordField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    required this.hidden,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 10),
        KTextField(
          controller: controller,
          hint: hint,
          obscure: hidden,
          suffix: IconButton(
            onPressed: onToggle,
            icon: Icon(
              hidden
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              size: 19,
              color: AppColors.muted,
            ),
          ),
        ),
      ],
    );
  }
}

class KTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool obscure;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final int? maxLength;

  const KTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.obscure = false,
    this.suffix,
    this.keyboardType,
    this.maxLength,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      maxLength: maxLength,
      style: const TextStyle(fontSize: 14, color: AppColors.ink),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF9AA7BD), fontSize: 14),
        counterText: maxLength == null ? null : '',
        filled: true,
        fillColor: AppColors.fieldBg,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        suffixIcon: suffix,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.fieldBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.4),
        ),
      ),
    );
  }
}

class KButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const KButton({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: double.infinity,
        height: 54,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: enabled ? null : AppColors.disabledBtn,
          gradient: enabled
              ? const LinearGradient(
                  colors: [AppColors.purple, AppColors.primary],
                )
              : null,
          boxShadow: enabled
              ? [
                  BoxShadow(
                    color: AppColors.primary.withAlpha(90),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: enabled ? Colors.white : AppColors.disabledText,
          ),
        ),
      ),
    );
  }
}

// =====================================================================
//  LOGIN
// =====================================================================
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _identifier = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  bool _hidePassword = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _identifier.addListener(() => setState(() {}));
    _password.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  bool get _canSubmit =>
      _identifier.text.trim().isNotEmpty &&
      _password.text.isNotEmpty &&
      !_loading;

  void _handleError(Object error) {
    _error = error is ApiException
        ? error.message
        : 'Ocurrió un error inesperado.';
  }

  Future<void> _submit() async {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await appState.signIn(_identifier.text.trim(), _password.text);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => appState.mustChangePassword
              ? const ChangeAccountPasswordPage(forced: true)
              : const HomeShell(),
        ),
      );
    } catch (e) {
      if (mounted) setState(() => _handleError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KPage(
        eyebrow: 'Bienvenido',
        title: 'Inicia sesión',
        subtitle: 'Accede con tu correo, dominio o teléfono y tu contraseña.',
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
          child: Column(
            children: [
              KCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Correo, dominio o teléfono',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 10),
                    KTextField(
                      controller: _identifier,
                      hint: 'tucorreo@empresa.com',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    KPasswordField(
                      label: 'Contraseña',
                      hint: 'Ingresa tu contraseña',
                      controller: _password,
                      hidden: _hidePassword,
                      onToggle: () =>
                          setState(() => _hidePassword = !_hidePassword),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              KButton(
                text: _loading ? 'Ingresando...' : 'Ingresar  →',
                onTap: _canSubmit ? _submit : null,
              ),
              const SizedBox(height: 14),
              const Text(
                'Si olvidaste tu contraseña, solicita un restablecimiento a ViaComunicativa.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11.5, color: AppColors.muted),
              ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _error!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.red,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class ChangeAccountPasswordPage extends StatefulWidget {
  final bool forced;
  const ChangeAccountPasswordPage({super.key, this.forced = false});

  @override
  State<ChangeAccountPasswordPage> createState() =>
      _ChangeAccountPasswordPageState();
}

class _ChangeAccountPasswordPageState extends State<ChangeAccountPasswordPage> {
  final _current = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();
  bool _hideCurrent = true;
  bool _hideNew = true;
  bool _hideConfirm = true;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    for (final controller in [_current, _new, _confirm]) {
      controller.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    _current.dispose();
    _new.dispose();
    _confirm.dispose();
    super.dispose();
  }

  bool get _canSubmit =>
      _current.text.isNotEmpty &&
      _new.text.length >= 8 &&
      _new.text != _current.text &&
      _confirm.text == _new.text &&
      !_loading;

  Future<void> _submit() async {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await appState.changeAccountPassword(_current.text, _new.text);
      if (!mounted) return;
      if (widget.forced) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const HomeShell()),
          (route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Contraseña actualizada correctamente.'),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e is ApiException
              ? e.message
              : 'No se pudo actualizar la contraseña.';
        });
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.forced
        ? 'Cambia tu contraseña'
        : 'Cambiar contraseña de cuenta';
    final subtitle = widget.forced
        ? 'Debes cambiar la contraseña temporal antes de continuar.'
        : 'Actualiza la contraseña de acceso a la app.';

    return PopScope(
      canPop: !widget.forced,
      child: Scaffold(
        body: KPage(
          showBack: !widget.forced,
          eyebrow: widget.forced ? 'Acceso' : 'Cuenta',
          title: title,
          subtitle: subtitle,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
            child: Column(
              children: [
                KCard(
                  child: KPasswordField(
                    label: 'Contraseña actual',
                    hint: 'Tu contraseña actual o temporal',
                    controller: _current,
                    hidden: _hideCurrent,
                    onToggle: () =>
                        setState(() => _hideCurrent = !_hideCurrent),
                  ),
                ),
                const SizedBox(height: 14),
                KCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      KPasswordField(
                        label: 'Nueva contraseña',
                        hint: 'Mínimo 8 caracteres',
                        controller: _new,
                        hidden: _hideNew,
                        onToggle: () => setState(() => _hideNew = !_hideNew),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Debe tener al menos 8 caracteres y ser diferente a la actual.',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.muted,
                        ),
                      ),
                      const SizedBox(height: 16),
                      KPasswordField(
                        label: 'Confirmar contraseña',
                        hint: 'Repite la nueva contraseña',
                        controller: _confirm,
                        hidden: _hideConfirm,
                        onToggle: () =>
                            setState(() => _hideConfirm = !_hideConfirm),
                      ),
                      if (_confirm.text.isNotEmpty &&
                          _confirm.text != _new.text)
                        const Padding(
                          padding: EdgeInsets.only(top: 8),
                          child: Text(
                            'Las contraseñas no coinciden',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: AppColors.red,
                            ),
                          ),
                        ),
                      if (_new.text.isNotEmpty && _new.text.length < 8)
                        const Padding(
                          padding: EdgeInsets.only(top: 8),
                          child: Text(
                            'La contraseña debe tener al menos 8 caracteres',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: AppColors.red,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.red,
                      ),
                    ),
                  ),
                const SizedBox(height: 18),
                KButton(
                  text: _loading
                      ? 'Actualizando...'
                      : 'Actualizar contraseña  →',
                  onTap: _canSubmit ? _submit : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================================
//  SHELL CON MENÚ INFERIOR
// =====================================================================
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.language, 'Sitios'),
      (Icons.vpn_key_outlined, 'Claves'),
      (Icons.access_time, 'Actividad'),
      (Icons.person_outline, 'Perfil'),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [SitesTab(), KeysTab(), ActivityTab(), ProfileTab()],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE9EDF4))),
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: List.generate(items.length, (i) {
              final active = i == _index;
              final color = active ? AppColors.primary : AppColors.muted;
              return Expanded(
                child: InkWell(
                  onTap: () => setState(() => _index = i),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 16,
                        height: 3,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(4),
                          ),
                          gradient: active
                              ? const LinearGradient(
                                  colors: [AppColors.pink, AppColors.purple],
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Icon(items[i].$1, size: 20, color: color),
                      const SizedBox(height: 4),
                      Text(
                        items[i].$2,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// =====================================================================
//  TAB: SITIOS
// =====================================================================
class SitesTab extends StatelessWidget {
  const SitesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return KPage(
      eyebrow: 'Mis sitios',
      title: 'Tus páginas web',
      subtitle: 'Elige un sitio para gestionar sus servicios.',
      child: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          if (appState.loading && appState.sites.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (appState.loadError != null && appState.sites.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.cloud_off_outlined,
                      size: 42,
                      color: AppColors.muted,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      appState.loadError!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: appState.loading ? null : appState.loadData,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            );
          }
          if (appState.sites.isEmpty) {
            return RefreshIndicator(
              onRefresh: appState.loadData,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
                children: const [
                  Padding(
                    padding: EdgeInsets.only(top: 60),
                    child: Center(
                      child: Text(
                        'No hay dominios asociados a esta cuenta.',
                        style: TextStyle(fontSize: 13, color: AppColors.muted),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: appState.loadData,
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
              itemCount: appState.sites.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (_, i) {
                final site = appState.sites[i];
                return KCard(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SiteDetailPage(site: site),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: AppColors.reqBg,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.public,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              site.domain,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                                color: AppColors.ink,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${site.name} · ${site.services.length} servicios',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: (site.online ? AppColors.green : AppColors.red)
                              .withAlpha(30),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          site.online ? 'En línea' : 'Caído',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: site.online
                                ? AppColors.green
                                : AppColors.red,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.chevron_right, color: AppColors.muted),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// =====================================================================
//  DETALLE DE SITIO: SERVICIOS
// =====================================================================
class SiteDetailPage extends StatelessWidget {
  final Site site;
  const SiteDetailPage({super.key, required this.site});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KPage(
        showBack: true,
        eyebrow: 'Servicios',
        title: site.domain,
        subtitle: 'Consulta el estado de tus servicios.',
        child: ListenableBuilder(
          listenable: appState,
          builder: (context, _) => ListView(
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
            children: [
              for (final service in site.services) ...[
                ServiceTile(site: site, service: service),
                const SizedBox(height: 12),
              ],
              if (site.data['cpanel'] is Map) ...[
                CpanelInfoCard(
                  cpanel: Map<String, dynamic>.from(site.data['cpanel'] as Map),
                ),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 4),
              DownloadSiteWordButton(site: site),
            ],
          ),
        ),
      ),
    );
  }
}

class CpanelInfoCard extends StatelessWidget {
  final Map<String, dynamic> cpanel;
  const CpanelInfoCard({super.key, required this.cpanel});

  String _statusColor(Object? status) {
    return switch (status?.toString()) {
      'ok' => '#10B981',
      'partial' => '#F59E0B',
      'error' => '#EF4444',
      _ => '#8A97AD',
    };
  }

  String _limitLines(
    List<Map<String, dynamic>> rows,
    String Function(int) build,
  ) {
    const max = 8;
    final values = [for (var i = 0; i < rows.length; i++) build(i)];
    if (values.length <= max) return values.join('\n');
    return '${values.take(max).join('\n')}\n+${values.length - max} más';
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 105,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.muted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 11.5, color: AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final status = cpanel['status'];
    final statusColor = _statusColor(status);
    final quota = _asMap(cpanel['quota']);
    final domains = _asMapList(cpanel['domains']);
    final emails = _asMapList(cpanel['emails']);
    final ssl = _asMapList(cpanel['ssl']);
    final errors = cpanel['sync_errors'];
    final errorList = errors is List
        ? errors
              .map((e) => e.toString())
              .where((e) => e.trim().isNotEmpty)
              .toList()
        : <String>[];

    return KCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.reqBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.cloud_outlined,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'cPanel / Hosting real',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${_docValue(cpanel['label'], fallback: 'cPanel')} · ${_docValue(cpanel['host'])}:${_docValue(cpanel['port'], fallback: '2083')}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(
                    int.parse('FF${statusColor.substring(1)}', radix: 16),
                  ).withAlpha(28),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _cpanelStatusText(status),
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: Color(
                      int.parse('FF${statusColor.substring(1)}', radix: 16),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (cpanel['username'] != null)
            _row('Usuario', _docValue(cpanel['username'])),
          if (cpanel['primary_domain'] != null)
            _row('Dominio principal', _docValue(cpanel['primary_domain'])),
          if (quota != null)
            _row(
              'Espacio',
              '${_formatMb(quota['used_mb'])} / ${_formatMb(quota['limit_mb'])}'
                  '${quota['percent'] == null ? '' : ' (${quota['percent']} %)'}',
            ),
          _row('Última sync', _docDate(cpanel['last_synced_at'])),
          if (_docValue(cpanel['error'], fallback: '').isNotEmpty)
            _row('Error', _docValue(cpanel['error'])),
          if (domains.isNotEmpty) ...[
            const SizedBox(height: 6),
            const Text(
              'Dominios',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _limitLines(
                domains,
                (i) =>
                    '${_docValue(domains[i]['domain'])} (${_docValue(domains[i]['type'])})',
              ),
              style: const TextStyle(fontSize: 11.5, color: AppColors.ink),
            ),
          ],
          if (emails.isNotEmpty) ...[
            const SizedBox(height: 8),
            const Text(
              'Correos',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _limitLines(emails, (i) => _docValue(emails[i]['email'])),
              style: const TextStyle(fontSize: 11.5, color: AppColors.ink),
            ),
          ],
          if (ssl.isNotEmpty) ...[
            const SizedBox(height: 8),
            const Text(
              'SSL',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _limitLines(
                ssl,
                (i) =>
                    '${_docValue(ssl[i]['domain'])} · ${_docValue(ssl[i]['issuer'])}',
              ),
              style: const TextStyle(fontSize: 11.5, color: AppColors.ink),
            ),
          ],
          if (errorList.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              errorList.join('\n'),
              style: const TextStyle(fontSize: 10.5, color: AppColors.orange),
            ),
          ],
        ],
      ),
    );
  }
}

class DownloadSiteWordButton extends StatefulWidget {
  final Site site;
  const DownloadSiteWordButton({super.key, required this.site});

  @override
  State<DownloadSiteWordButton> createState() => _DownloadSiteWordButtonState();
}

class _DownloadSiteWordButtonState extends State<DownloadSiteWordButton> {
  bool _saving = false;
  bool _sharing = false;

  bool get _busy => _saving || _sharing;

  String get _safeName {
    final safeDomain = widget.site.domain.replaceAll(
      RegExp(r'[^A-Za-z0-9._-]+'),
      '_',
    );
    return 'informacion_$safeDomain';
  }

  Future<void> _saveDocx() async {
    if (_busy) return;
    setState(() => _saving = true);
    try {
      final file = await buildSiteDocx(widget.site);

      String? location;
      try {
        location = await FileSaver.instance.saveToDownloads(
          name: _safeName,
          file: file,
          fileExtension: 'docx',
          mimeType: MimeType.microsoftWord,
          subfolder: 'ViaComunicativa',
        );
      } catch (_) {
        location = await FileSaver.instance.saveAs(
          name: _safeName,
          file: file,
          fileExtension: 'docx',
          mimeType: MimeType.microsoftWord,
          dialogTitle: 'Guardar Word',
        );
      }

      if (!mounted) return;
      final saved = location != null && location.isNotEmpty;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            saved
                ? 'Word guardado en Descargas/ViaComunicativa.'
                : 'No se guardó el documento Word.',
          ),
        ),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'No se pudo descargar el Word. Inténtalo nuevamente.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _shareDocx() async {
    if (_busy) return;
    setState(() => _sharing = true);
    try {
      final file = await buildSiteDocx(widget.site);
      if (!mounted) return;

      final box = context.findRenderObject() as RenderBox?;
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile(
              file.path,
              mimeType: 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
            ),
          ],
          subject: 'Información de ${widget.site.domain}',
          text: 'Información del sitio ${widget.site.domain} - ViaComunicativa',
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Word listo para compartir.')),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'No se pudo compartir el Word. Inténtalo nuevamente.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  Widget _spinner() {
    return const SizedBox(
      width: 18,
      height: 18,
      child: CircularProgressIndicator(strokeWidth: 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: _busy ? null : _saveDocx,
          icon: _saving ? _spinner() : const Icon(Icons.download_outlined),
          label: Text(_saving ? 'Guardando Word...' : 'Descargar Word'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: _busy ? null : _shareDocx,
          icon: _sharing ? _spinner() : const Icon(Icons.share_outlined),
          label: Text(_sharing ? 'Preparando Word...' : 'Compartir Word'),
        ),
        const SizedBox(height: 6),
        const Text(
          'Se guarda como Word en Descargas/ViaComunicativa o puedes compartirlo.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 11, color: AppColors.muted),
        ),
      ],
    );
  }
}

class ServiceTile extends StatelessWidget {
  final Site site;
  final Service service;
  const ServiceTile({super.key, required this.site, required this.service});

  @override
  Widget build(BuildContext context) {
    final last = service.lastChange;
    final old = last != null && DateTime.now().difference(last).inDays > 180;
    final color = last == null
        ? (service.active ? AppColors.green : AppColors.red)
        : (old ? AppColors.orange : AppColors.green);
    final label = last == null
        ? (service.active ? 'Servicio activo' : 'Servicio inactivo')
        : (old
              ? 'Cambiada ${timeAgo(last).toLowerCase()} · renovar'
              : 'Cambiada ${timeAgo(last).toLowerCase()}');

    return KCard(
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.reqBg,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(service.icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14.5,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  service.provider,
                  style: const TextStyle(fontSize: 12, color: AppColors.muted),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      last == null
                          ? (service.active ? Icons.check_circle : Icons.cancel)
                          : (old
                                ? Icons.warning_amber_rounded
                                : Icons.check_circle),
                      size: 13,
                      color: color,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
//  TAB: CLAVES
// =====================================================================
class KeysTab extends StatelessWidget {
  const KeysTab({super.key});

  @override
  Widget build(BuildContext context) {
    return KPage(
      eyebrow: 'Contraseñas',
      title: 'Gestiona tus claves',
      subtitle: 'Cambia tu acceso a la app y las contraseñas de tus servicios.',
      child: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final children = <Widget>[
            KCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ChangeAccountPasswordPage(),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.reqBg,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.lock_reset,
                      color: AppColors.primary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Contraseña de la app',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14.5,
                            color: AppColors.ink,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Actualiza la contraseña con la que ingresas a ViaComunicativa.',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppColors.muted),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Claves de tus servicios',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Los correos de cPanel se pueden cambiar aquí. Para otros servicios, envía una solicitud a ViaComunicativa.',
              style: TextStyle(fontSize: 11.5, color: AppColors.muted),
            ),
            const SizedBox(height: 12),
          ];

          if (appState.sites.isEmpty) {
            children.add(
              const Padding(
                padding: EdgeInsets.only(top: 24),
                child: Center(
                  child: Text(
                    'No hay sitios ni servicios para mostrar.',
                    style: TextStyle(fontSize: 13, color: AppColors.muted),
                  ),
                ),
              ),
            );
          }

          for (final site in appState.sites) {
            final cpanel = _asMap(site.data['cpanel']);
            final emails = _asMapList(cpanel?['emails']);
            final isWhm =
                (cpanel?['credential_type']?.toString() ?? '') == 'whm';

            if (!isWhm && emails.isEmpty) {
              continue;
            }

            children.add(
              Padding(
                padding: const EdgeInsets.only(left: 6, bottom: 6, top: 4),
                child: Text(
                  site.domain,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.muted,
                  ),
                ),
              ),
            );

            if (isWhm) {
              children.add(
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: CpanelHostingActionsCard(site: site),
                ),
              );
            }

            for (final email in emails) {
              final value = (email['email'] ?? '').toString();
              if (value.isEmpty) continue;
              children.add(
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: KCard(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ChangeEmailPasswordPage(site: site, email: value),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.reqBg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.mail_outline,
                            color: AppColors.primary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                value,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                  color: AppColors.ink,
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                'Correo en cPanel · toca para cambiar la contraseña',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right, color: AppColors.muted),
                      ],
                    ),
                  ),
                ),
              );
            }
          }

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
            children: children,
          );
        },
      ),
    );
  }
}

// =====================================================================
//  CAMBIAR CONTRASEÑA DE CORREO CPANEL
// =====================================================================
class ChangeEmailPasswordPage extends StatefulWidget {
  final Site site;
  final String email;
  const ChangeEmailPasswordPage({
    super.key,
    required this.site,
    required this.email,
  });

  @override
  State<ChangeEmailPasswordPage> createState() =>
      _ChangeEmailPasswordPageState();
}

class _ChangeEmailPasswordPageState extends State<ChangeEmailPasswordPage> {
  final _new = TextEditingController();
  final _confirm = TextEditingController();
  bool _hideNew = true, _hideConfirm = true;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    for (final c in [_new, _confirm]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    _new.dispose();
    _confirm.dispose();
    super.dispose();
  }

  String get _pwd => _new.text;
  bool get _hasLength => _pwd.length >= 8;
  bool get _hasUpper => RegExp(r'[A-Z]').hasMatch(_pwd);
  bool get _hasNumber => RegExp(r'[0-9]').hasMatch(_pwd);
  bool get _hasSymbol => RegExp(r'[^A-Za-z0-9]').hasMatch(_pwd);
  int get _score =>
      [_hasLength, _hasUpper, _hasNumber, _hasSymbol].where((e) => e).length;

  bool get _canSubmit => _score >= 3 && _confirm.text == _new.text && !_loading;

  String get _label {
    if (_pwd.isEmpty) return 'Sin evaluar';
    return switch (_score) {
      0 || 1 => 'Débil',
      2 => 'Regular',
      3 => 'Buena',
      _ => 'Excelente',
    };
  }

  Color get _color {
    if (_pwd.isEmpty) return AppColors.muted;
    return switch (_score) {
      0 || 1 => AppColors.red,
      2 => AppColors.orange,
      3 => AppColors.primary,
      _ => AppColors.green,
    };
  }

  Future<void> _submit() async {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await appState.changeEmailPassword(widget.site, widget.email, _new.text);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Contraseña del correo actualizada correctamente.'),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e is ApiException
              ? e.message
              : 'No se pudo actualizar la contraseña del correo.';
        });
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KPage(
        showBack: true,
        eyebrow: widget.site.domain,
        title: 'Contraseña de correo',
        subtitle: widget.email,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text(
                  'Se cambiará la contraseña real de esta cuenta de correo en cPanel.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11.5, color: AppColors.muted),
                ),
              ),
              KCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    KPasswordField(
                      label: 'Nueva contraseña',
                      hint: 'Crea una contraseña',
                      controller: _new,
                      hidden: _hideNew,
                      onToggle: () => setState(() => _hideNew = !_hideNew),
                    ),
                    const SizedBox(height: 14),
                    _strengthMeter(),
                    const SizedBox(height: 14),
                    const Divider(height: 1, color: Color(0xFFEDF0F5)),
                    const SizedBox(height: 16),
                    KPasswordField(
                      label: 'Confirmar contraseña',
                      hint: 'Repite la contraseña',
                      controller: _confirm,
                      hidden: _hideConfirm,
                      onToggle: () =>
                          setState(() => _hideConfirm = !_hideConfirm),
                    ),
                    if (_confirm.text.isNotEmpty && _confirm.text != _new.text)
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          'Las contraseñas no coinciden',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: AppColors.red,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _requirementsCard(),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _error!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.red,
                    ),
                  ),
                ),
              const SizedBox(height: 18),
              KButton(
                text: _loading ? 'Actualizando...' : 'Actualizar contraseña  →',
                onTap: _canSubmit ? _submit : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _strengthMeter() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Nivel de seguridad',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF5B6B85),
              ),
            ),
            Text(
              _label,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: _color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(4, (i) {
            final active = _pwd.isNotEmpty && i < _score;
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 5,
                margin: EdgeInsets.only(right: i == 3 ? 0 : 6),
                decoration: BoxDecoration(
                  color: active ? _color : AppColors.segment,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _requirementsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.reqBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.reqBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.shield_outlined,
                  color: Colors.white,
                  size: 17,
                ),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tu contraseña debe incluir',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Completa al menos 3 requisitos',
                    style: TextStyle(fontSize: 10.5, color: Color(0xFF5B6B85)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _req('8 caracteres', _hasLength)),
              Expanded(child: _req('Una mayúscula', _hasUpper)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _req('Un número', _hasNumber)),
              Expanded(child: _req('Un símbolo', _hasSymbol)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _req(String text, bool ok) {
    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ok ? AppColors.green : Colors.white,
            border: Border.all(
              color: ok ? AppColors.green : const Color(0xFFC5D0E0),
              width: 1.4,
            ),
          ),
          child: ok
              ? const Icon(Icons.check, size: 11, color: Colors.white)
              : null,
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: 11,
            color: ok ? AppColors.ink : const Color(0xFF5B6B85),
            fontWeight: ok ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class CpanelHostingActionsCard extends StatefulWidget {
  final Site site;
  const CpanelHostingActionsCard({super.key, required this.site});

  @override
  State<CpanelHostingActionsCard> createState() =>
      _CpanelHostingActionsCardState();
}

class _CpanelHostingActionsCardState extends State<CpanelHostingActionsCard> {
  bool _loading = false;

  void _openAccountPassword() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChangeCpanelAccountPasswordPage(site: widget.site),
      ),
    );
  }

  Future<void> _toggleSuspension(bool suspend) async {
    final controller = TextEditingController();
    String? error;
    final password = await showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(suspend ? 'Suspender hosting' : 'Reactivar hosting'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                suspend
                    ? 'Esto suspenderá temporalmente el hosting del sitio. Ingresa tu contraseña de la app para confirmar.'
                    : 'Ingresa tu contraseña de la app para confirmar la reactivación.',
                style: const TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Contraseña de la app',
                  errorText: error,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                if (controller.text.isEmpty) {
                  setDialogState(() => error = 'Ingresa tu contraseña');
                } else {
                  Navigator.pop(ctx, controller.text);
                }
              },
              child: Text(suspend ? 'Suspender' : 'Reactivar'),
            ),
          ],
        ),
      ),
    );
    if (password == null || !mounted) return;

    setState(() => _loading = true);
    try {
      await appState.setCpanelSuspended(widget.site, password, suspend);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            suspend
                ? 'Hosting suspendido correctamente.'
                : 'Hosting reactivado correctamente.',
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e is ApiException ? e.message : 'No se pudo completar la acción.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.reqBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.cloud_outlined,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Hosting / Cuenta cPanel',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Administrado por ViaComunicativa mediante WHM',
                      style: TextStyle(fontSize: 11, color: AppColors.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: _loading ? null : _openAccountPassword,
                icon: const Icon(Icons.lock_reset, size: 17),
                label: const Text('Cambiar clave cPanel'),
              ),
              OutlinedButton.icon(
                onPressed: _loading ? null : () => _toggleSuspension(true),
                icon: const Icon(Icons.pause_circle_outline, size: 17),
                label: const Text('Suspender'),
              ),
              OutlinedButton.icon(
                onPressed: _loading ? null : () => _toggleSuspension(false),
                icon: const Icon(Icons.play_circle_outline, size: 17),
                label: const Text('Reactivar'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ChangeCpanelAccountPasswordPage extends StatefulWidget {
  final Site site;
  const ChangeCpanelAccountPasswordPage({super.key, required this.site});

  @override
  State<ChangeCpanelAccountPasswordPage> createState() =>
      _ChangeCpanelAccountPasswordPageState();
}

class _ChangeCpanelAccountPasswordPageState
    extends State<ChangeCpanelAccountPasswordPage> {
  final _current = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();
  bool _hideCurrent = true, _hideNew = true, _hideConfirm = true;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    for (final c in [_current, _new, _confirm]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    _current.dispose();
    _new.dispose();
    _confirm.dispose();
    super.dispose();
  }

  bool get _canSubmit =>
      _current.text.isNotEmpty &&
      _new.text.length >= 8 &&
      _confirm.text == _new.text &&
      !_loading;

  Future<void> _submit() async {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await appState.changeCpanelAccountPassword(
        widget.site,
        _current.text,
        _new.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Contraseña de cPanel actualizada correctamente.'),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e is ApiException
              ? e.message
              : 'No se pudo actualizar la contraseña de cPanel.';
        });
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KPage(
        showBack: true,
        eyebrow: widget.site.domain,
        title: 'Contraseña de cuenta cPanel',
        subtitle: 'Cambia el acceso principal de tu hosting en WHM.',
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text(
                  'Ingresa tu contraseña de la app para confirmar el cambio.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11.5, color: AppColors.muted),
                ),
              ),
              KCard(
                child: KPasswordField(
                  label: 'Contraseña actual de la app',
                  hint: 'Tu contraseña de acceso a la app',
                  controller: _current,
                  hidden: _hideCurrent,
                  onToggle: () => setState(() => _hideCurrent = !_hideCurrent),
                ),
              ),
              const SizedBox(height: 14),
              KCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    KPasswordField(
                      label: 'Nueva contraseña de cPanel',
                      hint: 'Mínimo 8 caracteres',
                      controller: _new,
                      hidden: _hideNew,
                      onToggle: () => setState(() => _hideNew = !_hideNew),
                    ),
                    const SizedBox(height: 16),
                    KPasswordField(
                      label: 'Confirmar nueva contraseña',
                      hint: 'Repite la contraseña',
                      controller: _confirm,
                      hidden: _hideConfirm,
                      onToggle: () =>
                          setState(() => _hideConfirm = !_hideConfirm),
                    ),
                    if (_confirm.text.isNotEmpty && _confirm.text != _new.text)
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          'Las contraseñas no coinciden',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: AppColors.red,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _error!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.red,
                    ),
                  ),
                ),
              const SizedBox(height: 18),
              KButton(
                text: _loading
                    ? 'Actualizando...'
                    : 'Actualizar contraseña de cPanel  →',
                onTap: _canSubmit ? _submit : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================================
//  TAB: ACTIVIDAD
// =====================================================================
class ActivityTab extends StatelessWidget {
  const ActivityTab({super.key});

  @override
  Widget build(BuildContext context) {
    return KPage(
      eyebrow: 'Actividad',
      title: 'Historial',
      subtitle: 'Registro de accesos y cambios de credenciales.',
      child: ListenableBuilder(
        listenable: appState,
        builder: (context, _) => ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
          itemCount: appState.activity.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (_, i) {
            final a = appState.activity[i];
            return KCard(
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.reqBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.history,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          a.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          a.subtitle,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    timeAgo(a.date),
                    style: const TextStyle(
                      fontSize: 10.5,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// =====================================================================
//  TAB: PERFIL
// =====================================================================
class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  String _initials(String name, String email) {
    final source = name.trim().isNotEmpty ? name.trim() : email.trim();
    if (source.isEmpty) return 'VC';
    final parts = source.split(RegExp(r'[\s@._-]+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return 'VC';
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  @override
  Widget build(BuildContext context) {
    return KPage(
      eyebrow: 'Perfil',
      title: 'Tu cuenta',
      subtitle: 'Datos de tu usuario.',
      child: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final displayName = appState.userName.isNotEmpty
              ? appState.userName
              : 'Cliente ViaComunicativa';
          final initials = _initials(appState.userName, appState.userEmail);
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
            children: [
              KCard(
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [AppColors.pink, AppColors.purple],
                        ),
                      ),
                      child: Text(
                        initials,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            appState.userEmail,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              KCard(
                onTap: () {
                  appState.signOut();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                    (route) => false,
                  );
                },
                child: const Row(
                  children: [
                    Icon(Icons.logout, color: AppColors.red),
                    SizedBox(width: 14),
                    Text(
                      'Cerrar sesión',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
