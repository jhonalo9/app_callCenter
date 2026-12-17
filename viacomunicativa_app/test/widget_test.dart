import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:viacomunicativa_app/main.dart';

void main() {
  testWidgets('La app inicia en la pantalla de acceso',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ViaComunicativaApp());

    expect(find.text('BIENVENIDO'), findsOneWidget);
    expect(find.textContaining('Inicia'), findsOneWidget);
    expect(find.text('Contraseña'), findsOneWidget);
    expect(find.textContaining('código'), findsNothing);
  });

  test('Genera un documento Word válido con la información del sitio', () {
    final site = Site(
      'ejemplo.com',
      'Cliente & Asociados',
      true,
      [
        Service('Dominio', 'ejemplo.com', Icons.language),
        Service('Hosting', 'Plan básico', Icons.dns_outlined),
      ],
      data: {
        'status': 'activo',
        'online': true,
        'maintenance_status': 'activo',
        'auto_renew': true,
        'price': 120,
        'expiration_date': '2027-05-20',
        'monitoring': {
          'status': 'up',
          'http_code': 200,
          'consecutive_failures': 0,
        },
        'cpanel': {
          'label': 'Hosting prueba',
          'host': 'midominio.com',
          'port': 2083,
          'username': 'cpuser',
          'status': 'ok',
          'primary_domain': 'ejemplo.com',
          'last_synced_at': '2026-12-16 10:00:00',
          'quota': {'used_mb': 100, 'limit_mb': 5000, 'percent': 2},
          'domains': [
            {
              'domain': 'ejemplo.com',
              'type': 'main',
              'docroot': '/public_html',
            },
          ],
          'emails': [
            {
              'email': 'info@ejemplo.com',
              'disk_used_mb': 12.5,
              'disk_limit_mb': 1024,
            },
          ],
          'ssl': [
            {
              'domain': 'ejemplo.com',
              'issuer': 'LetEncrypt',
              'valid_until': '2027-01-01',
            },
          ],
          'sync_errors': [],
        },
      },
    );

    final bytes = buildSiteDocxBytes(site);
    final archive = ZipDecoder().decodeBytes(bytes);

    expect(archive.findFile('[Content_Types].xml'), isNotNull);
    expect(archive.findFile('_rels/.rels'), isNotNull);
    expect(archive.findFile('word/document.xml'), isNotNull);
    expect(archive.findFile('word/styles.xml'), isNotNull);

    final documentXml =
        utf8.decode(archive.findFile('word/document.xml')!.content);
    expect(documentXml, contains('Información del sitio web'));
    expect(documentXml, contains('ejemplo.com'));
    expect(documentXml, contains('Cliente &amp; Asociados'));
    expect(documentXml, isNot(contains('Precio')));
    expect(documentXml, isNot(contains('Notas del dominio')));
    expect(documentXml, isNot(contains('Notas de actualización')));
    expect(documentXml, isNot(contains('>Servicios<')));
    expect(documentXml, contains('cPanel / Hosting real'));
    expect(documentXml, contains('Dominios en cPanel'));
    expect(documentXml, contains('info@ejemplo.com'));
    expect(documentXml, contains('LetEncrypt'));
  });
}
