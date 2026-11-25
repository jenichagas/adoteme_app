import 'package:material_ui/material_ui.dart';

import 'screens/abertura_screen.dart';
import 'theme.dart';

void main() {
  runApp(const AdotemeApp());
}

class AdotemeApp extends StatelessWidget {
  const AdotemeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adoteme',
      debugShowCheckedModeBanner: false,
      theme: criarTema(),
      builder: (context, child) => MolduraCelular(child: child!),
      home: const AberturaScreen(),
    );
  }
}

/// Em tela larga (navegador no computador), mostra o app no tamanho de um celular,
/// centralizado. Num celular de verdade, o app ocupa a tela inteira normalmente.
class MolduraCelular extends StatelessWidget {
  const MolduraCelular({super.key, required this.child});

  final Widget child;

  static const _largura = 390.0;
  static const _altura = 844.0;

  @override
  Widget build(BuildContext context) {
    final tela = MediaQuery.sizeOf(context);
    if (tela.width < 600) return child;

    final altura = tela.height - 32 < _altura ? tela.height - 32 : _altura;

    return ColoredBox(
      color: const Color(0xFFE9E6F2),
      child: Center(
        child: Container(
          width: _largura,
          height: altura,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 30,
                offset: Offset(0, 10),
              ),
            ],
          ),
          // Informa às telas o tamanho da moldura, não o da janela inteira.
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(size: Size(_largura, altura)),
            child: child,
          ),
        ),
      ),
    );
  }
}
