import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:file_saver/file_saver.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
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

  Future<Map<String, dynamic>> requestOtp(String identifier) {
    return _request(
      'POST',
      '/api/auth/request-otp',
      body: {'identifier': identifier},
    );
  }

  Future<Map<String, dynamic>> verifyOtp(String identifier, String code) {
    return _request(
      'POST',
      '/api/auth/verify-otp',
      body: {'identifier': identifier, 'code': code},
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

String _pdfValue(Object? value, {String fallback = '—'}) {
  if (value == null) return fallback;
  if (value is bool) return value ? 'Sí' : 'No';
  final text = value.toString().trim();
  return text.isEmpty ? fallback : text;
}

String _pdfDate(Object? value, {String fallback = '—'}) {
  final raw = _pdfValue(value, fallback: '');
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

pw.Widget _pdfSection(String title, List<List<String>> rows) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 12),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 11,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue800,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
          columnWidths: const {
            0: pw.FlexColumnWidth(1.1),
            1: pw.FlexColumnWidth(2),
          },
          children: rows
              .map(
                (row) => pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Text(
                        row[0],
                        style: pw.TextStyle(
                          fontSize: 8.5,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(5),
                      child: pw.Text(
                        row[1],
                        style: const pw.TextStyle(fontSize: 8.5),
                      ),
                    ),
                  ],
                ),
              )
              .toList(),
        ),
      ],
    ),
  );
}

pw.Widget _pdfServices(List<Service> services) {
  final rows = <List<String>>[
    ['Servicio', 'Detalle', 'Estado'],
  ];

  for (final service in services) {
    rows.add([
      service.name,
      _pdfValue(service.provider),
      service.active ? 'Activo' : 'Inactivo',
    ]);
  }

  if (services.isEmpty) {
    rows.add(['—', 'Sin servicios registrados', '—']);
  }

  return pw.Container(
    margin: const pw.EdgeInsets.only(bottom: 12),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          'Servicios',
          style: pw.TextStyle(
            fontSize: 11,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.blue800,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
          columnWidths: const {
            0: pw.FlexColumnWidth(1.2),
            1: pw.FlexColumnWidth(2.2),
            2: pw.FlexColumnWidth(0.8),
          },
          children: rows
              .map(
                (row) => pw.TableRow(
                  children: row
                      .map(
                        (cell) => pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text(
                            cell,
                            style: pw.TextStyle(
                              fontSize: 8.5,
                              fontWeight: row[0] == 'Servicio'
                                  ? pw.FontWeight.bold
                                  : pw.FontWeight.normal,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              )
              .toList(),
        ),
      ],
    ),
  );
}

Future<File> buildSitePdf(Site site) async {
  final data = site.data;
  final monitoring = data['monitoring'] is Map
      ? Map<String, dynamic>.from(data['monitoring'] as Map)
      : <String, dynamic>{};

  pw.MemoryImage? logo;
  try {
    final logoBytes = await rootBundle.load('assets/images/logo.png');
    logo = pw.MemoryImage(logoBytes.buffer.asUint8List());
  } catch (_) {
    logo = null;
  }

  final document = pw.Document(
    title: 'Información de ${site.domain}',
    author: 'ViaComunicativa',
    subject: 'Información del sitio ${site.domain}',
  );

  final generatedAt = DateTime.now();
  final generatedLabel =
      '${generatedAt.day.toString().padLeft(2, '0')}/'
      '${generatedAt.month.toString().padLeft(2, '0')}/'
      '${generatedAt.year} '
      '${generatedAt.hour.toString().padLeft(2, '0')}:'
      '${generatedAt.minute.toString().padLeft(2, '0')}';

  document.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(32),
      footer: (context) => pw.Container(
        alignment: pw.Alignment.centerRight,
        margin: const pw.EdgeInsets.only(top: 12),
        child: pw.Text(
          'ViaComunicativa · Página ${context.pageNumber} de ${context.pagesCount}',
          style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
        ),
      ),
      build: (context) => [
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            if (logo != null) pw.Container(width: 95, child: pw.Image(logo)),
            pw.SizedBox(width: 16),
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'Información del sitio web',
                    style: pw.TextStyle(
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.blue900,
                    ),
                  ),
                  pw.SizedBox(height: 3),
                  pw.Text(
                    site.domain,
                    style: pw.TextStyle(
                      fontSize: 13,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 2),
                  pw.Text(
                    'Generado el $generatedLabel',
                    style: const pw.TextStyle(
                      fontSize: 8.5,
                      color: PdfColors.grey700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        pw.Divider(color: PdfColors.grey400),
        _pdfSection('Datos generales', [
          ['Dominio', site.domain],
          ['Cliente', site.name],
          ['Estado del dominio', _pdfValue(data['status'])],
          ['Sitio en línea', _pdfValue(data['online'])],
          ['Mantenimiento', _pdfValue(data['maintenance_status'])],
          ['Renovación automática', _pdfValue(data['auto_renew'])],
          ['Precio', _pdfValue(data['price'])],
          ['Último contacto', _pdfDate(data['last_contact'])],
          ['Actualizado', _pdfDate(data['updated_at'])],
        ]),
        _pdfSection('Fechas', [
          ['Registro', _pdfDate(data['registration_date'])],
          ['Vencimiento', _pdfDate(data['expiration_date'])],
          ['Fecha de ejecución', _pdfDate(data['execution_date'])],
          ['Creado', _pdfDate(data['created_at'])],
        ]),
        _pdfSection('Infraestructura', [
          ['Hosting', _pdfValue(data['hosting_info'] ?? data['provider'])],
          ['Proveedor de hosting', _pdfValue(data['provider'])],
          ['Registrador del dominio', _pdfValue(data['registrar'])],
          ['Servidores DNS', _pdfValue(data['dns_servers'])],
          ['Plugins', _pdfValue(data['plugins'])],
          ['Licencias', _pdfValue(data['licenses'])],
        ]),
        _pdfSection('Contacto', [
          ['Teléfono', _pdfValue(data['phone'])],
          ['Teléfono de actualización', _pdfValue(data['update_phone'])],
          ['Correo de contacto', _pdfValue(data['email'])],
          ['Correos corporativos', _pdfValue(data['corporate_emails'])],
          ['Correos adicionales', _pdfValue(data['emails'])],
        ]),
        _pdfSection('Monitoreo', [
          ['Estado de la web', _pdfValue(monitoring['status'])],
          ['Última verificación', _pdfDate(monitoring['last_checked_at'])],
          ['Código HTTP', _pdfValue(monitoring['http_code'])],
          [
            'Fallos consecutivos',
            _pdfValue(monitoring['consecutive_failures']),
          ],
          ['Error', _pdfValue(monitoring['error'])],
          [
            'Última notificación',
            _pdfValue(monitoring['last_notified_status']),
          ],
          ['Actualizado', _pdfDate(monitoring['updated_at'])],
        ]),
        _pdfSection('Notas', [
          ['Notas del dominio', _pdfValue(data['domain_notes'])],
          ['Notas de actualización', _pdfValue(data['update_notes'])],
        ]),
        _pdfServices(site.services),
      ],
    ),
  );

  final directory = await getTemporaryDirectory();
  final safeDomain = site.domain.replaceAll(RegExp(r'[^A-Za-z0-9._-]+'), '_');
  final file = File('${directory.path}/informacion_$safeDomain.pdf');
  await file.writeAsBytes(await document.save(), flush: true);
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
  bool twoFactor = true;
  bool biometric = false;
  bool loading = false;
  String? loadError;

  final List<Site> sites = [];
  final List<ActivityItem> activity = [];

  bool get isAuthenticated => token != null && token!.isNotEmpty;

  Future<void> signIn(String identifier, String code) async {
    final res = await api.verifyOtp(identifier, code);
    final newToken = (res['token'] ?? '').toString();
    if (newToken.isEmpty) {
      throw ApiException('El servidor no devolvió un token válido.');
    }
    token = newToken;
    userEmail = (res['email'] ?? identifier).toString();
    userName = '';
    sites.clear();
    activity
      ..clear()
      ..insert(
        0,
        ActivityItem(
          'Inicio de sesión',
          'Verificación OTP correcta',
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

  void signOut() {
    token = null;
    userEmail = '';
    userName = '';
    sites.clear();
    activity.clear();
    loadError = null;
    loading = false;
    notifyListeners();
  }

  void registerChange(Site site, Service service) {
    service.lastChange = DateTime.now();
    activity.insert(
      0,
      ActivityItem(
        'Contraseña de ${service.name} actualizada',
        site.domain,
        DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void toggle2FA(bool v) {
    twoFactor = v;
    notifyListeners();
  }

  void toggleBiometric(bool v) {
    biometric = v;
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
  final _code = TextEditingController();
  int _step = 0;
  bool _loading = false;
  String? _error;
  String? _info;

  @override
  void initState() {
    super.initState();
    _identifier.addListener(() => setState(() {}));
    _code.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _identifier.dispose();
    _code.dispose();
    super.dispose();
  }

  bool get _canRequest => _identifier.text.trim().isNotEmpty && !_loading;
  bool get _canVerify =>
      _code.text.trim().length == 6 &&
      !_loading &&
      _identifier.text.trim().isNotEmpty;

  void _handleError(Object error) {
    _error = error is ApiException
        ? error.message
        : 'Ocurrió un error inesperado.';
  }

  Future<void> _requestOtp() async {
    if (!_canRequest) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await appState.api.requestOtp(_identifier.text.trim());
      if (!mounted) return;
      setState(() {
        _step = 1;
        _code.clear();
        _info =
            (res['message'] ??
                    'Si la cuenta está registrada, recibirás un código.')
                .toString();
        _error = null;
      });
    } catch (e) {
      if (mounted) setState(() => _handleError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _verifyOtp() async {
    if (!_canVerify) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await appState.signIn(_identifier.text.trim(), _code.text.trim());
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeShell()),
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
        subtitle: 'Accede con tu correo, dominio o teléfono.',
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
          child: Column(
            children: [
              if (_step == 0) ...[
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
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                KButton(
                  text: _loading ? 'Enviando código...' : 'Enviar código  →',
                  onTap: _canRequest ? _requestOtp : null,
                ),
                const SizedBox(height: 14),
                const Text(
                  'Te enviaremos un código de 6 dígitos por correo o WhatsApp.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11.5, color: AppColors.muted),
                ),
              ] else ...[
                KCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Código enviado a ${_identifier.text.trim()}',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                      if (_info != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          _info!,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      const Text(
                        'Código de verificación',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 10),
                      KTextField(
                        controller: _code,
                        hint: '------',
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                KButton(
                  text: _loading ? 'Verificando...' : 'Verificar e entrar  →',
                  onTap: _canVerify ? _verifyOtp : null,
                ),
                const SizedBox(height: 6),
                TextButton(
                  onPressed: _loading ? null : _requestOtp,
                  child: const Text('Reenviar código'),
                ),
                TextButton(
                  onPressed: _loading
                      ? null
                      : () => setState(() {
                          _step = 0;
                          _code.clear();
                          _error = null;
                          _info = null;
                        }),
                  child: const Text('Usar otro correo, dominio o teléfono'),
                ),
              ],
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
      (Icons.vpn_key_outlined, 'Clave'),
      (Icons.shield_outlined, 'Seguridad'),
      (Icons.access_time, 'Actividad'),
      (Icons.person_outline, 'Perfil'),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [
          SitesTab(),
          KeysTab(),
          SecurityTab(),
          ActivityTab(),
          ProfileTab(),
        ],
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
        subtitle: 'Toca un servicio para cambiar su contraseña.',
        child: ListenableBuilder(
          listenable: appState,
          builder: (context, _) => ListView(
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
            children: [
              for (final service in site.services) ...[
                ServiceTile(site: site, service: service),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 4),
              DownloadSitePdfButton(site: site),
            ],
          ),
        ),
      ),
    );
  }
}

class DownloadSitePdfButton extends StatefulWidget {
  final Site site;
  const DownloadSitePdfButton({super.key, required this.site});

  @override
  State<DownloadSitePdfButton> createState() => _DownloadSitePdfButtonState();
}

class _DownloadSitePdfButtonState extends State<DownloadSitePdfButton> {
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

  Future<void> _savePdf() async {
    if (_busy) return;
    setState(() => _saving = true);
    try {
      final file = await buildSitePdf(widget.site);

      String? location;
      try {
        location = await FileSaver.instance.saveToDownloads(
          name: _safeName,
          file: file,
          fileExtension: 'pdf',
          mimeType: MimeType.pdf,
          subfolder: 'ViaComunicativa',
        );
      } catch (_) {
        location = await FileSaver.instance.saveAs(
          name: _safeName,
          file: file,
          fileExtension: 'pdf',
          mimeType: MimeType.pdf,
          dialogTitle: 'Guardar PDF',
        );
      }

      if (!mounted) return;
      final saved = location != null && location.isNotEmpty;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            saved
                ? 'PDF guardado en Descargas/ViaComunicativa.'
                : 'No se guardó el PDF.',
          ),
        ),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo descargar el PDF. Inténtalo nuevamente.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _sharePdf() async {
    if (_busy) return;
    setState(() => _sharing = true);
    try {
      final file = await buildSitePdf(widget.site);
      if (!mounted) return;

      final box = context.findRenderObject() as RenderBox?;
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: 'application/pdf')],
          subject: 'Información de ${widget.site.domain}',
          text: 'Información del sitio ${widget.site.domain} - ViaComunicativa',
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('PDF listo para compartir.')),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo compartir el PDF. Inténtalo nuevamente.'),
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
          onPressed: _busy ? null : _savePdf,
          icon: _saving ? _spinner() : const Icon(Icons.download_outlined),
          label: Text(_saving ? 'Guardando PDF...' : 'Descargar PDF'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: _busy ? null : _sharePdf,
          icon: _sharing ? _spinner() : const Icon(Icons.share_outlined),
          label: Text(_sharing ? 'Preparando PDF...' : 'Compartir PDF'),
        ),
        const SizedBox(height: 6),
        const Text(
          'Se guarda en Descargas/ViaComunicativa o puedes compartirlo.',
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
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ChangePasswordPage(site: site, service: service),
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
          const Icon(Icons.chevron_right, color: AppColors.muted),
        ],
      ),
    );
  }
}

// =====================================================================
//  TAB: CLAVE (todos los servicios, los más antiguos primero)
// =====================================================================
class KeysTab extends StatelessWidget {
  const KeysTab({super.key});

  @override
  Widget build(BuildContext context) {
    return KPage(
      eyebrow: 'Credenciales',
      title: 'Cambia tus claves',
      subtitle: 'Ordenadas de la más antigua a la más reciente.',
      child: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final all = <(Site, Service)>[
            for (final s in appState.sites)
              for (final sv in s.services) (s, sv),
          ];
          all.sort((a, b) {
            final ad =
                a.$2.lastChange ?? DateTime.fromMillisecondsSinceEpoch(0);
            final bd =
                b.$2.lastChange ?? DateTime.fromMillisecondsSinceEpoch(0);
            return ad.compareTo(bd);
          });
          if (all.isEmpty) {
            return const Center(
              child: Text(
                'No hay servicios para mostrar.',
                style: TextStyle(fontSize: 13, color: AppColors.muted),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
            itemCount: all.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, i) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 6, bottom: 6),
                  child: Text(
                    all[i].$1.domain,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.muted,
                    ),
                  ),
                ),
                ServiceTile(site: all[i].$1, service: all[i].$2),
              ],
            ),
          );
        },
      ),
    );
  }
}

// =====================================================================
//  CAMBIAR CONTRASEÑA DE UN SERVICIO
// =====================================================================
class ChangePasswordPage extends StatefulWidget {
  final Site site;
  final Service service;
  const ChangePasswordPage({
    super.key,
    required this.site,
    required this.service,
  });

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _current = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();
  bool _hideCurrent = true, _hideNew = true, _hideConfirm = true;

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

  String get _pwd => _new.text;
  bool get _hasLength => _pwd.length >= 8;
  bool get _hasUpper => RegExp(r'[A-Z]').hasMatch(_pwd);
  bool get _hasNumber => RegExp(r'[0-9]').hasMatch(_pwd);
  bool get _hasSymbol => RegExp(r'[^A-Za-z0-9]').hasMatch(_pwd);
  int get _score =>
      [_hasLength, _hasUpper, _hasNumber, _hasSymbol].where((e) => e).length;

  bool get _canSubmit =>
      _current.text.isNotEmpty && _score >= 3 && _confirm.text == _new.text;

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

  Future<bool> _askCode() async {
    final ctrl = TextEditingController();
    String? error;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          title: const Text('Verificación'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enviamos un código de 6 dígitos a ${appState.userEmail}.\n(Demo: 123456)',
                style: const TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: ctrl,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: InputDecoration(
                  hintText: '------',
                  errorText: error,
                  counterText: '',
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                if (ctrl.text == '123456') {
                  Navigator.pop(ctx, true);
                } else {
                  setD(() => error = 'Código incorrecto');
                }
              },
              child: const Text('Confirmar'),
            ),
          ],
        ),
      ),
    );
    return ok ?? false;
  }

  Future<void> _submit() async {
    final verified = await _askCode();
    if (!verified || !mounted) return;

    // AQUÍ llamas a tu backend para cambiar la clave real del servicio.
    appState.registerChange(widget.site, widget.service);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Contraseña de ${widget.service.name} actualizada correctamente',
        ),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KPage(
        showBack: true,
        eyebrow: widget.site.domain,
        title: 'Clave de ${widget.service.name}',
        subtitle: 'Protege este servicio con una clave nueva y segura.',
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
          child: Column(
            children: [
              KCard(
                child: KPasswordField(
                  label: 'Contraseña actual',
                  hint: 'Tu contraseña actual',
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
              const SizedBox(height: 18),
              KButton(
                text: 'Actualizar contraseña  →',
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

// =====================================================================
//  TAB: SEGURIDAD
// =====================================================================
class SecurityTab extends StatelessWidget {
  const SecurityTab({super.key});

  @override
  Widget build(BuildContext context) {
    return KPage(
      eyebrow: 'Seguridad',
      title: 'Protege tu cuenta',
      subtitle: 'Configura capas extra de protección.',
      child: ListenableBuilder(
        listenable: appState,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
          children: [
            KCard(
              child: Column(
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Verificación en dos pasos',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: const Text(
                      'Pide un código al cambiar credenciales',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: appState.twoFactor,
                    onChanged: appState.toggle2FA,
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Huella / rostro',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: const Text(
                      'Desbloquea la app con biometría',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: appState.biometric,
                    onChanged: appState.toggleBiometric,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            KCard(
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Se cerraron las demás sesiones (demo)'),
                ),
              ),
              child: const Row(
                children: [
                  Icon(Icons.devices_other, color: AppColors.primary),
                  SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Cerrar sesión en otros dispositivos',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right, color: AppColors.muted),
                ],
              ),
            ),
          ],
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
