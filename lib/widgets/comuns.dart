import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// Topo das telas internas: menu, sino com aviso e foto da usuária.
class TopoApp extends StatelessWidget {
  const TopoApp({super.key, this.aoVoltar});

  /// Quando informado, mostra a seta de voltar abaixo do topo (como em Escolhidos e Chat).
  final VoidCallback? aoVoltar;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.sort_rounded, color: Cores.texto),
            const Spacer(),
            Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(
                  Icons.notifications_none_rounded,
                  color: Cores.texto,
                ),
                Positioned(
                  right: 1,
                  top: 1,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Cores.coracao,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            const CircleAvatar(
              radius: 17,
              backgroundImage: AssetImage('assets/images/usuaria.jpg'),
            ),
          ],
        ),
        if (aoVoltar != null) ...[
          const SizedBox(height: 12),
          IconButton(
            onPressed: aoVoltar,
            icon: const Icon(Icons.arrow_back_rounded),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            tooltip: 'Voltar',
          ),
        ],
      ],
    );
  }
}

/// Campo "Encontrar um amigo..." com o botão roxo de lupa.
class CampoBusca extends StatelessWidget {
  const CampoBusca({super.key, required this.aoMudar});

  final ValueChanged<String> aoMudar;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            onChanged: aoMudar,
            decoration: const InputDecoration(
              hintText: 'Encontrar um amigo...',
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: Cores.primaria,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.search_rounded, color: Colors.white),
        ),
      ],
    );
  }
}

/// Avatar redondo com a inicial, para os donos dos pets.
class AvatarInicial extends StatelessWidget {
  const AvatarInicial({super.key, required this.nome, this.raio = 18});

  final String nome;
  final double raio;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: raio,
      backgroundColor: Cores.primariaClara,
      child: Text(
        nome.characters.first,
        style: TextStyle(
          color: Cores.primariaEscura,
          fontWeight: FontWeight.w700,
          fontSize: raio * 0.9,
        ),
      ),
    );
  }
}

/// Botão de coração que fica sobre a foto do pet.
class BotaoFavorito extends StatelessWidget {
  const BotaoFavorito({
    super.key,
    required this.ativo,
    required this.aoTocar,
    this.tamanho = 30,
  });

  final bool ativo;
  final VoidCallback aoTocar;
  final double tamanho;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: aoTocar,
        child: SizedBox(
          width: tamanho,
          height: tamanho,
          child: Icon(
            ativo ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: Cores.coracao,
            size: tamanho * 0.6,
          ),
        ),
      ),
    );
  }
}
