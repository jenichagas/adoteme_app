import 'package:material_ui/material_ui.dart';

import '../data/pets.dart';
import '../theme.dart';
import '../widgets/comuns.dart';
import 'detalhe_screen.dart';

/// Tela 3 do protótipo: "Home Screen".
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Categoria? _categoria =
      Categoria.gato; // no Figma, "gato" aparece selecionado
  String _busca = '';

  List<Pet> get _petsVisiveis => pets.where((p) {
    final daCategoria = _categoria == null || p.categoria == _categoria;
    final daBusca = p.nome.toLowerCase().contains(_busca.toLowerCase());
    return daCategoria && daBusca;
  }).toList();

  void _selecionarCategoria(Categoria c) {
    // Tocar de novo na categoria ativa tira o filtro.
    setState(() => _categoria = _categoria == c ? null : c);
  }

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;
    final lista = _petsVisiveis;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          const TopoApp(),
          const SizedBox(height: 18),
          CampoBusca(aoMudar: (v) => setState(() => _busca = v)),
          const SizedBox(height: 18),
          const _Banner(),
          const SizedBox(height: 22),
          _Cabecalho(
            titulo: 'Pet Categorias',
            acao: 'Mais Categorias',
            aoTocar: () => setState(() => _categoria = null),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final c in Categoria.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _ChipCategoria(
                      categoria: c,
                      ativa: _categoria == c,
                      aoTocar: () => _selecionarCategoria(c),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          _Cabecalho(
            titulo: 'Adote um pet',
            acao: 'Ver tudo',
            aoTocar: () => setState(() => _categoria = null),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 250,
            child: lista.isEmpty
                ? Center(
                    child: Text(
                      'Nenhum pet encontrado',
                      style: texto.bodyMedium?.copyWith(
                        color: Cores.textoSecundario,
                      ),
                    ),
                  )
                : ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: lista.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 14),
                    itemBuilder: (_, i) => _CardPet(pet: lista[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Cores.primaria,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          const Positioned(
            left: 150,
            top: 14,
            child: Icon(Icons.pets, color: Colors.white24, size: 22),
          ),
          const Positioned(
            left: 110,
            bottom: 12,
            child: Icon(Icons.pets, color: Colors.white24, size: 16),
          ),
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: 150,
            child: Image.asset(
              'assets/images/usuaria.jpg',
              fit: BoxFit.cover,
              alignment: const Alignment(0, -0.6),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Mude um\ndestino.\nAdote hoje.',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(color: Colors.white, height: 1.15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Cabecalho extends StatelessWidget {
  const _Cabecalho({
    required this.titulo,
    required this.acao,
    required this.aoTocar,
  });

  final String titulo;
  final String acao;
  final VoidCallback aoTocar;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          titulo,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(color: Cores.primariaEscura),
        ),
        const Spacer(),
        GestureDetector(
          onTap: aoTocar,
          child: Text(
            acao,
            style: const TextStyle(fontSize: 12, color: Cores.textoSecundario),
          ),
        ),
      ],
    );
  }
}

class _ChipCategoria extends StatelessWidget {
  const _ChipCategoria({
    required this.categoria,
    required this.ativa,
    required this.aoTocar,
  });

  final Categoria categoria;
  final bool ativa;
  final VoidCallback aoTocar;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ativa ? Cores.primaria : Cores.superficieSuave,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: aoTocar,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 6, 14, 6),
          child: Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: Colors.white,
                backgroundImage: AssetImage(categoria.icone),
              ),
              const SizedBox(width: 6),
              Text(
                categoria.nome,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: ativa ? Colors.white : Cores.texto,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardPet extends StatelessWidget {
  const _CardPet({required this.pet});

  final Pet pet;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => DetalheScreen(pet: pet))),
      child: Container(
        width: 170,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Hero(
                      tag: 'foto-${pet.id}',
                      child: Image.asset(pet.foto, fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: ValueListenableBuilder<Set<String>>(
                      valueListenable: favoritos,
                      builder: (_, favs, _) => BotaoFavorito(
                        ativo: favs.contains(pet.id),
                        aoTocar: () => alternarFavorito(pet.id),
                        tamanho: 26,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        pet.nome,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const Spacer(),
                      Icon(
                        pet.femea ? Icons.female_rounded : Icons.male_rounded,
                        size: 18,
                        color: Cores.primaria,
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: Cores.textoSecundario,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${pet.cidade} (${pet.distancia})',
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
          ],
        ),
      ),
    );
  }
}
