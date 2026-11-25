import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import 'login_screen.dart';

/// Tela 1 do protótipo: "Started screen".
class AberturaScreen extends StatelessWidget {
  const AberturaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            children: [
              const Spacer(),
              // Foto em formato de arco, como no Figma.
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(200),
                  bottom: Radius.circular(24),
                ),
                child: Image.asset(
                  'assets/images/abertura.jpg',
                  height: 380,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  alignment: const Alignment(0.1, 0),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Conectando corações\n& patinhas',
                textAlign: TextAlign.center,
                style: texto.headlineSmall,
              ),
              const SizedBox(height: 12),
              const Text(
                'Dê um lar cheio de carinho para quem só precisa de amor. '
                'A felicidade começa com um resgate.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Cores.textoSecundario, height: 1.4),
              ),
              const Spacer(),
              SizedBox(
                width: 180,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  ),
                  child: const Text('Começar'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
