import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ════════════════════════════════════════════════
//  PALETA — combina con tu HomePage (0xFF00C896)
// ════════════════════════════════════════════════
class _C {
  static const primary    = Color(0xFF00C896);
  static const primary2   = Color(0xFF00A87A);
  static const primaryBg  = Color(0xFFE6FAF5);

  static const fondo      = Color(0xFFF5F7FA);
  static const card       = Colors.white;

  static const azul       = Color(0xFF4C9EFF);
  static const azulBg     = Color(0xFFEAF3FF);
  static const coral      = Color(0xFFFF6B6B);
  static const coralBg    = Color(0xFFFFEEEE);
  static const amarillo   = Color(0xFFFFB800);
  static const amarilloBg = Color(0xFFFFF8E1);
  static const lila       = Color(0xFF9C6FFF);
  static const lilaBg     = Color(0xFFF3EEFF);
  static const naranja    = Color(0xFFFF8C42);
  static const naranjaBg  = Color(0xFFFFF0E6);
  static const rosa       = Color(0xFFFF4FA3);
  static const rosaBg     = Color(0xFFFFECF5);
  static const menta      = Color(0xFF00BFA5);
  static const mentaBg    = Color(0xFFE0F7F4);
  static const oro        = Color(0xFFFFAB00);
  static const oroBg      = Color(0xFFFFF8E1);

  static const texto      = Color(0xFF1A2340);
  static const textoSub   = Color(0xFF7A8499);
  static const borde      = Color(0xFFEBEEF5);
}

// ════════════════════════════════════════════════
//  MODELO
// ════════════════════════════════════════════════
class GastoItem {
  final String id;
  String nombre;
  double monto;
  String categoria;
  GastoItem({required this.id, required this.nombre,
             required this.monto, required this.categoria});
}

// ════════════════════════════════════════════════
//  CATEGORÍAS
// ════════════════════════════════════════════════
class _Cat {
  final String nombre;
  final IconData icono;
  final Color color;
  final Color bg;
  const _Cat({required this.nombre, required this.icono,
               required this.color, required this.bg});
}

const List<_Cat> kCats = [
  _Cat(nombre:'Pasajes',          icono:Icons.flight_takeoff_rounded,   color:_C.azul,      bg:_C.azulBg),
  _Cat(nombre:'Alojamiento',      icono:Icons.bed_rounded,              color:_C.lila,      bg:_C.lilaBg),
  _Cat(nombre:'Comida',           icono:Icons.restaurant_rounded,       color:_C.coral,     bg:_C.coralBg),
  _Cat(nombre:'Ropa',             icono:Icons.checkroom_rounded,        color:_C.amarillo,  bg:_C.amarilloBg),
  _Cat(nombre:'Equipaje',         icono:Icons.backpack_rounded,         color:_C.naranja,   bg:_C.naranjaBg),
  _Cat(nombre:'Entretenimiento',  icono:Icons.celebration_rounded,      color:_C.rosa,      bg:_C.rosaBg),
  _Cat(nombre:'Salud',            icono:Icons.medical_services_rounded, color:_C.menta,     bg:_C.mentaBg),
  _Cat(nombre:'Otros',            icono:Icons.auto_awesome_rounded,     color:_C.oro,       bg:_C.oroBg),
];

_Cat _getCat(String nombre) =>
    kCats.firstWhere((c) => c.nombre == nombre, orElse: () => kCats.last);

// ════════════════════════════════════════════════
//  BOTÓN PARA TU HOMEPAGE
//  Úsalo en tu HomePage así:
//    const ProyeccionGastosButton()
// ════════════════════════════════════════════════
class ProyeccionGastosButton extends StatelessWidget {
  const ProyeccionGastosButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, a, __) => const ProyeccionGastosScreen(),
          transitionsBuilder: (_, a, __, child) => FadeTransition(
            opacity: a,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.06), end: Offset.zero,
              ).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
              child: child,
            ),
          ),
          transitionDuration: const Duration(milliseconds: 350),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _C.primary.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: _C.primary.withOpacity(0.15),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [_C.primary, Color(0xFF69FFD8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(11),
                boxShadow: [
                  BoxShadow(
                    color: _C.primary.withOpacity(0.3),
                    blurRadius: 8, offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(Icons.trending_up_rounded,
                  color: Colors.white, size: 19),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text('Proyección de Gastos',
                    style: TextStyle(
                        color: _C.texto,
                        fontWeight: FontWeight.w800,
                        fontSize: 14)),
                Text('Planifica tu presupuesto',
                    style: TextStyle(
                        color: _C.textoSub,
                        fontSize: 11,
                        fontWeight: FontWeight.w500)),
              ],
            ),
            const SizedBox(width: 12),
            const Icon(Icons.arrow_forward_ios_rounded,
                color: _C.primary, size: 13),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════
//  PANTALLA PRINCIPAL
// ════════════════════════════════════════════════
class ProyeccionGastosScreen extends StatefulWidget {
  const ProyeccionGastosScreen({super.key});

  @override
  State<ProyeccionGastosScreen> createState() => _PGState();
}

class _PGState extends State<ProyeccionGastosScreen>
    with TickerProviderStateMixin {

  final _ingresoCtrl     = TextEditingController();
  final _eventoCtrl      = TextEditingController();
  final _gastoNombreCtrl = TextEditingController();
  final _gastoMontoCtrl  = TextEditingController();
  String _catSel         = kCats[0].nombre;

  double _ingreso    = 0;
  String _evento     = '';
  bool   _confirmado = false;
  final List<GastoItem> _gastos = [];

  late AnimationController _fadeAnim;
  late AnimationController _slideAnim;

  @override
  void initState() {
    super.initState();
    _fadeAnim  = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 500))..forward();
    _slideAnim = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 500));
  }

  @override
  void dispose() {
    _fadeAnim.dispose(); _slideAnim.dispose();
    _ingresoCtrl.dispose(); _eventoCtrl.dispose();
    _gastoNombreCtrl.dispose(); _gastoMontoCtrl.dispose();
    super.dispose();
  }

  double get _total => _gastos.fold(0, (s, g) => s + g.monto);
  double get _saldo => _ingreso - _total;
  double get _pct   => _ingreso > 0 ? (_total / _ingreso).clamp(0.0, 1.0) : 0;

  Color  get _saldoColor => _pct < 0.60 ? _C.primary : _pct < 0.85 ? _C.amarillo : _C.coral;
  String get _emoji      => _pct < 0.60 ? '🟢' : _pct < 0.85 ? '🟡' : '🔴';

  void _confirmar() {
    final v = double.tryParse(_ingresoCtrl.text.replaceAll(',', '.'));
    final n = _eventoCtrl.text.trim();
    if (v == null || v <= 0 || n.isEmpty) {
      _snack('Ingresa un nombre de evento y un monto válido'); return;
    }
    setState(() { _ingreso = v; _evento = n; _confirmado = true; });
    _slideAnim.forward();
    HapticFeedback.mediumImpact();
  }

  void _agregarGasto() {
    final n = _gastoNombreCtrl.text.trim();
    final m = double.tryParse(_gastoMontoCtrl.text.replaceAll(',', '.'));
    if (n.isEmpty || m == null || m <= 0) {
      _snack('Ingresa nombre y monto válido'); return;
    }
    setState(() {
      _gastos.add(GastoItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        nombre: n, monto: m, categoria: _catSel,
      ));
      _gastoNombreCtrl.clear(); _gastoMontoCtrl.clear();
    });
    HapticFeedback.lightImpact();
    Navigator.pop(context);
  }

  void _eliminar(String id) {
    setState(() => _gastos.removeWhere((g) => g.id == id));
    HapticFeedback.selectionClick();
  }

  void _resetear() {
    setState(() {
      _confirmado = false; _ingreso = 0; _evento = '';
      _gastos.clear(); _ingresoCtrl.clear(); _eventoCtrl.clear();
    });
    _slideAnim.reset();
  }

  void _snack(String msg) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(msg, style: const TextStyle(color: Colors.white)),
      backgroundColor: _C.texto,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );

  void _abrirModal() {
    _catSel = kCats[0].nombre;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _Modal(
        nombreCtrl: _gastoNombreCtrl,
        montoCtrl: _gastoMontoCtrl,
        catSel: _catSel,
        onCat: (c) => setState(() => _catSel = c),
        onAdd: _agregarGasto,
      ),
    );
  }

  // ══════════════════════════════════════════
  //  BUILD
  // ══════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.fondo,
      body: Column(
        children: [
          _buildAppBar(),
          Expanded(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                child: Column(
                  children: [
                    if (!_confirmado) _buildSetupCard(),
                    if (_confirmado) ...[
                      _buildResumenCard(),
                      const SizedBox(height: 14),
                      _buildProgreso(),
                      const SizedBox(height: 14),
                      if (_gastos.isNotEmpty) _buildDesglose(),
                      const SizedBox(height: 14),
                      _buildLista(),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: _confirmado ? _buildFAB() : null,
    );
  }

  // ── AppBar — mismo estilo que tu app ──────
  Widget _buildAppBar() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_C.primary, _C.primary2],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x2200C896),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: Colors.white, size: 18),
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(width: 2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text('Proyección de Gastos',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        )),
                    if (_confirmado)
                      Text('📍 $_evento',
                          style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
              if (_confirmado)
                TextButton.icon(
                  onPressed: _resetear,
                  icon: const Icon(Icons.refresh_rounded,
                      color: Colors.white70, size: 16),
                  label: const Text('Nuevo',
                      style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                )
              else
                const SizedBox(width: 48),
            ],
          ),
        ),
      ),
    );
  }

  // ── Setup Card ────────────────────────────
  Widget _buildSetupCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: _C.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _C.borde),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05),
              blurRadius: 20, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Encabezado
          Row(children: [
            _iconBox(Icons.rocket_launch_rounded, _C.primary, _C.primaryBg),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Nuevo presupuesto',
                      style: TextStyle(color: _C.texto,
                          fontWeight: FontWeight.w800, fontSize: 17)),
                  Text('Define tu evento y monto disponible',
                      style: TextStyle(color: _C.textoSub, fontSize: 12)),
                ],
              ),
            ),
          ]),

          // Chips de categorías (decorativos)
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: kCats.map((c) => Container(
                margin: const EdgeInsets.only(right: 6),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: c.bg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(children: [
                  Icon(c.icono, color: c.color, size: 12),
                  const SizedBox(width: 4),
                  Text(c.nombre, style: TextStyle(color: c.color,
                      fontSize: 11, fontWeight: FontWeight.w600)),
                ]),
              )).toList(),
            ),
          ),

          const SizedBox(height: 20),
          _fieldLabel('🎯  Nombre del evento o viaje'),
          const SizedBox(height: 8),
          _inputWidget(controller: _eventoCtrl,
              hint: 'Ej: Viaje a Brasil, Cumpleaños...',
              icono: Icons.celebration_rounded, colorIcono: _C.rosa),

          const SizedBox(height: 14),
          _fieldLabel('💰  Presupuesto disponible (S/.)'),
          const SizedBox(height: 8),
          _inputWidget(controller: _ingresoCtrl,
              hint: '3000.00',
              icono: Icons.account_balance_wallet_rounded,
              colorIcono: _C.primary, numerico: true),

          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _confirmar,
              style: ElevatedButton.styleFrom(
                backgroundColor: _C.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: const Text('¡Comenzar a proyectar! 🚀',
                  style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      letterSpacing: 0.2)),
            ),
          ),
        ],
      ),
    );
  }

  // ── Resumen Card ──────────────────────────
  Widget _buildResumenCard() {
    return SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
          .animate(CurvedAnimation(parent: _slideAnim, curve: Curves.easeOutCubic)),
      child: FadeTransition(
        opacity: _slideAnim,
        child: Column(children: [
          Row(children: [
            Expanded(child: _statCard(
              label: 'Presupuesto',
              valor: 'S/. ${_ingreso.toStringAsFixed(2)}',
              icono: Icons.account_balance_wallet_rounded,
              color: _C.azul, bg: _C.azulBg,
            )),
            const SizedBox(width: 10),
            Expanded(child: _statCard(
              label: 'Total gastado',
              valor: 'S/. ${_total.toStringAsFixed(2)}',
              icono: Icons.shopping_cart_rounded,
              color: _C.coral, bg: _C.coralBg,
            )),
          ]),
          const SizedBox(height: 10),
          // Saldo
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: _saldoColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _saldoColor.withOpacity(0.25)),
            ),
            child: Row(children: [
              Text(_emoji, style: const TextStyle(fontSize: 32)),
              const SizedBox(width: 14),
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Saldo restante',
                      style: TextStyle(color: _C.textoSub, fontSize: 12)),
                  Text('S/. ${_saldo.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: _saldoColor,
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      )),
                ],
              )),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: _saldoColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${(_pct * 100).toStringAsFixed(0)}%\nusado',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: _saldoColor,
                      fontWeight: FontWeight.w800, fontSize: 13),
                ),
              ),
            ]),
          ),
        ]),
      ),
    );
  }

  // ── Barra de progreso ─────────────────────
  Widget _buildProgreso() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _C.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _C.borde),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(children: [
              _iconBox(Icons.bar_chart_rounded, _C.primary, _C.primaryBg),
              const SizedBox(width: 10),
              const Text('Nivel de gasto',
                  style: TextStyle(color: _C.texto,
                      fontWeight: FontWeight.w700, fontSize: 14)),
            ]),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _saldoColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text('${(_pct * 100).toStringAsFixed(1)}% usado',
                  style: TextStyle(color: _saldoColor,
                      fontWeight: FontWeight.w700, fontSize: 12)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: Stack(children: [
            Container(height: 13, color: _C.borde),
            AnimatedFractionallySizedBox(
              widthFactor: _pct,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              child: Container(
                height: 13,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _pct < 0.6
                        ? [_C.primary, const Color(0xFF69FFD8)]
                        : _pct < 0.85
                            ? [_C.amarillo, _C.oro]
                            : [_C.coral, _C.rosa],
                  ),
                ),
              ),
            ),
          ]),
        ),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('S/. 0',
              style: TextStyle(color: _C.textoSub, fontSize: 10)),
          Text('S/. ${(_ingreso / 2).toStringAsFixed(0)}',
              style: TextStyle(color: _C.textoSub, fontSize: 10)),
          Text('S/. ${_ingreso.toStringAsFixed(0)}',
              style: TextStyle(color: _C.textoSub, fontSize: 10)),
        ]),
      ]),
    );
  }

  // ── Desglose por categorías ───────────────
  Widget _buildDesglose() {
    final Map<String, double> porCat = {};
    for (final g in _gastos) {
      porCat[g.categoria] = (porCat[g.categoria] ?? 0) + g.monto;
    }
    final sorted = porCat.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _C.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _C.borde),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          _iconBox(Icons.donut_small_rounded, _C.lila, _C.lilaBg),
          const SizedBox(width: 10),
          const Text('Desglose por categoría',
              style: TextStyle(color: _C.texto,
                  fontWeight: FontWeight.w700, fontSize: 14)),
        ]),
        const SizedBox(height: 16),
        ...sorted.map((e) {
          final cat = _getCat(e.key);
          final pct = _total > 0 ? e.value / _total : 0.0;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(children: [
              Row(children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(color: cat.bg,
                      borderRadius: BorderRadius.circular(9)),
                  child: Icon(cat.icono, color: cat.color, size: 14),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(e.key,
                      style: const TextStyle(color: _C.texto,
                          fontSize: 13, fontWeight: FontWeight.w600)),
                ),
                Text('S/. ${e.value.toStringAsFixed(2)}',
                    style: TextStyle(color: cat.color,
                        fontWeight: FontWeight.w700, fontSize: 13)),
                const SizedBox(width: 8),
                SizedBox(
                  width: 36,
                  child: Text('${(pct * 100).toStringAsFixed(0)}%',
                      textAlign: TextAlign.right,
                      style: const TextStyle(color: _C.textoSub, fontSize: 12)),
                ),
              ]),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Stack(children: [
                  Container(height: 5, color: _C.borde),
                  AnimatedFractionallySizedBox(
                    widthFactor: pct,
                    duration: const Duration(milliseconds: 500),
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        color: cat.color,
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                  ),
                ]),
              ),
            ]),
          );
        }),
      ]),
    );
  }

  // ── Lista de gastos ───────────────────────
  Widget _buildLista() {
    if (_gastos.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: _C.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _C.borde),
        ),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
                color: _C.primaryBg, shape: BoxShape.circle),
            child: const Icon(Icons.receipt_long_rounded,
                color: _C.primary, size: 32),
          ),
          const SizedBox(height: 14),
          const Text('Sin gastos aún',
              style: TextStyle(color: _C.texto,
                  fontWeight: FontWeight.w700, fontSize: 16)),
          const SizedBox(height: 4),
          const Text('Toca el botón para agregar tu primer gasto',
              textAlign: TextAlign.center,
              style: TextStyle(color: _C.textoSub, fontSize: 13)),
        ]),
      );
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        _iconBox(Icons.receipt_long_rounded, _C.oro, _C.oroBg),
        const SizedBox(width: 10),
        Text('${_gastos.length} gasto${_gastos.length != 1 ? 's' : ''}',
            style: const TextStyle(color: _C.texto,
                fontWeight: FontWeight.w700, fontSize: 14)),
        const Spacer(),
        const Text('← desliza para eliminar',
            style: TextStyle(color: _C.textoSub, fontSize: 11)),
      ]),
      const SizedBox(height: 12),
      ..._gastos.reversed.map(_buildTile),
    ]);
  }

  Widget _buildTile(GastoItem g) {
    final cat = _getCat(g.categoria);
    return Dismissible(
      key: Key(g.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => _eliminar(g.id),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: _C.coralBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _C.coral.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Icon(Icons.delete_rounded, color: _C.coral, size: 20),
            const SizedBox(width: 6),
            const Text('Eliminar',
                style: TextStyle(color: _C.coral, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: _C.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cat.color.withOpacity(0.25)),
          boxShadow: [BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: cat.bg, borderRadius: BorderRadius.circular(12)),
            child: Icon(cat.icono, color: cat.color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(g.nombre,
                  style: const TextStyle(
                      color: _C.texto,
                      fontWeight: FontWeight.w600,
                      fontSize: 14)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                    color: cat.bg, borderRadius: BorderRadius.circular(20)),
                child: Text(g.categoria,
                    style: TextStyle(color: cat.color,
                        fontSize: 11, fontWeight: FontWeight.w700)),
              ),
            ],
          )),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text('S/. ${g.monto.toStringAsFixed(2)}',
                style: TextStyle(color: cat.color,
                    fontWeight: FontWeight.w800, fontSize: 15)),
            if (_ingreso > 0)
              Text('${(g.monto / _ingreso * 100).toStringAsFixed(1)}% del total',
                  style: const TextStyle(color: _C.textoSub, fontSize: 10)),
          ]),
        ]),
      ),
    );
  }

  // ── FAB ───────────────────────────────────
  Widget _buildFAB() {
    return FloatingActionButton.extended(
      onPressed: _abrirModal,
      backgroundColor: _C.primary,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      icon: const Icon(Icons.add_rounded, color: Colors.white),
      label: const Text('Agregar gasto',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
    );
  }

  // ── Helpers ───────────────────────────────
  Widget _iconBox(IconData icon, Color color, Color bg) => Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: bg,
            borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: color, size: 16),
      );

  Widget _fieldLabel(String text) => Text(text,
      style: const TextStyle(
          color: _C.texto, fontSize: 13, fontWeight: FontWeight.w700));

  Widget _inputWidget({
    required TextEditingController controller,
    required String hint,
    required IconData icono,
    required Color colorIcono,
    bool numerico = false,
  }) => Container(
        decoration: BoxDecoration(
          color: _C.fondo,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _C.borde, width: 1.5),
        ),
        child: TextField(
          controller: controller,
          keyboardType: numerico
              ? const TextInputType.numberWithOptions(decimal: true)
              : TextInputType.text,
          style: const TextStyle(color: _C.texto, fontSize: 15),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: _C.textoSub, fontSize: 14),
            prefixIcon: Icon(icono, color: colorIcono, size: 20),
            border: InputBorder.none,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          ),
        ),
      );

  Widget _statCard({
    required String label, required String valor,
    required IconData icono, required Color color, required Color bg,
  }) => Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        decoration: BoxDecoration(
          color: _C.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
          boxShadow: [BoxShadow(
              color: color.withOpacity(0.07),
              blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: bg,
                    borderRadius: BorderRadius.circular(8)),
                child: Icon(icono, color: color, size: 13)),
            const SizedBox(width: 7),
            Text(label, style: const TextStyle(color: _C.textoSub, fontSize: 11)),
          ]),
          const SizedBox(height: 7),
          Text(valor, style: TextStyle(color: color,
              fontWeight: FontWeight.w800, fontSize: 14)),
        ]),
      );
}

// ════════════════════════════════════════════════
//  MODAL: AGREGAR GASTO
// ════════════════════════════════════════════════
class _Modal extends StatefulWidget {
  final TextEditingController nombreCtrl;
  final TextEditingController montoCtrl;
  final String catSel;
  final ValueChanged<String> onCat;
  final VoidCallback onAdd;
  const _Modal({required this.nombreCtrl, required this.montoCtrl,
                required this.catSel, required this.onCat, required this.onAdd});

  @override
  State<_Modal> createState() => _ModalState();
}

class _ModalState extends State<_Modal> {
  late String _cat;

  @override
  void initState() { super.initState(); _cat = widget.catSel; }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: EdgeInsets.fromLTRB(22, 20, 22, 20 + bottom),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
          Center(child: Container(
            width: 40, height: 4,
            decoration: BoxDecoration(
                color: _C.borde, borderRadius: BorderRadius.circular(100)),
          )),
          const SizedBox(height: 18),

          // Título
          Row(children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: const BoxDecoration(
                  color: _C.primaryBg,
                  borderRadius: BorderRadius.all(Radius.circular(12))),
              child: const Icon(Icons.add_shopping_cart_rounded,
                  color: _C.primary, size: 20),
            ),
            const SizedBox(width: 12),
            const Text('Agregar Gasto',
                style: TextStyle(color: _C.texto,
                    fontWeight: FontWeight.w800, fontSize: 19)),
          ]),
          const SizedBox(height: 20),

          const Text('¿En qué vas a gastar?',
              style: TextStyle(color: _C.texto,
                  fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          _mField(controller: widget.nombreCtrl,
              hint: 'Ej: Pasaje avión, AirBnB, Mochila 60L...',
              icono: Icons.edit_rounded, color: _C.primary),
          const SizedBox(height: 12),

          const Text('Monto (S/.)',
              style: TextStyle(color: _C.texto,
                  fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          _mField(controller: widget.montoCtrl,
              hint: '450.00',
              icono: Icons.attach_money_rounded,
              color: _C.amarillo, numerico: true),
          const SizedBox(height: 14),

          const Text('Categoría',
              style: TextStyle(color: _C.texto,
                  fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),

          // Chips de categorías
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kCats.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = kCats[i];
                final sel = _cat == cat.nombre;
                return GestureDetector(
                  onTap: () {
                    setState(() => _cat = cat.nombre);
                    widget.onCat(cat.nombre);
                    HapticFeedback.selectionClick();
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: sel ? cat.color : cat.bg,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(
                          color: sel ? cat.color : _C.borde,
                          width: sel ? 1.5 : 1),
                    ),
                    child: Row(children: [
                      Icon(cat.icono,
                          color: sel ? Colors.white : cat.color, size: 14),
                      const SizedBox(width: 5),
                      Text(cat.nombre,
                          style: TextStyle(
                            color: sel ? Colors.white : cat.color,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          )),
                    ]),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: widget.onAdd,
              style: ElevatedButton.styleFrom(
                backgroundColor: _C.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: const Text('Agregar al presupuesto ✓',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mField({
    required TextEditingController controller,
    required String hint,
    required IconData icono,
    required Color color,
    bool numerico = false,
  }) => Container(
        decoration: BoxDecoration(
          color: _C.fondo,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _C.borde, width: 1.5),
        ),
        child: TextField(
          controller: controller,
          keyboardType: numerico
              ? const TextInputType.numberWithOptions(decimal: true)
              : TextInputType.text,
          style: const TextStyle(color: _C.texto, fontSize: 15),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: _C.textoSub, fontSize: 14),
            prefixIcon: Icon(icono, color: color, size: 20),
            border: InputBorder.none,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          ),
        ),
      );
}