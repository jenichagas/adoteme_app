import 'package:material_ui/material_ui.dart';

import '../data/pets.dart';
import '../theme.dart';
import '../widgets/comuns.dart';
import 'detalhe_screen.dart';

/// Tela 4 do protótipo: "Escolhidos" (os pets favoritados).
class EscolhidosScreen extends StatefulWidget {
  const EscolhidosScreen({super.key, required this.aoVoltar});

  final VoidCallback aoVoltar;

  @override
  State<EscolhidosScreen> createState() => _EscolhidosScreenState();
}

class _EscolhidosScreenState extends State<EscolhidosScreen> {
  String _busca = '';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TopoApp(aoVoltar: widget.aoVoltar),
            const SizedBox(height: 14),
            CampoBusca(aoMudar: (v) => setState(() => _busca = v)),
            const SizedBox(height: 22),
            Text(
              'Escolhidos por você',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: Cores.primariaEscura),
            ),
            const SizedBox(height: 8),
            Expanded(
              // Escuta os favoritos: desmarcar o coração aqui ou no Detalhe tira o pet da lista na hora.
              child: ValueListenableBuilder<Set<String>>(
                valueListenable: favoritos,
                builder: (context, favs, _) {
                  final lista = pets
                      .where((p) => favs.contains(p.id))
                      .where(
                        (p) =>
                            p.nome.toLowerCase().contains(_busca.toLowerCase()),
                      )
                      .toList();

                  if (lista.isEmpty) {
                    return const Center(
                      child: Text(
                        'Nenhum pet escolhido ainda.\nToque no coração para guardar aqui.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Cores.textoSecundario),
                      ),
                    );
                  }

                  return ListView.separated(
                    itemCount: lista.length,
                    separatorBuilder: (_, _) =>
                        const Divider(color: Cores.borda, height: 1),
                    itemBuilder: (_, i) => _ItemEscolhido(pet: lista[i]),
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

class _ItemEscolhido extends StatelessWidget {
  const _ItemEscolhido({required this.pet});

  final Pet pet;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => DetalheScreen(pet: pet))),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                pet.foto,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pet.nome,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: 'Lar temporário',
                          style: TextStyle(color: Cores.laranja),
                        ),
                        const TextSpan(text: '  ·  '),
                        TextSpan(text: pet.idade),
                      ],
                    ),
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 13,
                        color: Cores.textoSecundario,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        pet.cidade,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Cores.textoSecundario,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Tirar dos escolhidos',
              onPressed: () => alternarFavorito(pet.id),
              icon: const Icon(Icons.favorite_rounded, color: Cores.coracao),
            ),
          ],
        ),
      ),
    );
  }
}
