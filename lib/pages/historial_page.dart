import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:proyectoai/Gastos/bloc/gastos_bloc.dart';
import 'package:proyectoai/models/gasto_model.dart';

class HistorialPage extends StatefulWidget {
  const HistorialPage({super.key});

  @override
  State<HistorialPage> createState() => _HistorialPageState();
}

class _HistorialPageState extends State<HistorialPage> {
  bool _buscando = false;
  
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  String _formatKey(DateTime f) =>
      '${f.year}-${f.month.toString().padLeft(2, '0')}-${f.day.toString().padLeft(2, '0')}';

  String _labelGrupo(DateTime fecha) {
    final hoy = DateTime.now();
    final ayer = hoy.subtract(const Duration(days: 1));
    if (fecha.year == hoy.year &&
        fecha.month == hoy.month &&
        fecha.day == hoy.day) {
      return 'TODAY';
    }
    if (fecha.year == ayer.year &&
        fecha.month == ayer.month &&
        fecha.day == ayer.day) {
      return 'YESTERDAY';
    }
    const meses = [
      'JAN',
      'FEB',
      'MAR',
      'APR',
      'MAY',
      'JUN',
      'JUL',
      'AUG',
      'SEP',
      'OCT',
      'NOV',
      'DEC',
    ];
    return '${meses[fecha.month - 1]} ${fecha.day}';
  }

  String _formatTime(DateTime f) =>
      '${f.hour.toString().padLeft(2, '0')}:${f.minute.toString().padLeft(2, '0')}';

  String _fechaHeader(DateTime now) {
    const dias = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const meses = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${dias[now.weekday - 1]}, ${now.day} ${meses[now.month - 1]} ${now.year}';
  }

  ({IconData icon, Color bg, Color iconColor}) _catData(String categoria) {
    switch (categoria.toLowerCase()) {
      case 'comidas':
        return (
          icon: FontAwesomeIcons.utensils,
          bg: const Color(0x33FF8C42),
          iconColor: const Color(0xFFFF8C42),
        );
      case 'pasajes':
        return (
          icon: FontAwesomeIcons.bus,
          bg: const Color(0x334C9EFF),
          iconColor: const Color(0xFF4C9EFF),
        );
      case 'alquiler':
        return (
          icon: FontAwesomeIcons.house,
          bg: const Color(0x339C6FFF),
          iconColor: const Color(0xFF9C6FFF),
        );
      case 'salidas':
        return (
          icon: FontAwesomeIcons.wineGlass,
          bg: const Color(0x33FF6B6B),
          iconColor: const Color(0xFFFF6B6B),
        );
      case 'servicios':
        return (
          icon: FontAwesomeIcons.plug,
          bg: const Color(0x3300BFA5),
          iconColor: const Color(0xFF00BFA5),
        );
      case 'medicina':
        return (
          icon: FontAwesomeIcons.pills,
          bg: const Color(0x3300C896),
          iconColor: const Color(0xFF00C896),
        );
      case 'universidad':
        return (
          icon: FontAwesomeIcons.graduationCap,
          bg: const Color(0x334C9EFF),
          iconColor: const Color(0xFF4C9EFF),
        );
      case 'gym':
        return (
          icon: FontAwesomeIcons.dumbbell,
          bg: const Color(0x33FF4FA3),
          iconColor: const Color(0xFFFF4FA3),
        );
      case 'compras':
        return (
          icon: FontAwesomeIcons.cartShopping,
          bg: const Color(0x33FF4FA3),
          iconColor: const Color(0xFFFF4FA3),
        );
      default:
        return (
          icon: FontAwesomeIcons.ellipsis,
          bg: const Color(0x22FFFFFF),
          iconColor: Colors.white60,
        );
    }
  }

  Widget _filtroChip({
    required String texto,
    required IconData icono,
    bool isActivo = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isActivo ? const Color(0xFF00C896) : const Color(0xFFF1F4F6),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActivo ? const Color(0xFF00C896) : const Color(0xFFE4E8EE),
          ),
        ),
        child: Row(
          children: [
            Text(
              texto,
              style: TextStyle(
                color: isActivo ? Colors.white : const Color(0xFF4E5969),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 6),
            Icon(
              icono,
              size: 16,
              color: isActivo ? Colors.white : const Color(0xFF00C896),
            ),
          ],
        ),
      ),
    );
  }

  void _mostrarSelectorCategoria(BuildContext context) {
    const categorias = [
      'Todas',
      'Comidas',
      'Pasajes',
      'Alquiler',
      'Salidas',
      'Servicios',
      'Medicina',
      'Universidad',
      'Gym',
      'Compras',
    ];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        return ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Text(
                'Filtrar por categoría',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            ...categorias.map(
              (cat) => ListTile(
                title: Text(cat),
                onTap: () {
                  context.read<GastosBloc>().add(CambiarCategoriaFiltroEvent(cat));
                  Navigator.pop(sheetCtx);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  void _mostrarSelectorPeriodo(BuildContext context) {
    const periodos = ['Todos', 'Esta semana', 'Este mes'];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) {
        return ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Text(
                'Filtrar por periodo',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            ...periodos.map(
              (p) => ListTile(
                title: Text(p),
                onTap: () {
                  context.read<GastosBloc>().add(CambiarPeriodoFiltroEvent(p));
                  Navigator.pop(sheetCtx);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _fechaHeader(now),
                                style: const TextStyle(
                                  color: Color(0xFF7A8499),
                                  fontSize: 11.5,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const SizedBox(height: 5),
                              const Text(
                                'Historial',
                                style: TextStyle(
                                  color: Color(0xFF1A2340),
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 14),
                              // ── Buscador ─────────────────────────────
                              Container(
                                height: 48,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF1F4F6),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: TextField(
                                  controller: _searchCtrl,
                                  onChanged: (v) {
                                    context.read<GastosBloc>().add(
                                      CambiarBusquedaEvent(v),
                                    );
                                  },
                                  decoration: InputDecoration(
                                    hintText: 'Buscar transacciones...',
                                    hintStyle: const TextStyle(
                                      color: Color(0xFFB0B7C3),
                                      fontSize: 14,
                                    ),
                                    border: InputBorder.none,
                                    prefixIcon: const Icon(
                                      Icons.search,
                                      color: Color(0xFF00C896),
                                      size: 20,
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                                  ),
                                  style: const TextStyle(
                                    color: Color(0xFF1A2340),
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),

                              // ── Filtros ──────────────────────────────
                              BlocBuilder<GastosBloc, GastosState>(
                                builder: (context, state) {
                                  return SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        _filtroChip(
                                          texto: state.categoriaFiltro == 'Todas'
                                              ? 'Todas las categorías'
                                              : state.categoriaFiltro,
                                          icono: Icons.keyboard_arrow_down,
                                          isActivo: state.categoriaFiltro != 'Todas',
                                          onTap: () => _mostrarSelectorCategoria(context),
                                        ),
                                        const SizedBox(width: 10),
                                        _filtroChip(
                                          texto: state.periodoFiltro == 'Todos'
                                              ? 'Cualquier periodo'
                                              : state.periodoFiltro,
                                          icono: Icons.calendar_today_outlined,
                                          isActivo: state.periodoFiltro != 'Todos',
                                          onTap: () => _mostrarSelectorPeriodo(context),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                  ),
                  const SizedBox(width: 12),

                ],
              ),
            ),
            const SizedBox(height: 12),

            // ── Lista ────────────────────────────────────────
            Expanded(
              child: BlocBuilder<GastosBloc, GastosState>(
                builder: (context, state) {
                  if (state is GastosLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF00C896),
                      ),
                    );
                  }
                  if (state is GastosError) {
                    return Center(
                      child: Text(
                        state.mensaje,
                        style: const TextStyle(color: Color(0xFF7A8499)),
                      ),
                    );
                  }
                  if (state is GastosLoaded) {
                    final todos = List<Gasto>.from(state.gastos)
                      ..sort((a, b) => b.fecha.compareTo(a.fecha));

                    List<Gasto> gastos = todos;

                    if (state.busqueda.isNotEmpty) {
                      gastos = gastos.where((g) {
                        return g.descripcion.toLowerCase().contains(
                          state.busqueda.toLowerCase(),
                        );
                      }).toList();
                    }

                    if (state.categoriaFiltro != 'Todas') {
                      gastos = gastos
                          .where((g) =>
                              g.categoria.toLowerCase() ==
                              state.categoriaFiltro.toLowerCase())
                          .toList();
                    }

                    if (state.periodoFiltro != 'Todos') {
                      final now = DateTime.now();
                      gastos = gastos.where((g) {
                        switch (state.periodoFiltro) {
                          case 'Esta semana':
                            final startOfWeek = DateTime(
                              now.year, now.month,
                              now.day - (now.weekday - 1),
                            );
                            return !g.fecha.isBefore(startOfWeek);
                          case 'Este mes':
                            return g.fecha.year == now.year &&
                                g.fecha.month == now.month;
                          default:
                            return true;
                        }
                      }).toList();
                    }

                    final Map<String, List<Gasto>> grupos = {};
                    for (final g in gastos) {
                      grupos.putIfAbsent(_formatKey(g.fecha), () => []).add(g);
                    }

                    if (grupos.isEmpty) {
                      return Center(
                        child: Text(
                          state.busqueda.isEmpty
                              ? 'Sin gastos registrados'
                              : 'Sin resultados para "${state.busqueda}"',
                          style: const TextStyle(color: Color(0xFF7A8499)),
                        ),
                      );
                    }

                    return ListView(
                      padding: const EdgeInsets.fromLTRB(22, 4, 22, 20),
                      children: grupos.entries.map((entry) {
                        final label = _labelGrupo(entry.value.first.fecha);
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 18,
                                bottom: 10,
                              ),
                              child: Text(
                                label,
                                style: const TextStyle(
                                  color: Color(0xFF00C896),
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.4,
                                ),
                              ),
                            ),
                            ...entry.value.map((gasto) {
                              final cat = _catData(gasto.categoria);
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    // Icono
                                    Container(
                                      width: 46,
                                      height: 46,
                                      decoration: BoxDecoration(
                                        color: cat.bg,
                                        borderRadius: BorderRadius.circular(13),
                                      ),
                                      child: Center(
                                        child: FaIcon(
                                          cat.icon,
                                          color: cat.iconColor,
                                          size: 17,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 13),
                                    // Descripción + categoría
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            gasto.descripcion,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Color(0xFF1A2340),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            gasto.categoria,
                                            style: const TextStyle(
                                              color: Color(0xFF7A8499),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    // Monto + hora
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '-${gasto.moneda} ${gasto.monto.toStringAsFixed(2)}',
                                          style: const TextStyle(
                                            color: Colors.black87,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          _formatTime(gasto.fecha),
                                          style: const TextStyle(
                                            color: Color(0xFF7A8499),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        );
                      }).toList(),
                    );
                  }
                  return const Center(
                    child: Text(
                      'Sin gastos cargados',
                      style: TextStyle(color: Color(0xFF7A8499)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
