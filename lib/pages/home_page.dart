import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyectoai/Gastos/bloc/gastos_bloc.dart';
import 'package:proyectoai/proyeccion_gastos.dart';
import 'package:proyectoai/widgets/lista_opciones.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _ordenSeleccionado = ListaOpciones.opcionesOrden[0];
  String _monedaSeleccionada = 'PEN';
  final List<String> _monedas = ['PEN', 'USD', 'EUR', 'GBP'];
  double _ingresoMensual = 0;
  final Set<int> _gastosSeleccionados = {};
  final Set<int> _gastosEliminadosLocalmente = {};

  @override
  void initState() {
    super.initState();
    _cargarIngresoMensual();
    Future.microtask(() {
      if (!mounted) return;
      context.read<GastosBloc>().add(CargarGastosEvent());
    });
  }

  Future<void> _cargarIngresoMensual() async {
    final prefs = await SharedPreferences.getInstance();
    final ingresoGuardado = prefs.getDouble('ingreso_mensual') ?? 0;
    if (!mounted) return;
    setState(() {
      _ingresoMensual = ingresoGuardado;
    });
  }

  Future<void> _mostrarDialogIngreso() async {
    final ingresoController = TextEditingController(
      text: _ingresoMensual > 0 ? _ingresoMensual.toString() : '',
    );

    final nuevoIngreso = await showDialog<double>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Actualizar ingreso mensual'),
          content: TextField(
            controller: ingresoController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(hintText: 'Ejemplo: 2500'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                final texto = ingresoController.text.trim().replaceAll(
                  ',',
                  '.',
                );
                final valor = double.tryParse(texto);
                if (valor == null || valor < 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Ingresa un monto válido.'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }
                Navigator.pop(context, valor);
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );

    if (nuevoIngreso == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('ingreso_mensual', nuevoIngreso);

    if (!mounted) return;
    setState(() {
      _ingresoMensual = nuevoIngreso;
    });
  }

  Future<void> _eliminarSeleccionados() async {
    if (_gastosSeleccionados.isEmpty) return;

    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmar eliminación'),
          content: Text(
            '¿Eliminar ${_gastosSeleccionados.length} gasto(s) seleccionado(s)?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );

    if (confirmar != true) return;

    final ids = _gastosSeleccionados.toList();
    for (final id in ids) {
      context.read<GastosBloc>().add(EliminarGastosEvent(id));
    }

    setState(() {
      _gastosSeleccionados.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GastosBloc, GastosState>(
      builder: (context, state) {
        final gastos = state.gastos;
        final periodo = state.periodo;
        // Filtrar gastos por mes y año del periodo seleccionado
        final gastosDelPeriodo = gastos
            .where(
              (g) =>
                  g.fecha.year == periodo.year &&
                  g.fecha.month == periodo.month &&
                  g.moneda == _monedaSeleccionada,
            )
            .toList();
        final totalGastos = gastosDelPeriodo.fold(
          0.0,
          (sum, g) => sum + g.monto,
        );
        final gastosOrdenados = ListaOpciones.ordenarGastos(
          gastosDelPeriodo.where((g) => !_gastosEliminadosLocalmente.contains(g.id)).toList(),
          _ordenSeleccionado,
        );

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Control de Gastos',
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
            centerTitle: true,
            backgroundColor: const Color(0xFF00C896),
            elevation: 2,
          ),
          body: Padding(
            padding: const EdgeInsets.only(top: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SelectorMes(
                  periodo: periodo,
                  onAnterior: () =>
                      context.read<GastosBloc>().add(IrMesAnteriorEvent()),
                  onSiguiente: () =>
                      context.read<GastosBloc>().add(IrMesSiguienteEvent()),
                ),

                //mostrar el ingreso mensual
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _statCard(
                      label: 'Ingreso mensual', 
                      valor: 'S/. ${_ingresoMensual.toStringAsFixed(2)}', 
                      icono: Icons.attach_money_rounded, 
                      color: Color(0xFF00C896), 
                      bg: Color(0xFFE6FAF5),
                    ),
                    // Text(
                    //   'Ingreso mensual: S/. ${_ingresoMensual.toStringAsFixed(2)}',
                    //   style: const TextStyle(
                    //     fontSize: 18,
                    //     fontWeight: FontWeight.bold,
                    //   ),
                    // ),
                    IconButton(
                      onPressed: _mostrarDialogIngreso,
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      tooltip: 'Actualizar ingreso mensual',
                    ),
                  ],
                ),

                // Mostrar el total gastado
                Text(
                  'Total gastado: S/. $totalGastos',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                Center(child: ProyeccionGastosButton()),

                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 16,
                  runSpacing: 8,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: DropdownButton<String>(
                        dropdownColor: Colors.white,
                        value: _ordenSeleccionado,
                        items: ListaOpciones.opcionesOrden
                            .map(
                              (opcion) => DropdownMenuItem(
                                value: opcion,
                                child: Text(opcion),
                              ),
                            )
                            .toList(),
                        onChanged: (valor) {
                          setState(() {
                            _ordenSeleccionado = valor!;
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: SizedBox(
                        width: 110,
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: _monedaSeleccionada,
                          items: _monedas.map((String moneda) {
                            return DropdownMenuItem<String>(
                              value: moneda,
                              child: Text(moneda),
                            );
                          }).toList(),
                          onChanged: (valor) {
                            setState(() {
                              _monedaSeleccionada = valor!;
                            });
                          },
                          hint: const Text('Moneda'),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Seleccionados: ${_gastosSeleccionados.length}'),
                      TextButton.icon(
                        onPressed: _gastosSeleccionados.isEmpty
                            ? null
                            : _eliminarSeleccionados,
                        icon: const Icon(Icons.delete_outline),
                        label: const Text('Eliminar seleccionados'),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: gastosOrdenados.length,
                    itemBuilder: (_, index) {
                      final gasto = gastosOrdenados[index];
                      final gastoId = gasto.id;
                      return Dismissible(
                        key: ValueKey(gastoId), // clave única para cada gasto
                        direction: DismissDirection.startToEnd, // deslizar hacia la izquierda
                        background: Container(
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) {
                          if (gastoId != null) {
                            setState(() {
                              _gastosEliminadosLocalmente.add(gastoId);
                            });
                            context.read<GastosBloc>().add(EliminarGastosEvent(gastoId));
                          }
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          padding: const EdgeInsets.only(top: 10, bottom: 10, left: 14, right: 14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              // 🔹 ICONO
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.attach_money,
                                  color: Colors.green,
                                  size: 18,
                                ),
                              ),
                        
                              const SizedBox(width: 12),
                        
                              // 🔹 INFO
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      gasto.descripcion,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _formatearFecha(gasto.fecha),
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                        
                              // 🔹 MONTO + ACCIONES
                              Column( 
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '${gasto.moneda} ${gasto.monto}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                        
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit, size: 18),
                                        onPressed: () async {
                                          final result =
                                              await Navigator.pushNamed(
                                                context,
                                                '/nuevo',
                                                arguments: gasto,
                                              );
                                          if (!context.mounted) return;
                                          if (result != null) {
                                            context.read<GastosBloc>().add(
                                              CargarGastosEvent(),
                                            );
                                          }
                                        },
                                      ),
                                      Checkbox(
                                        value:
                                            gastoId != null &&
                                            _gastosSeleccionados.contains(
                                              gastoId,
                                            ),
                                        onChanged: (marcado) {
                                          if (gastoId == null) return;
                                          setState(() {
                                            if (marcado == true) {
                                              _gastosSeleccionados.add(gastoId);
                                            } else {
                                              _gastosSeleccionados.remove(
                                                gastoId,
                                              );
                                            }
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

String _formatearFecha(DateTime fecha) {
  // Ejemplo: 2026-02-13 22:58
  return '${fecha.year.toString().padLeft(4, '0')}-'
      '${fecha.month.toString().padLeft(2, '0')}-'
      '${fecha.day.toString().padLeft(2, '0')} '
      '${fecha.hour.toString().padLeft(2, '0')}:'
      '${fecha.minute.toString().padLeft(2, '0')}';
}

Widget _statCard({
    required String label,
    required String valor,
    required IconData icono,
    required Color color,
    required Color bg,
    IconData? iconoEditar,
  }) => Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
          boxShadow: [BoxShadow(
              color: color.withOpacity(0.07),
              blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icono, color: color, size: 13)),
              const SizedBox(width: 7),
              Text(label, style: const TextStyle(color: Color(0xFF7A8499), fontSize: 11)),
              ]
            ),
          const SizedBox(height: 7),
          Row(
            children: [
              Text(
                valor, 
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w800, 
                  fontSize: 14
                )
              ),
              if (iconoEditar != null) ...[
                SizedBox(width: 4),
                Icon(iconoEditar, color: Colors.blue, size: 14),
              ],
            ],
          ),
        ]),
      );

// Widget simple para selector de mes y año
class SelectorMes extends StatelessWidget {
  final DateTime periodo;
  final VoidCallback onAnterior;
  final VoidCallback onSiguiente;
  const SelectorMes({
    super.key,
    required this.periodo,
    required this.onAnterior,
    required this.onSiguiente,
  });

  String _nombreMes(int mes) {
    const nombres = [
      '',
      'Enero',
      'Febrero',
      'Marzo',
      'Abril',
      'Mayo',
      'Junio',
      'Julio',
      'Agosto',
      'Septiembre',
      'Octubre',
      'Noviembre',
      'Diciembre',
    ];
    return nombres[mes];
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_left),
          color: Colors.blue,
          onPressed: onAnterior,
        ),
        Text(
          '${_nombreMes(periodo.month)} ${periodo.year}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.arrow_right),
          color: Colors.blue,
          onPressed: onSiguiente,
        ),
      ],
    );
  }
}
