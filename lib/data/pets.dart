import 'package:flutter/foundation.dart';

enum Categoria { gato, cachorro, hamster }

extension CategoriaTexto on Categoria {
  String get nome => switch (this) {
    Categoria.gato => 'Gato',
    Categoria.cachorro => 'Cachorro',
    Categoria.hamster => 'Hamster',
  };

  String get icone => switch (this) {
    Categoria.gato => 'assets/images/icone-cat.png',
    Categoria.cachorro => 'assets/images/icone-dog.png',
    Categoria.hamster => 'assets/images/icone-hamster.png',
  };
}

class Pet {
  final String id;
  final String nome;
  final Categoria categoria;
  final String cidade;
  final String distancia;
  final String sexo;
  final String cor;
  final String raca;
  final String peso;
  final String idade;
  final String dono;
  final String foto;
  final String descricao;
  final String ultimaMensagem;

  const Pet({
    required this.id,
    required this.nome,
    required this.categoria,
    required this.cidade,
    required this.distancia,
    required this.sexo,
    required this.cor,
    required this.raca,
    required this.peso,
    required this.idade,
    required this.dono,
    required this.foto,
    required this.descricao,
    required this.ultimaMensagem,
  });

  bool get femea => sexo == 'Fêmea';
}

/// Pets do protótipo. Os dados de Amora, Nina, Sabrina e Nala vêm das telas do Figma.
/// Rex vem do site Adoteme, para a categoria Cachorro não ficar vazia.
const pets = <Pet>[
  Pet(
    id: 'amora',
    nome: 'Amora',
    categoria: Categoria.gato,
    cidade: 'Cariacica',
    distancia: '2,5 km',
    sexo: 'Fêmea',
    cor: 'Tigrada',
    raca: 'SRD',
    peso: '1,2 kg',
    idade: 'Adulto',
    dono: 'Laís Vicente',
    foto: 'assets/images/amora.jpg',
    descricao:
        'Essa pequena foi resgatada e hoje vive segura em lar temporário. '
        'É extremamente dócil, carinhosa, ronrona por qualquer carinho e adora tirar '
        'uma soneca no colo. Já está castrada, vacinada e vermifugada.',
    ultimaMensagem: 'Oi, consegue me enviar mais fotos?',
  ),
  Pet(
    id: 'nina',
    nome: 'Nina',
    categoria: Categoria.gato,
    cidade: 'Serra',
    distancia: '8 km',
    sexo: 'Fêmea',
    cor: 'Tigrada',
    raca: 'SRD',
    peso: '1,5 kg',
    idade: 'Adulto',
    dono: 'Silvia Salazar',
    foto: 'assets/images/nina.jpg',
    descricao:
        'Acolhida após ser encontrada em um terreno baldio, hoje é puro '
        'entusiasmo! No lar temporário, ela comanda a brincadeira e adora '
        'explorar cada cantinho da casa.',
    ultimaMensagem: 'Entendi, ela está vacinada?',
  ),
  Pet(
    id: 'sabrina',
    nome: 'Sabrina',
    categoria: Categoria.hamster,
    cidade: 'Vila Velha',
    distancia: '12 km',
    sexo: 'Fêmea',
    cor: 'Preta',
    raca: 'Sírio',
    peso: '0,1 kg',
    idade: 'Filhote',
    dono: 'Jamile Ferreira',
    foto: 'assets/images/sabrina.jpg',
    descricao:
        'Resgatada de um bueiro em um dia de chuva, a Sabrina se recuperou no '
        'lar temporário. É curiosa, ativa à noite e já come na mão.',
    ultimaMensagem: 'Ela convive com cachorro?',
  ),
  Pet(
    id: 'nala',
    nome: 'Nala',
    categoria: Categoria.gato,
    cidade: 'Cariacica',
    distancia: '3 km',
    sexo: 'Fêmea',
    cor: 'Mesclada',
    raca: 'SRD',
    peso: '1,2 kg',
    idade: 'Adulto',
    dono: 'Bruna Silva',
    foto: 'assets/images/nala.jpg',
    descricao:
        'Depois de um tempo difícil nas ruas, a Nala encontrou abrigo em um '
        'lar temporário. É tranquila, observadora e adora um cantinho ao sol.',
    ultimaMensagem: 'Oi, consegue me enviar mais fotos?',
  ),
  Pet(
    id: 'rex',
    nome: 'Rex',
    categoria: Categoria.cachorro,
    cidade: 'Vitória',
    distancia: '10 km',
    sexo: 'Macho',
    cor: 'Caramelo',
    raca: 'SRD',
    peso: '14 kg',
    idade: 'Adulto',
    dono: 'Marcos Lima',
    foto: 'assets/images/rex.jpg',
    descricao:
        'Caramelo de porte médio, brincalhão e muito companheiro. Adora '
        'passear e se dá bem com crianças e outros cachorros.',
    ultimaMensagem: 'Ele já foi castrado?',
  ),
];

Pet petPorId(String id) => pets.firstWhere((p) => p.id == id);

/// Estado global dos favoritos ("Escolhidos"). Começa com os 4 pets que aparecem
/// na tela Escolhidos do protótipo. Home, Detalhe e Escolhidos escutam esta lista.
final favoritos = ValueNotifier<Set<String>>({
  'amora',
  'nina',
  'sabrina',
  'nala',
});

void alternarFavorito(String id) {
  final novo = {...favoritos.value};
  if (!novo.remove(id)) novo.add(id);
  favoritos.value = novo;
}
