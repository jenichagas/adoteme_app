import 'package:adoteme/data/pets.dart';
import 'package:adoteme/main.dart';
import 'package:adoteme/screens/detalhe_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Detalhe ocupa a tela toda dentro da moldura de celular', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1500, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        builder: (c, child) => MolduraCelular(child: child!),
        home: DetalheScreen(pet: pets.first),
      ),
    );

    final moldura = tester.getRect(find.byType(DetalheScreen));
    final botao = tester.getRect(find.text('Adote-me'));

    // O botão "Adote-me" fica no pé da tela, não no meio.
    expect(moldura.bottom - botao.bottom, lessThan(60));
    expect(find.text('Amora'), findsOneWidget);
  });

  testWidgets('Coração alterna o pet nos Escolhidos', (tester) async {
    final antes = favoritos.value.contains('rex');
    alternarFavorito('rex');
    expect(favoritos.value.contains('rex'), !antes);
    alternarFavorito('rex');
    expect(favoritos.value.contains('rex'), antes);
  });
}
