import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/ari_models.dart';
import '../providers/ari_provider.dart';
import '../services/supabase_service.dart';
import '../theme/app_theme.dart';
import '../widgets/new_installation_dialog.dart';
import 'ari_wizard_screen.dart';
import 'ari_inventory_screen.dart';
import 'ari_pricing_screen.dart';
import 'field_liniero_screen.dart';
import 'login_screen.dart';
import 'phased_installations_screen.dart';
import 'pending_orders_screen.dart';
import 'clients_crm_screen.dart';
import 'sustento_auditoria_screen.dart';
import 'whatsapp_api_screen.dart';
import 'optical_calculator_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({Key? key}) : super(key: key);

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<String> _titles = [
    'Asistente A.R.I. de Jornada',
    'Modo Liniero (Campo)',
    'Flujo por 3 Fases',
    'Pendientes Despacho',
    'Clientes CRM',
    'Inventario A.R.I.',
    'Precios & Zonas A.R.I.',
    'Auditoría & Sustentos Digitales',
    'WhatsApp API Cloud',
    'Calculadora dBm',
  ];

  final List<Widget> _screens = const [
    AriWizardScreen(),
    FieldLinieroScreen(),
    PhasedInstallationsScreen(),
    PendingOrdersScreen(),
    ClientsCrmScreen(),
    AriInventoryScreen(),
    AriPricingScreen(),
    SustentoAuditoriaScreen(),
    WhatsAppApiScreen(),
    OpticalCalculatorScreen(),
  ];

  void _logout() async {
    await SupabaseService.signOut();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sesión cerrada correctamente, Señor.'), backgroundColor: AppTheme.qwenPurple),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ariProvider = Provider.of<AriProvider>(context);
    final user = SupabaseService.currentUser;
    final userEmail = user?.email ?? ariProvider.activeTecnicoNombre;
    final roleTag = ariProvider.activeRole == AriRolCuadrilla.alfaPoste
        ? '[ALFA - POSTE]'
        : ariProvider.activeRole == AriRolCuadrilla.omegaCasa
            ? '[OMEGA - CASA]'
            : '[COORDINADOR]';

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppTheme.qwenPurple.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.precision_manufacturing, color: AppTheme.qwenPurpleLight, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_titles[_currentIndex], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white)),
                  Text('$roleTag $userEmail • Equipo C', style: const TextStyle(fontSize: 10, color: AppTheme.cyanAccent)),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle, color: AppTheme.qwenPurpleLight, size: 24),
            tooltip: 'Nueva Orden A.R.I.',
            onPressed: () {
              NewInstallationDialog.show(context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: AppTheme.roseAccent, size: 20),
            tooltip: 'Cerrar Sesión, Señor',
            onPressed: _logout,
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppTheme.bgCard,
        selectedItemColor: AppTheme.qwenPurpleLight,
        unselectedItemColor: AppTheme.textMuted,
        selectedFontSize: 9,
        unselectedFontSize: 8,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.auto_awesome), label: 'A.R.I.'),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'Liniero'),
          BottomNavigationBarItem(icon: Icon(Icons.account_tree), label: '3 Fases'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Pendientes'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Clientes'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory_2), label: 'Inventario'),
          BottomNavigationBarItem(icon: Icon(Icons.price_change), label: 'Precios'),
          BottomNavigationBarItem(icon: Icon(Icons.fact_check), label: 'Auditoría'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'WhatsApp'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'dBm'),
        ],
      ),
    );
  }
}
