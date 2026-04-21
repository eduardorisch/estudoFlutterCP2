enum Jogos{pvc, vvf}
extension JogosExtension on Jogos{
  String get title {
    switch(this){
      case Jogos.pvc:
        return 'Palmeiras vs Corintias';
      case Jogos.vvf:
        return 'Vasco vs Flamengo';
    }
  }
}