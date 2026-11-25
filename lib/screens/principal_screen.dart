import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import 'chat_screen.dart';
import 'escolhidos_screen.dart';
import 'home_screen.dart';
import 'perfil_screen.dart';

/// Aba selecionada na barra inferior. Fica fora do widget para o Detalhe
/// conseguir abrir a aba Chat ao tocar no botão de mensagem.
final abaAtual = ValueNotifier<int>(0);

/// Estrutura com a barra inferior do protótipo: Home, Escolhidos, Chat e Perfil.
class PrincipalScreen extends StatelessWidget {
  const PrincipalScreen({super.key});

  void _irParaHome() => abaAtual.value = 0;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: abaAtual,
      builder: (context, aba, _) {
        return Scaffold(
          // IndexedStack mantém o estado de cada aba (busca digitada, rolagem) ao trocar.
          body: IndexedStack(
            index: aba,
            children: [
              const HomeScreen(),
              EscolhidosScreen(aoVoltar: _irParaHome),
              ChatScreen(aoVoltar: _irParaHome),
              PerfilScreen(aoVoltar: _irParaHome),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: aba,
            onDestinationSelected: (i) => abaAtual.value = i,
            backgroundColor: Colors.white,
            indicatorColor: Cores.primariaClara,
            height: 68,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded, color: Cores.primaria),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.favorite_border_rounded),
                selectedIcon: Icon(
                  Icons.favorite_rounded,
                  color: Cores.primaria,
                ),
                label: 'Escolhidos',
              ),
              NavigationDestination(
                icon: Badge(
                  smallSize: 8,
                  backgroundColor: Cores.coracao,
                  child: Icon(Icons.chat_bubble_outline_rounded),
                ),
                selectedIcon: Badge(
                  smallSize: 8,
                  backgroundColor: Cores.coracao,
                  child: Icon(Icons.chat_bubble_rounded, color: Cores.primaria),
                ),
                label: 'Chat',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded, color: Cores.primaria),
                label: 'Perfil',
              ),
            ],
          ),
        );
      },
    );
  }
}
