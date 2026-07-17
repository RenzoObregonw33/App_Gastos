import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyectoai/Gastos/bloc/gastos_bloc.dart';
import 'package:proyectoai/models/gasto_model.dart';

class Grafico extends StatelessWidget {
  const Grafico({super.key});

  // Agrupa los gastos por categoría y suma los montos
  Map<String, double> _obtenerGastosPorCategoria(List<Gasto> gastos) {
    final Map<String, double> resumen = {};
    for (var gasto in gastos) {
      resumen.update(
        gasto.categoria,
        (value) => value + gasto.monto,
        ifAbsent: () => gasto.monto,
      );
    }
    return resumen;
  }

  //Asignar un color a cada categoria
  Color _colorPorCategoria(String categoria) {
    switch (categoria) {
      case 'Comidas':
        return Colors.orange;
      case 'Pasajes':
        return Colors.blue;
      case 'Alquiler':
        return Colors.purple;
      case 'Salidas':
        return Colors.red;
      case 'Servicios':
        return Colors.teal;
      case 'Medidamentos':
        return Colors.green;
      case 'Universidad':
        return Colors.indigo;
      case 'Gym':
        return Colors.pink;
      case 'Compras':
        return Colors.yellow;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<GastosBloc>().state;
    final gastos = state.gastos;
    final gastosPorCategoria = _obtenerGastosPorCategoria(gastos);
    final total = state.totalGastos;

    // Prepara los datos para el gráfico
    final myList = gastosPorCategoria.entries
        .map(
          (entry) => MyData(
            value: entry.value,
            color: _colorPorCategoria(entry.key),
            title: entry.key,
          ),
        )
        .toList();
    if (gastos.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            'Grafico',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
          backgroundColor: Colors.green,
          centerTitle: true,
          elevation: 2,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: Center(
          child: Text(
            'No hay gastos registrados',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Grafico',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
        elevation: 2,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(
              height: 350,
              child: PieChart(
                PieChartData(
                  sections: myList.map((data) {
                    final porcentaje = (data.value / total) * 100;
                    return PieChartSectionData(
                      value: data.value,
                      color: data.color,
                      radius: 70,
                      showTitle: false,
                      badgeWidget: Container(
                        padding: EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: data.color, width: 2),
                        ),
                        child: Text(
                          '${porcentaje.toStringAsFixed(1)}%',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      badgePositionPercentageOffset: 1.3,
                    );
                  }).toList(),
                  centerSpaceRadius: 60,
                  centerSpaceColor: Colors.black12,
                  sectionsSpace: 4,
                  startDegreeOffset: 90,
                  pieTouchData: PieTouchData(
                    touchCallback: (FlTouchEvent e, PieTouchResponse? r) {
                      print('Event: $e, response: ${r?.touchedSection ?? ''}');
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),
            // Leyenda en forma de lista
            Expanded(
              flex: 1,
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                children: myList.map((data) {
                  final porcentaje = (data.value / total) * 100;
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: data.color,
                      radius: 12,
                    ),
                    title: Text(data.title),
                    trailing: Text(
                      'S/. ${data.value.toStringAsFixed(2)} (${porcentaje.toStringAsFixed(1)}%)',
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


