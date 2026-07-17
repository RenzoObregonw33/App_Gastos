part of 'gastos_bloc.dart';

abstract class GastosState {
  final List<Gasto> gastos;
  final DateTime periodo;
  final String categoriaFiltro;
  final String periodoFiltro;
  final String busqueda;

  const GastosState({
    required this.gastos,
    required this.periodo,
    this.categoriaFiltro = 'Todas',
    this.periodoFiltro = 'Todos',
    this.busqueda = '',
  });

  double get totalGastos => gastos.fold(0, (sum, gasto) => sum + gasto.monto);
}

class GastosInitial extends GastosState {
  GastosInitial() : super(gastos: const [], periodo: DateTime.now());
}

class GastosLoading extends GastosState {
  const GastosLoading({
    required List<Gasto> gastos, 
    required DateTime periodo,
    required String categoriaFiltro,
    required String periodoFiltro,
    required String busqueda,
    }): super(
      gastos: gastos, 
      periodo: periodo, 
      categoriaFiltro: categoriaFiltro, 
      periodoFiltro: periodoFiltro, 
      busqueda: busqueda
    );
}

class GastosLoaded extends GastosState {
  const GastosLoaded({
    required List<Gasto> gastos, 
    required DateTime periodo,
    required String categoriaFiltro,
    required String periodoFiltro,
    required String busqueda,
  }): super(
        gastos: gastos, 
        periodo: periodo, 
        categoriaFiltro: categoriaFiltro, 
        periodoFiltro: periodoFiltro, 
        busqueda: busqueda
    );
}

class GastosError extends GastosState {
  final String mensaje;

  const GastosError({
    required List<Gasto> gastos,
    required DateTime periodo,
    required this.mensaje,
    required String categoriaFiltro,
    required String periodoFiltro,
    required String busqueda,
  }) : super(
        gastos: gastos, 
        periodo: periodo, 
        categoriaFiltro: categoriaFiltro, 
        periodoFiltro: periodoFiltro, 
        busqueda: busqueda
      );
}
