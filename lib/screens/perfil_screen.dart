import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import 'login_screen.dart';
import 'principal_screen.dart';

/// Tela 10 do protótipo: "Perfil".
class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key, required this.aoVoltar});

  final VoidCallback aoVoltar;

  void _sair(BuildContext context) {
    // Volta para o login e apaga o histórico, para o "voltar" não reabrir o app logado.
    abaAtual.value = 0;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  void _emBreve(BuildContext context, String item) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$item: disponível em breve')));
  }

  @override
  Widget build(BuildContext context) {
    final titulo = Theme.of(context).textTheme.titleMedium
        ?.copyWith(color: Cores.primariaEscura);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: aoVoltar,
              icon: const Icon(Icons.arrow_back_rounded),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              tooltip: 'Voltar',
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage('assets/images/usuaria.jpg'),
              ),
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE7F6EC),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.verified_rounded,
                        size: 14,
                        color: Cores.verde,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Conta verificada',
                        style: TextStyle(
                          fontSize: 11,
                          color: Cores.verde,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text('Conta e Segurança', style: titulo),
          _ItemPerfil(
            icone: Icons.key_outlined,
            texto: 'Configurações da conta',
            aoTocar: () => _emBreve(context, 'Configurações da conta'),
          ),
          const SizedBox(height: 20),
          Text('Geral', style: titulo),
          _ItemPerfil(
            icone: Icons.description_outlined,
            texto: 'Termos e Condições',
            aoTocar: () => _emBreve(context, 'Termos e Condições'),
          ),
          _ItemPerfil(
            icone: Icons.privacy_tip_outlined,
            texto: 'Política de Privacidade',
            aoTocar: () => _emBreve(context, 'Política de Privacidade'),
          ),
          _ItemPerfil(
            icone: Icons.support_agent_outlined,
            texto: 'Atendimento',
            aoTocar: () => _emBreve(context, 'Atendimento'),
          ),
          const SizedBox(height: 28),
          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: 110,
              child: FilledButton(
                onPressed: () => _sair(context),
                child: const Text('Sair'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemPerfil extends StatelessWidget {
  const _ItemPerfil({
    required this.icone,
    required this.texto,
    required this.aoTocar,
  });

  final IconData icone;
  final String texto;
  final VoidCallback aoTocar;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(icone, color: Cores.texto, size: 20),
          title: Text(texto, style: const TextStyle(fontSize: 14)),
          trailing: const Icon(Icons.chevron_right_rounded, color: Cores.texto),
          onTap: aoTocar,
        ),
        const Divider(color: Cores.borda, height: 1),
      ],
    );
  }
}
