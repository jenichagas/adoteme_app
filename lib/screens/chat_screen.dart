import 'package:material_ui/material_ui.dart';

import '../data/pets.dart';
import '../theme.dart';
import '../widgets/comuns.dart';
import 'detalhe_screen.dart';

/// Tela 9 do protótipo: "Chat" (lista de conversas sobre cada pet).
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key, required this.aoVoltar});

  final VoidCallback aoVoltar;

  @override
  Widget build(BuildContext context) {
    // As conversas do protótipo: uma para cada gata/hamster que aparece no Figma.
    final conversas = pets.where((p) => p.id != 'rex').toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TopoApp(aoVoltar: aoVoltar),
            const SizedBox(height: 22),
            Text(
              'Chats',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: Cores.primariaEscura),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: conversas.length,
                itemBuilder: (context, i) {
                  final pet = conversas[i];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(vertical: 6),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        pet.foto,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      pet.nome,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    subtitle: Row(
                      children: [
                        const Icon(
                          Icons.done_all_rounded,
                          size: 14,
                          color: Cores.verde,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            pet.ultimaMensagem,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Cores.textoSecundario,
                            ),
                          ),
                        ),
                      ],
                    ),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => DetalheScreen(pet: pet),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
