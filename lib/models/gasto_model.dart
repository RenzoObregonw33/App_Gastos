import 'package:flutter/material.dart';

// Modelo para datos del gráfico de pastel
class MyData {
  final double value;
  final Color color;
  final String title;

  MyData({required this.value, required this.color, required this.title});
}

class Gasto {
  final int? id;
  final String descripcion;
  final double monto;
  final DateTime fecha;
  final String categoria;
  final String moneda;

  Gasto(
    this.id, {
    required this.descripcion,
    required this.monto,
    required this.fecha,
    required this.categoria,
    required this.moneda,
  });

  //Convgertir a Map (para guardar en la base de datos)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'descripcion': descripcion,
      'monto': monto,
      'fecha': fecha.toIso8601String(),
      'categoria': categoria,
      'moneda': moneda,
    };
  }

  //Crear un Gasto desde un Map (para leer de la base de datos)
  factory Gasto.fromMap(Map<String, dynamic> map) {
    return Gasto(
      map['id'],
      descripcion: map['descripcion'],
      monto: map['monto'],
      fecha: DateTime.parse(map['fecha']),
      categoria: map['categoria'],
      moneda: map['moneda'] ?? 'S/.',
    );
  }
}
