enum Ingressos{arquibancada, cadeira, camarote}
extension IngressosExtension on Ingressos{
  String get title {
    switch(this){
      case Ingressos.arquibancada:
        return 'Arquibancada';
      case Ingressos.cadeira:
        return 'Cadeira';
      case Ingressos.camarote:
        return 'Camarote';
    }
  }
  double get price {
    switch(this){
      case Ingressos.arquibancada:
        return 50.00;
      case Ingressos.cadeira:
        return 90.00;
      case Ingressos.camarote:
        return 160.00;
    }
  }
}