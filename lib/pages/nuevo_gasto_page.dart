import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyectoai/Gastos/bloc/gastos_bloc.dart';
import 'package:proyectoai/models/gasto_model.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NuevoGastoPage extends StatefulWidget {
  const NuevoGastoPage({super.key});

  @override
  _NuevoGastoPageState createState() => _NuevoGastoPageState();
}

class _NuevoGastoPageState extends State<NuevoGastoPage> {
  final descriptionCtrl = TextEditingController();
  final montoCtrl = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String? _selectedCategoria;
  String _selectedMoneda = 'PEN';
  int? _gastoEditandoId;
  bool _datosInicializados = false;
  final List<String> _monedas = ['PEN', 'USD', 'EUR', 'GBP'];

  final List<_CategoriaItem> _categorias = [
    _CategoriaItem('Comidas', FontAwesomeIcons.utensils, Colors.orange),
    _CategoriaItem('Pasajes', FontAwesomeIcons.bus, Colors.blue),
    _CategoriaItem('Alquiler', FontAwesomeIcons.house, Colors.purple),
    _CategoriaItem('Salidas', FontAwesomeIcons.glassCheers, Colors.red),
    _CategoriaItem('Servicios', FontAwesomeIcons.plug, Colors.teal),
    _CategoriaItem('Medicina', FontAwesomeIcons.pills, Colors.green),
    _CategoriaItem(
      'Universidad',
      FontAwesomeIcons.graduationCap,
      Colors.indigo,
    ),
    _CategoriaItem('Gym', FontAwesomeIcons.dumbbell, Colors.pink),
    _CategoriaItem('Compras', FontAwesomeIcons.shoppingCart, Colors.pink),
    _CategoriaItem('Otros', FontAwesomeIcons.ellipsisH, Colors.grey),
  ];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_datosInicializados) return;

    final argumento = ModalRoute.of(context)?.settings.arguments;
    if (argumento is Gasto) {
      _gastoEditandoId = argumento.id;
      descriptionCtrl.text = argumento.descripcion;
      montoCtrl.text = argumento.monto.toString();
      _selectedDate = argumento.fecha;
      _selectedCategoria = argumento.categoria;
      _selectedMoneda = argumento.moneda;
    }
    _datosInicializados = true;
  }

  @override
  Widget build(BuildContext context) {
    final esEdicion = _gastoEditandoId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(esEdicion ? 'Editar Gasto' : 'Nuevo Gasto'),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Color(0xFF3DED97),
        centerTitle: true,
        elevation: 2,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // FECHA ARRIBA
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Fecha: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                TextButton(
                  onPressed: () => _selectDate(context),
                  child: const Text('Seleccionar Fecha'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descriptionCtrl,
              decoration: const InputDecoration(labelText: 'Descripción'),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: montoCtrl,
                    decoration: const InputDecoration(labelText: 'Monto'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedMoneda,
                  items: _monedas.map((String moneda) {
                    return DropdownMenuItem<String>(
                      value: moneda,
                      child: Text(moneda),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedMoneda = newValue!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Texto de Categorías
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 4, top: 0),
                child: Text(
                  'Categorías',
                  style: TextStyle(color: Colors.black87, fontSize: 16),
                ),
              ),
            ),
            // Barra de selección de categoría
            Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.7),
                borderRadius: BorderRadius.circular(16),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: _categorias.map((cat) {
                    final isSelected = _selectedCategoria == cat.nombre;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategoria = cat.nombre;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? cat.color.withOpacity(0.8)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FaIcon(
                              cat.icono,
                              color: isSelected ? Colors.white : cat.color,
                              size: 28,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              cat.nombre,
                              style: TextStyle(
                                color: isSelected ? Colors.white : cat.color,
                                fontSize: 12,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                print("BOTON PRESIONADO");
                final descripcion = descriptionCtrl.text;
                final monto = double.tryParse(montoCtrl.text) ?? 0.0;
                // Validar que el usuario haya seleccionado una categoría
                if (_selectedCategoria == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Por favor selecciona una categoría.'),
                      backgroundColor: Colors.red,
                      behavior: SnackBarBehavior.floating,
                      margin: EdgeInsets.all(16),
                    ),
                  );
                  return;
                }
                // Crear el gasto con la categoría seleccionada
                final gasto = Gasto(
                  _gastoEditandoId,
                  descripcion: descripcion,
                  monto: monto,
                  fecha: _selectedDate,
                  categoria: _selectedCategoria!,
                  moneda: _selectedMoneda,
                );
                if (esEdicion) {
                  context.read<GastosBloc>().add(ActualizarGastosEvent(gasto));
                } else {
                  context.read<GastosBloc>().add(AgregarGastosEvent(gasto));
                }
                Navigator.pop(context, true);
              },
              child: Text(esEdicion ? 'Guardar cambios' : 'Agregar Gasto'),
            ),
            // ...existing code...
          ],
        ),
      ),
    );
  }
}

// Clase auxiliar para categoría
class _CategoriaItem {
  final String nombre;
  final IconData icono;
  final Color color;
  _CategoriaItem(this.nombre, this.icono, this.color);
}
