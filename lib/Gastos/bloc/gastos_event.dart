part of 'gastos_bloc.dart';

abstract class GastosEvent {}

class CargarGastosEvent extends GastosEvent {}

class AgregarGastosEvent extends GastosEvent {
  final Gasto gasto;
  AgregarGastosEvent(this.gasto);
}

class ActualizarGastosEvent extends GastosEvent {
  final Gasto gasto;

  ActualizarGastosEvent(this.gasto);
}

class EliminarGastosEvent extends GastosEvent {
  final int id;
  EliminarGastosEvent(this.id);
}

class CambiarPeriodoEvent extends GastosEvent {
  final DateTime periodo;

  CambiarPeriodoEvent(this.periodo);
}

class IrMesAnteriorEvent extends GastosEvent {}

class IrMesSiguienteEvent extends GastosEvent {}

class CambiarCategoriaFiltroEvent extends GastosEvent {
  final String categoria;

  CambiarCategoriaFiltroEvent(this.categoria);
}

class CambiarPeriodoFiltroEvent extends GastosEvent {
  final String periodoFiltro;

  CambiarPeriodoFiltroEvent(this.periodoFiltro);
}

class CambiarBusquedaEvent extends GastosEvent {
  final String query;

  CambiarBusquedaEvent(this.query);
}