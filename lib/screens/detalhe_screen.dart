import 'package:material_ui/material_ui.dart';

import '../data/pets.dart';
import '../theme.dart';
import '../widgets/comuns.dart';
import 'principal_screen.dart';

/// Telas 5 a 8 do protótipo: "Detail Screen" (Amora, Nina, Sabrina, Nala).
/// No Figma são 4 telas iguais com dados diferentes; aqui é uma tela só que recebe o pet.
class DetalheScreen extends StatelessWidget {
  const DetalheScreen({super.key, required this.pet});

  final Pet pet;

  void _confirmarAdocao(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.favorite_rounded, color: Cores.coracao, size: 44),
            const SizedBox(height: 12),
            Text(
              'Pedido enviado!',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              '${pet.dono} recebeu seu interesse em adotar ${pet.femea ? 'a' : 'o'} ${pet.nome} '
              'e vai responder pelo chat.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Cores.textoSecundario, height: 1.4),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Ok'),
            ),
          ],
        ),
      ),
    );
  }

  void _abrirChat(BuildContext context) {
    abaAtual.value = 2;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final altura = MediaQuery.sizeOf(context).height;
    final texto = Theme.of(context).textTheme;

    return Scaffold(
      // StackFit.expand: o Stack ocupa a tela toda. Sem isso ele ficaria do tamanho
      // da barra de botões (o único filho sem posição) e cortaria a foto e o cartão.
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Foto ocupando a parte de cima da tela.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: altura * 0.46,
            child: Hero(
              tag: 'foto-${pet.id}',
              child: Image.asset(pet.foto, fit: BoxFit.cover),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => Navigator.of(context).pop(),
                        child: const SizedBox(
                          width: 34,
                          height: 34,
                          child: Icon(Icons.arrow_back_rounded, size: 20),
                        ),
                      ),
                    ),
                    const Spacer(),
                    ValueListenableBuilder<Set<String>>(
                      valueListenable: favoritos,
                      builder: (_, favs, _) => BotaoFavorito(
                        ativo: favs.contains(pet.id),
                        aoTocar: () => alternarFavorito(pet.id),
                        tamanho: 34,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Cartão branco por cima da foto, com o puxador no topo.
          Positioned.fill(
            top: altura * 0.42,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Cores.borda,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(22, 14, 22, 12),
                      children: [
                        Text(pet.nome, style: texto.headlineSmall),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 16,
                              color: Cores.textoSecundario,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              pet.cidade,
                              style: const TextStyle(
                                color: Cores.textoSecundario,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            _Caracteristica(valor: pet.sexo, rotulo: 'Sexo'),
                            _Caracteristica(valor: pet.cor, rotulo: 'Cor'),
                            _Caracteristica(valor: pet.raca, rotulo: 'Raça'),
                            _Caracteristica(valor: pet.peso, rotulo: 'Peso'),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            AvatarInicial(nome: pet.dono),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Dono',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Cores.textoSecundario,
                                    ),
                                  ),
                                  Text(
                                    pet.dono,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            _BotaoRedondo(
                              icone: Icons.call_outlined,
                              dica: 'Ligar',
                              aoTocar: () => ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Ligando para ${pet.dono}...',
                                      ),
                                    ),
                                  ),
                            ),
                            const SizedBox(width: 8),
                            _BotaoRedondo(
                              icone: Icons.chat_bubble_outline_rounded,
                              dica: 'Abrir chat',
                              aoTocar: () => _abrirChat(context),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Text(
                          pet.descricao,
                          style: const TextStyle(
                            color: Cores.textoSecundario,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(22, 4, 22, 16),
                      child: FilledButton(
                        onPressed: () => _confirmarAdocao(context),
                        child: const Text('Adote-me'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Caracteristica extends StatelessWidget {
  const _Caracteristica({required this.valor, required this.rotulo});

  final String valor;
  final String rotulo;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Cores.borda),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              valor,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              rotulo,
              style: const TextStyle(
                fontSize: 10,
                color: Cores.textoSecundario,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BotaoRedondo extends StatelessWidget {
  const _BotaoRedondo({
    required this.icone,
    required this.dica,
    required this.aoTocar,
  });

  final IconData icone;
  final String dica;
  final VoidCallback aoTocar;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: dica,
      child: Material(
        color: Cores.primaria,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: aoTocar,
          child: SizedBox(
            width: 36,
            height: 36,
            child: Icon(icone, color: Colors.white, size: 18),
          ),
        ),
      ),
    );
  }
}
