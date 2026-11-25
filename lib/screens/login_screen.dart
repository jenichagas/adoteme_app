import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import 'principal_screen.dart';

/// Tela 2 do protótipo: "Login".
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  bool _senhaVisivel = false;

  void _entrar() {
    // Protótipo: não há servidor. Só confere se os campos estão preenchidos
    // e segue para a tela principal, trocando a rota para o "voltar" não cair no login.
    if (!_form.currentState!.validate()) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const PrincipalScreen()),
      (_) => false,
    );
  }

  void _avisoEmBreve(String recurso) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$recurso: disponível em breve')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(140),
                  ),
                  child: Image.asset(
                    'assets/images/login.jpg',
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 28),
                const _Rotulo('Email'),
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'email@exemplo.com',
                  ),
                  validator: (v) => (v == null || !v.contains('@'))
                      ? 'Informe um e-mail válido'
                      : null,
                ),
                const SizedBox(height: 16),
                const _Rotulo('Senha'),
                TextFormField(
                  obscureText: !_senhaVisivel,
                  decoration: InputDecoration(
                    hintText: '••••••••••••',
                    suffixIcon: IconButton(
                      icon: Icon(
                        _senhaVisivel
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: () =>
                          setState(() => _senhaVisivel = !_senhaVisivel),
                    ),
                  ),
                  validator: (v) => (v == null || v.length < 4)
                      ? 'A senha precisa ter 4 caracteres ou mais'
                      : null,
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      foregroundColor: Cores.primaria,
                    ),
                    onPressed: () => _avisoEmBreve('Recuperar senha'),
                    child: const Text('Esqueceu a senha?'),
                  ),
                ),
                const SizedBox(height: 10),
                FilledButton(onPressed: _entrar, child: const Text('Entrar')),
                const SizedBox(height: 24),
                const Row(
                  children: [
                    Expanded(child: Divider(color: Cores.borda)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'ou',
                        style: TextStyle(color: Cores.textoSecundario),
                      ),
                    ),
                    Expanded(child: Divider(color: Cores.borda)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _BotaoSocial(
                      icone: Icons.facebook,
                      aoTocar: () => _avisoEmBreve('Facebook'),
                    ),
                    _BotaoSocial(
                      texto: 'G',
                      aoTocar: () => _avisoEmBreve('Google'),
                    ),
                    _BotaoSocial(
                      icone: Icons.camera_alt_outlined,
                      aoTocar: () => _avisoEmBreve('Instagram'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    const Text(
                      'Não possui conta? ',
                      style: TextStyle(color: Cores.texto),
                    ),
                    GestureDetector(
                      onTap: () => _avisoEmBreve('Cadastro'),
                      child: const Text(
                        'Cadastre-se agora!',
                        style: TextStyle(
                          color: Cores.primaria,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Rotulo extends StatelessWidget {
  const _Rotulo(this.texto);
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(texto, style: const TextStyle(fontWeight: FontWeight.w700)),
    );
  }
}

class _BotaoSocial extends StatelessWidget {
  const _BotaoSocial({this.icone, this.texto, required this.aoTocar});

  final IconData? icone;
  final String? texto;
  final VoidCallback aoTocar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: OutlinedButton(
        onPressed: aoTocar,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(44, 44),
          padding: EdgeInsets.zero,
          side: const BorderSide(color: Cores.primaria),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          foregroundColor: Cores.primariaEscura,
        ),
        child: icone != null
            ? Icon(icone, size: 20)
            : Text(
                texto!,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
      ),
    );
  }
}
