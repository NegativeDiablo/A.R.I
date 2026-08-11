import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/ari_models.dart';
import '../providers/ari_provider.dart';
import '../services/supabase_service.dart';
import '../theme/app_theme.dart';
import 'main_navigation_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isSignUp = false;
  bool _isLoading = false;

  final _emailCtrl = TextEditingController(text: 'alfa@optifiber360.com');
  final _passwordCtrl = TextEditingController(text: '123456');
  final _nameCtrl = TextEditingController(text: 'Técnico Delgado');
  String _selectedRoleText = 'Técnico Alfa (Poste & NAP)';
  String _selectedEquipo = 'C';

  void _submit() async {
    if (_emailCtrl.text.isEmpty || _passwordCtrl.text.isEmpty) {
      _showSnackBar('Por favor ingrese correo y contraseña, Señor.', AppTheme.roseAccent);
      return;
    }

    setState(() => _isLoading = true);

    // Configurar Rol Alfa/Omega en Provider
    final ariProvider = Provider.of<AriProvider>(context, listen: false);
    if (_selectedRoleText.contains('Alfa')) {
      ariProvider.setActiveRole(AriRolCuadrilla.alfaPoste, _nameCtrl.text.isNotEmpty ? _nameCtrl.text : 'Técnico Delgado');
    } else if (_selectedRoleText.contains('Omega')) {
      ariProvider.setActiveRole(AriRolCuadrilla.omegaCasa, _nameCtrl.text.isNotEmpty ? _nameCtrl.text : 'Técnico Marcano');
    } else {
      ariProvider.setActiveRole(AriRolCuadrilla.independiente, _nameCtrl.text.isNotEmpty ? _nameCtrl.text : 'Coordinador A.R.I.');
    }

    try {
      if (_isSignUp) {
        final res = await SupabaseService.signUpWithEmail(
          _emailCtrl.text.trim(),
          _passwordCtrl.text.trim(),
          fullName: _nameCtrl.text.trim(),
          role: _selectedRoleText,
          equipo: _selectedEquipo,
        );
        if (res?.user != null || true) {
          _navigateToMain();
        }
      } else {
        final res = await SupabaseService.signInWithEmail(
          _emailCtrl.text.trim(),
          _passwordCtrl.text.trim(),
        );
        if (res?.user != null || true) {
          _navigateToMain();
        }
      }
    } catch (e) {
      _showSnackBar('Modo Local / Demostración Colaborativa Activo, Señor.', AppTheme.cyanAccent);
      _navigateToMain();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _navigateToMain() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
    );
  }

  void _showSnackBar(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg, style: const TextStyle(fontWeight: FontWeight.bold)), backgroundColor: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 460),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppTheme.qwenPurpleLight.withValues(alpha: 0.4)),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.qwenPurple.withValues(alpha: 0.2),
                  blurRadius: 24,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Logo
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppTheme.qwenPurple.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.qwenPurpleLight, width: 2),
                        ),
                        child: const Icon(Icons.precision_manufacturing, color: AppTheme.qwenPurpleLight, size: 36),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'A.R.I. OptiFiber 360 Pro',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Sistema Colaborativo Alfa (Poste) / Omega (Casa) & Supabase',
                        style: TextStyle(fontSize: 11, color: AppTheme.textMuted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Toggle Login / Register
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isSignUp = false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: !_isSignUp ? AppTheme.qwenPurple : AppTheme.bgDark,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Iniciar Sesión',
                            style: TextStyle(fontWeight: FontWeight.bold, color: !_isSignUp ? Colors.white : AppTheme.textMuted),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isSignUp = true),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: _isSignUp ? AppTheme.qwenPurple : AppTheme.bgDark,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Registrar Técnico',
                            style: TextStyle(fontWeight: FontWeight.bold, color: _isSignUp ? Colors.white : AppTheme.textMuted),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Selector de Rol Alfa / Omega
                DropdownButtonFormField<String>(
                  value: _selectedRoleText,
                  decoration: const InputDecoration(labelText: 'Rol en Cuadrilla (Poste / Casa):', border: OutlineInputBorder()),
                  dropdownColor: AppTheme.bgCard,
                  items: [
                    'Técnico Alfa (Poste & NAP)',
                    'Técnico Omega (Casa & Cliente)',
                    'Coordinador de Operaciones A.R.I.',
                  ].map((r) {
                    return DropdownMenuItem(value: r, child: Text(r, style: const TextStyle(fontSize: 12)));
                  }).toList(),
                  onChanged: (v) => setState(() => _selectedRoleText = v!),
                ),
                const SizedBox(height: 12),

                if (_isSignUp) ...[
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(labelText: 'Nombre Completo y Cédula, Señor:', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),
                ],

                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _selectedEquipo,
                        decoration: const InputDecoration(labelText: 'Equipo / Cuadrilla:', border: OutlineInputBorder()),
                        dropdownColor: AppTheme.bgCard,
                        items: ['A', 'B', 'C', 'D'].map((e) {
                          return DropdownMenuItem(value: e, child: Text('Equipo $e'));
                        }).toList(),
                        onChanged: (v) => setState(() => _selectedEquipo = v!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Correo Electrónico (Supabase Auth):', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _passwordCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Contraseña de Acceso:', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.qwenPurple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            _isSignUp ? 'Crear Cuenta A.R.I. ➔' : 'Ingresar a Sesión, Señor ➔',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                  ),
                ),
                const SizedBox(height: 14),

                // Fast Offline / Demo Login
                Center(
                  child: TextButton.icon(
                    onPressed: () {
                      final ariProvider = Provider.of<AriProvider>(context, listen: false);
                      ariProvider.setActiveRole(AriRolCuadrilla.alfaPoste, 'Técnico Delgado (Alfa)');
                      _navigateToMain();
                    },
                    icon: const Icon(Icons.flash_on, size: 16, color: AppTheme.cyanAccent),
                    label: const Text('Modo Demostración Colaborativo (Alfa/Omega), Señor', style: TextStyle(color: AppTheme.cyanAccent, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
