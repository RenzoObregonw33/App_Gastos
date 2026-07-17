
class ListaOpciones {
  static List<String> opcionesOrden = [
    'Fecha descendente',
    'Fecha ascendente',
    'Monto Mayor',
    'Monto Menor',
    'Descripcion A-Z',
    'Descripcion Z-A',
  ];

   static List ordenarGastos(List gastos, String ordenSeleccionado) {
    List copia = List.from(gastos);
    switch (ordenSeleccionado) {
      case 'Fecha descendente':
        copia.sort((a, b) => b.fecha.compareTo(a.fecha));
        break;
      case 'Fecha ascendente':
        copia.sort((a, b) => a.fecha.compareTo(b.fecha));
        break;
      case 'Monto Mayor':
        copia.sort((a, b) => b.monto.compareTo(a.monto));
        break;
      case 'Monto Menor':
        copia.sort((a, b) => a.monto.compareTo(b.monto));
        break;
      case 'Descripcion A-Z':
        copia.sort((a, b) => a.descripcion.compareTo(b.descripcion));
        break;
      case 'Descripcion Z-A':
        copia.sort((a, b) => b.descripcion.compareTo(a.descripcion));
        break;
    }
    return copia;
  }
}
