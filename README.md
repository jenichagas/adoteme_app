# Adoteme — app em Flutter

Implementação em Flutter das telas do protótipo **Adoteme**, um app que conecta animais resgatados a famílias que querem adotar. As telas seguem o design feito no Figma nos trabalhos anteriores.

## Integrante

- Jeniffer Chagas

## Links

- **Protótipo original (Figma):** https://www.figma.com/design/cBK0lnEhJfxNLUaupqb5mv/adotepet
- **Site do trabalho anterior (UI/UX):** https://github.com/jenichagas/adoteme-uiux
- **Vídeo de apresentação:** https://youtu.be/UEocWrPNHvw

## Telas implementadas

| # | Tela no Figma | Arquivo | O que faz |
| --- | --- | --- | --- |
| 1 | Started screen | `abertura_screen.dart` | Foto em arco, título e botão **Começar**, que abre o login |
| 2 | Login | `login_screen.dart` | E-mail e senha com validação, mostrar/ocultar senha, botões sociais e **Entrar** |
| 3 | Home Screen | `home_screen.dart` | Busca por nome, banner, filtro por categoria (Gato, Cachorro, Hamster) e cards dos pets |
| 4 | Escolhidos | `escolhidos_screen.dart` | Lista dos pets favoritados, com busca; o coração tira o pet da lista na hora |
| 5 a 8 | Detail Screen (Amora, Nina, Sabrina, Nala) | `detalhe_screen.dart` | Uma tela só que recebe o pet: foto, características, dono, descrição e **Adote-me** |
| 9 | Chat | `chat_screen.dart` | Conversas sobre cada pet; tocar numa conversa abre o pet |
| 10 | Perfil | `perfil_screen.dart` | Conta verificada, opções da conta e **Sair**, que volta para o login |

## Navegação

```
Abertura ──Começar──▶ Login ──Entrar──▶ Principal (barra inferior)
                                          ├── Home ───────card──▶ Detalhe
                                          ├── Escolhidos ─item──▶ Detalhe
                                          ├── Chat ───conversa──▶ Detalhe
                                          └── Perfil ────Sair───▶ Login
Detalhe ──botão de mensagem──▶ aba Chat
```

- `Navigator.push` abre o login e o detalhe; a seta e o botão voltar do celular retornam.
- `Navigator.pushAndRemoveUntil` é usado no **Entrar** e no **Sair**, para o "voltar" não cair numa tela que não faz mais sentido (o login depois de entrar, ou o app depois de sair).
- A barra inferior usa `NavigationBar` + `IndexedStack`, que mantém o estado de cada aba (o que foi digitado na busca, por exemplo) ao trocar.
- A foto do pet tem um `Hero`, que anima a imagem do card até o topo do detalhe.

## Estado compartilhado

Os favoritos ("Escolhidos") ficam num `ValueNotifier<Set<String>>` em `lib/data/pets.dart`. A Home, o Detalhe e os Escolhidos escutam essa lista com `ValueListenableBuilder`, então marcar o coração em qualquer tela atualiza as outras sem precisar de pacote de gerenciamento de estado.

## Estrutura de pastas

```
adoteme_app/
├── pubspec.yaml              → dependências (google_fonts) e a pasta de imagens
├── assets/images/            → fotos dos pets, das pessoas e ícones das categorias
├── lib/
│   ├── main.dart             → app, tema e moldura de celular para o navegador
│   ├── theme.dart            → cores do protótipo, Poppins e Nunito Sans
│   ├── data/pets.dart        → modelo Pet, lista de pets e favoritos
│   ├── widgets/comuns.dart   → topo, campo de busca, avatar e botão de coração
│   └── screens/              → uma tela por arquivo (tabela acima)
└── test/detalhe_test.dart    → testes do layout do detalhe e dos favoritos
```

## Identidade visual

Mesma paleta e tipografia do protótipo:

| Cor | Hex | Uso |
| --- | --- | --- |
| Primária | `#7C6BAA` | Botões, abas ativas, títulos de seção |
| Primária escura | `#5F4F8A` | Títulos e texto sobre fundo claro |
| Primária clara | `#EDE9F7` | Fundo do avatar e da aba ativa |
| Coração | `#E8544E` | Favoritos e avisos |
| Texto | `#2E2A3D` | Texto principal |

Títulos em **Poppins** e corpo em **Nunito Sans**, pelo pacote `google_fonts`.

## Como executar

Requisito: **Flutter 3.50 ou mais recente** (o projeto usa o pacote `material_ui`, que substituiu o `flutter/material.dart` nessa versão).

```bash
# 1. Baixar as dependências
flutter pub get

# 2. Rodar no Chrome
flutter run -d chrome

# 3. Ou num celular/emulador Android conectado
flutter run

# 4. Rodar os testes
flutter test
```

No navegador do computador, o app aparece numa moldura do tamanho de um celular (390 × 844). Num celular de verdade, ele ocupa a tela inteira.

Para entrar, qualquer e-mail com `@` e senha com 4 caracteres ou mais funcionam: o login é só visual, não há servidor.

## Diferenças em relação ao Figma

- A **Sabrina** aparece no Figma como gata preta. Como o trabalho anterior não tinha foto dela, usei a foto da Sabrina do site Adoteme, onde ela é um hamster preto.
- O **Rex** (cachorro) veio do site, para o filtro Cachorro ter resultado.
- Os textos em inglês do Figma ("Adopt pet", "Terms & Conditions", "Privacy Policy", "Customer Services") foram traduzidos para português.
- As 4 telas de detalhe do Figma viraram uma tela só, que recebe o pet como parâmetro.
