import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/pet_stats_service.dart';
import '../../../services/progress_service.dart';
import '../../pet/controllers/pet_controller.dart';

/// Mensaje del simulador. Cada uno puede tener pistas (texto sospechoso) que
/// el usuario debe identificar.
class _PhishEmail {
  final String from;
  final String fromReal;
  final String subject;
  final String body;
  final bool isPhishing;
  final List<String> redFlags;
  const _PhishEmail({
    required this.from,
    required this.fromReal,
    required this.subject,
    required this.body,
    required this.isPhishing,
    required this.redFlags,
  });
}

const _emails = <_PhishEmail>[
  _PhishEmail(
    from: 'Servicio Banco',
    fromReal: 'seguridad@bancosanta-nder.com',
    subject: '🚨 URGENTE: tu cuenta será suspendida en 24h',
    body:
        'Estimado cliente,\n\nDetectamos actividad sospechosa en tu cuenta. Si no verificas tus datos en las próximas 24 horas, tu cuenta será BLOQUEADA permanentemente y perderás el acceso a tu dinero.\n\nVerifica AHORA: http://bit.ly/banco-verificar\n\nGracias,\nDepartamento de Seguridad',
    isPhishing: true,
    redFlags: [
      'Dominio falso (banco con guion)',
      'Urgencia artificial (24h o pierdes todo)',
      'Enlace acortado bit.ly',
      'No te llaman por tu nombre',
    ],
  ),
  _PhishEmail(
    from: 'Spotify',
    fromReal: 'no-reply@spotify.com',
    subject: 'Tu factura mensual del 1 de enero',
    body:
        'Hola Marta,\n\nGracias por seguir con Spotify Premium. Tu próxima factura por 9.99€ se cobrará el 1 de febrero a la tarjeta terminada en •1234.\n\nGestiona tu plan en spotify.com/account.\n\nEl equipo de Spotify',
    isPhishing: false,
    redFlags: [],
  ),
  _PhishEmail(
    from: 'Correos España',
    fromReal: 'aviso@correos-tracking-es.info',
    subject: 'Tu paquete está retenido. Paga 1.99€ de aduanas',
    body:
        'Su paquete con número de seguimiento ES23847234 está retenido en aduanas. Para liberarlo debe abonar 1.99€ de tasas.\n\nPague aquí: https://correos-pagar.info/abonar\n\nSi no paga en 48h, el paquete será devuelto.',
    isPhishing: true,
    redFlags: [
      'Dominio extraño (.info, no es correos.es)',
      'Cantidad sospechosamente baja para pedir tarjeta',
      'Presión de tiempo (48h)',
      'Correos nunca pide pagos por email así',
    ],
  ),
  _PhishEmail(
    from: 'GitHub',
    fromReal: 'noreply@github.com',
    subject: 'New sign-in to your GitHub account',
    body:
        'Hi Carlos,\n\nWe noticed a new sign-in to your account from Madrid, Spain on Chrome on Windows.\n\nIf this was you, you can ignore this email.\n\nIf not, please reset your password at github.com/settings/security.\n\nThanks,\nThe GitHub Team',
    isPhishing: false,
    redFlags: [],
  ),
  _PhishEmail(
    from: 'Mi Jefe (urgente)',
    fromReal: 'jjmartinez.empresa@outlook.com',
    subject: 'Necesito que hagas una transferencia ahora',
    body:
        'Hola, estoy en una reunión y no puedo hablar. Necesito que hagas una transferencia urgente de 4.800€ a este IBAN para cerrar un contrato. Te paso justificante luego.\n\nIBAN: ES12 3456 7890 1234 5678 9012\nConcepto: Adelanto proveedor\n\nNo me llames, estoy en silencio. Confirma cuando esté hecho.\n\nJosé',
    isPhishing: true,
    redFlags: [
      'Dominio personal (outlook.com) en lugar de empresa',
      'Pide saltarse procedimientos normales',
      'Bloquea verificación ("no me llames")',
      'Urgencia + autoridad + cantidad grande',
    ],
  ),
  _PhishEmail(
    from: 'Netflix',
    fromReal: 'info@netflix-account-verify.net',
    subject: 'Tu suscripción ha sido cancelada',
    body:
        'Su suscripción ha sido cancelada porque el pago no se ha podido realizar. Para mantener su cuenta activa, actualice su información de pago haciendo click aquí:\n\nhttp://netflix-update.net/login\n\nCon cariño, Netflix.',
    isPhishing: true,
    redFlags: [
      'Dominio no es netflix.com',
      'Cierre raro ("con cariño")',
      'Genérico, sin nombre del usuario',
      'URL no oficial',
    ],
  ),
  _PhishEmail(
    from: 'AIDEN',
    fromReal: 'soporte@aidenapp.io',
    subject: 'Has subido al nivel 10 con tu DataPet',
    body:
        'Hola Ana,\n\n¡Felicidades! Tu DataPet acaba de alcanzar el nivel 10. Has desbloqueado una nueva evolución y nuevos contenidos en la biblioteca.\n\nAbre la app para ver tu progreso.\n\nEl equipo de AIDEN',
    isPhishing: false,
    redFlags: [],
  ),
];

class PhishingSimulatorScreen extends StatefulWidget {
  const PhishingSimulatorScreen({super.key});
  @override
  State<PhishingSimulatorScreen> createState() =>
      _PhishingSimulatorScreenState();
}

class _PhishingSimulatorScreenState extends State<PhishingSimulatorScreen> {
  int _index = 0;
  int _aciertos = 0;
  int _fallos = 0;
  bool _answered = false;
  bool? _lastWasCorrect;
  bool _xpAwarded = false;

  Future<void> _answer(bool userSaysPhishing) async {
    if (_answered) return;
    final em = _emails[_index];
    final correct = userSaysPhishing == em.isPhishing;
    HapticFeedback.lightImpact();
    setState(() {
      _answered = true;
      _lastWasCorrect = correct;
      if (correct) {
        _aciertos++;
      } else {
        _fallos++;
      }
    });
  }

  void _next() {
    if (_index >= _emails.length - 1) {
      _grantXpIfNeeded();
      return;
    }
    setState(() {
      _index++;
      _answered = false;
      _lastWasCorrect = null;
    });
  }

  Future<void> _grantXpIfNeeded() async {
    if (_xpAwarded) return;
    _xpAwarded = true;
    final petCtrl = context.read<PetController>();
    final stats = context.read<PetStatsService>();
    await stats.onQuizCorrect(petCtrl);
    if (_aciertos >= _emails.length - 1) {
      await ProgressService().unlockBadge('phishing_master');
    }
    await ProgressService().logActivity('Simulador de phishing completado');
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final em = _emails[_index];
    final isLast = _index >= _emails.length - 1;
    final isResults = _answered && isLast;
    return AnimatedBackground(
      context: 'minijuego',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Simulador de phishing',
              style: TextStyle(color: palette.text)),
          iconTheme: IconThemeData(color: palette.text),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                  child: Text('${_index + 1}/${_emails.length}',
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.7),
                          fontSize: 13))),
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (isResults)
                  _results(palette)
                else ...[
                  _scoreBar(palette),
                  const SizedBox(height: 12),
                  Expanded(
                    child: SingleChildScrollView(
                      child: _emailCard(em, palette),
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (!_answered) ...[
                    Row(children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _answer(true),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: BorderSide(color: palette.error),
                            foregroundColor: palette.error,
                          ),
                          icon: const Icon(Icons.warning_rounded),
                          label: const Text('Es phishing'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _answer(false),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: BorderSide(color: palette.success),
                            foregroundColor: palette.success,
                          ),
                          icon: const Icon(Icons.check_circle_outline),
                          label: const Text('Legítimo'),
                        ),
                      ),
                    ]),
                  ] else
                    _feedback(em, palette),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _scoreBar(AppPalette palette) {
    return Row(children: [
      _pill('$_aciertos aciertos', palette.success, palette),
      const SizedBox(width: 8),
      _pill('$_fallos fallos', palette.error, palette),
    ]);
  }

  Widget _pill(String text, Color color, AppPalette palette) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(text,
          style: TextStyle(color: color, fontWeight: FontWeight.w600)),
    );
  }

  Widget _emailCard(_PhishEmail em, AppPalette palette) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: palette.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            CircleAvatar(
              backgroundColor: palette.primary.withValues(alpha: 0.2),
              child: Text(em.from.substring(0, 1),
                  style: TextStyle(color: palette.primary)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(em.from,
                      style: TextStyle(
                          color: palette.text,
                          fontWeight: FontWeight.w600,
                          fontSize: 15)),
                  Text(em.fromReal,
                      style: TextStyle(
                          color: palette.text.withValues(alpha: 0.5),
                          fontSize: 12,
                          fontFamily: 'monospace')),
                ],
              ),
            ),
          ]),
          const SizedBox(height: 12),
          Text(em.subject,
              style: TextStyle(
                  color: palette.text,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(em.body,
              style: TextStyle(
                  color: palette.text.withValues(alpha: 0.85),
                  fontSize: 14,
                  height: 1.5)),
        ],
      ),
    );
  }

  Widget _feedback(_PhishEmail em, AppPalette palette) {
    final wasCorrect = _lastWasCorrect ?? false;
    final color = wasCorrect ? palette.success : palette.error;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              wasCorrect
                  ? (em.isPhishing
                      ? '¡Correcto! Era phishing.'
                      : '¡Correcto! Era legítimo.')
                  : (em.isPhishing
                      ? 'No detectaste el phishing.'
                      : 'Era legítimo, no había peligro.'),
              style: TextStyle(
                  color: color, fontWeight: FontWeight.bold, fontSize: 15)),
          if (em.isPhishing) ...[
            const SizedBox(height: 10),
            Text('Banderas rojas:',
                style: TextStyle(
                    color: palette.text.withValues(alpha: 0.7),
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            ...em.redFlags.map((f) => Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child:
                      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Icon(Icons.circle, size: 6, color: palette.error),
                    const SizedBox(width: 8),
                    Expanded(
                        child: Text(f,
                            style: TextStyle(
                                color: palette.text.withValues(alpha: 0.85),
                                fontSize: 13))),
                  ]),
                )),
          ],
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _next,
              style: FilledButton.styleFrom(
                  backgroundColor: palette.primary,
                  padding: const EdgeInsets.symmetric(vertical: 12)),
              child: Text(_index >= _emails.length - 1
                  ? 'Ver resultados'
                  : 'Siguiente correo'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _results(AppPalette palette) {
    final pct = (_aciertos / _emails.length * 100).round();
    final emoji = pct >= 85
        ? 'Excelente — instinto de seguridad afinado.'
        : pct >= 60
            ? 'Bien, pero hay espacio para detectar más.'
            : 'Cuidado: deberías repasar las señales de phishing.';
    return Expanded(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.shield_outlined, size: 80, color: palette.primary),
            const SizedBox(height: 16),
            Text('$_aciertos/${_emails.length}',
                style: TextStyle(
                    color: palette.text,
                    fontSize: 56,
                    fontWeight: FontWeight.bold)),
            Text('aciertos',
                style: TextStyle(color: palette.text.withValues(alpha: 0.6))),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(emoji,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: palette.text.withValues(alpha: 0.85),
                      fontSize: 15)),
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: () {
                setState(() {
                  _index = 0;
                  _aciertos = 0;
                  _fallos = 0;
                  _answered = false;
                  _xpAwarded = false;
                });
              },
              style: FilledButton.styleFrom(backgroundColor: palette.primary),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }
}
