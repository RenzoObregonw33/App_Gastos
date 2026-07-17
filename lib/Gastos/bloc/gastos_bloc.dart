import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyectoai/models/gasto_model.dart';
//import 'package:proyectoai/services/Database/db_sql_services.dart';
import 'package:proyectoai/services/api_services.dart';

part 'gastos_event.dart';
part 'gastos_state.dart';

class GastosBloc extends Bloc<GastosEvent, GastosState> {
  GastosBloc() : super(GastosInitial()) {
    on<CargarGastosEvent>(_onCargarGastos);
    on<AgregarGastosEvent>(_onAgregarGasto);
    on<ActualizarGastosEvent>(_onActualizarGasto);
    on<EliminarGastosEvent>(_onEliminarGasto);

    on<CambiarPeriodoEvent>(_onCambiarPeriodo);
    on<IrMesAnteriorEvent>(_onIrMesAnterior);
    on<IrMesSiguienteEvent>(_onIrMesSiguiente);

    on<CambiarCategoriaFiltroEvent>(_onCambiarCategoriaFiltro);
    on<CambiarPeriodoFiltroEvent>(_onCambiarPeriodoFiltro);
    on<CambiarBusquedaEvent>(_onCambiarBusqueda);
    
  }

  Future<void> _onCargarGastos(
    CargarGastosEvent event,
    Emitter<GastosState> emit,
  ) async {
    emit(GastosLoading(gastos: state.gastos, periodo: state.periodo, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));
    try {
      final gastos = await ApiServices.obtenerGastos(); 
      emit(GastosLoaded(gastos: gastos, periodo: state.periodo, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));
    } catch (_) {
      emit(
        GastosError(gastos: state.gastos, periodo: state.periodo, mensaje: 'Error al cargar gastos', categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda),
      );
    }
  }

  Future<void> _onAgregarGasto(
    AgregarGastosEvent event,
    Emitter<GastosState> emit,
  ) async {
    print("ENTRO AL BLOC");
    emit(GastosLoading(gastos: state.gastos, periodo: state.periodo, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));
    try {
      // 1. Crear gasto en backend
      await ApiServices.crearGasto(event.gasto);

      // 2. Volver a obtener lista actualizada
      final gastos = await ApiServices.obtenerGastos();
      print("LISTA ACTUALIZADA: $gastos");

      // 3. Emitir estado con lista actualizada
      emit(GastosLoaded(gastos: gastos, periodo: state.periodo, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));
    } catch (_) {
      emit(
        GastosError(gastos: state.gastos, periodo: state.periodo, mensaje: 'Error al agregar gasto', categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda),
      );
    }
    
  }

  Future<void> _onEliminarGasto(
    EliminarGastosEvent event,
    Emitter<GastosState> emit,
  ) async {
    emit(GastosLoading(gastos: state.gastos, periodo: state.periodo, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));
    try {
      print("ELIMINANDO ID: ${event.id}");
      // 🔴 1. Eliminar en backend
      await ApiServices.eliminarGasto(event.id);

      // 🔴 2. Volver a obtener lista actualizada
      final gastos = await ApiServices.obtenerGastos();
      print("LISTA ACTUALIZADA: $gastos");

      // 🔴 3. Actualizar UI
      emit(GastosLoaded(gastos: gastos, periodo: state.periodo, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));
    } catch (_) {
      emit(
        GastosError(gastos: state.gastos, periodo: state.periodo, mensaje: 'Error al eliminar gasto', categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda),
      );
    }
  }

  Future<void> _onActualizarGasto(
    ActualizarGastosEvent event,
    Emitter<GastosState> emit,
  ) async {
    emit(GastosLoading(gastos: state.gastos, periodo: state.periodo, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));
    try {
      // 🔥 Actualizar en backend
      await ApiServices.actualizarGasto(event.gasto);

      // 🔥 Obtener lista nueva
      final gastos = await ApiServices.obtenerGastos();

      // 🔥 Refrescar UI
      emit(GastosLoaded(gastos: gastos, periodo: state.periodo, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));
    } catch (_) {
      emit(
        GastosError(gastos: state.gastos, periodo: state.periodo, mensaje: 'Error al actualizar gasto', categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda),
      );
    }
  }

  void _onCambiarPeriodo(
    CambiarPeriodoEvent event,
    Emitter<GastosState> emit,
  )  {
    emit(GastosLoading(gastos: state.gastos, periodo: event.periodo, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));   
  }

  void _onIrMesAnterior(
    IrMesAnteriorEvent event,
    Emitter<GastosState> emit,
  ) {
    final p = state.periodo;
    final prevMonth = DateTime(p.year, p.month - 1);
    emit(GastosLoading(gastos: state.gastos, periodo: prevMonth, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));
  }

  void _onIrMesSiguiente(
    IrMesSiguienteEvent event,
    Emitter<GastosState> emit,
  ) {
    final p = state.periodo;
    final nextMonth = DateTime(p.year, p.month + 1);
    emit(GastosLoading(gastos: state.gastos, periodo: nextMonth, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));
  }

  void _onCambiarCategoriaFiltro(
    CambiarCategoriaFiltroEvent event,
    Emitter<GastosState> emit,
  ) {
    emit(GastosLoaded(gastos: state.gastos, periodo: state.periodo, categoriaFiltro: event.categoria, periodoFiltro: state.periodoFiltro, busqueda: state.busqueda));
  }

  void _onCambiarPeriodoFiltro(
    CambiarPeriodoFiltroEvent event,
    Emitter<GastosState> emit,
  ) {
    emit(GastosLoaded(gastos: state.gastos, periodo: state.periodo, categoriaFiltro: state.categoriaFiltro, periodoFiltro: event.periodoFiltro, busqueda: state.busqueda));
  }

  void _onCambiarBusqueda(
    CambiarBusquedaEvent event,
    Emitter<GastosState> emit,
  ) {
    emit(GastosLoaded(gastos: state.gastos, periodo: state.periodo, categoriaFiltro: state.categoriaFiltro, periodoFiltro: state.periodoFiltro, busqueda: event.query));
  }
}
