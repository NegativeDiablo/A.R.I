import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static const String supabaseUrl = 'https://ywfgevsotshdvtshtfqt.supabase.co';
  static const String supabaseAnonKey = 'sb_publishable_N3qVvZ8eAA4en8pTuRZlOg_W6UvB0sM';

  static bool _isInitialized = false;

  static Future<void> initialize() async {
    try {
      await Supabase.initialize(
        url: supabaseUrl,
        anonKey: supabaseAnonKey,
      );
      _isInitialized = true;
      if (kDebugMode) {
        print('✅ Supabase inicializado correctamente con ID: ywfgevsotshdvtshtfqt');
      }
    } catch (e) {
      if (kDebugMode) {
        print('⚠️ Supabase no pudo conectarse: $e. Modo local/demostración activo.');
      }
      _isInitialized = false;
    }
  }

  static SupabaseClient get client => Supabase.instance.client;

  static User? get currentUser {
    if (!_isInitialized) return null;
    try {
      return client.auth.currentUser;
    } catch (_) {
      return null;
    }
  }

  static bool get isAuthenticated => currentUser != null;

  // Autenticación de Usuarios
  static Future<AuthResponse?> signInWithEmail(String email, String password) async {
    if (!_isInitialized) return null;
    return await client.auth.signInWithPassword(email: email, password: password);
  }

  static Future<AuthResponse?> signUpWithEmail(
    String email,
    String password, {
    required String fullName,
    required String role,
    required String equipo,
  }) async {
    if (!_isInitialized) return null;
    final res = await client.auth.signUp(
      email: email,
      password: password,
      data: {
        'full_name': fullName,
        'role': role,
        'equipo': equipo,
      },
    );

    if (res.user != null) {
      try {
        await client.from('profiles').upsert({
          'id': res.user!.id,
          'full_name': fullName,
          'role': role,
          'equipo': equipo,
        });
      } catch (e) {
        if (kDebugMode) print('Error registrando perfil en Supabase DB: $e');
      }
    }
    return res;
  }

  static Future<void> signOut() async {
    if (!_isInitialized) return;
    await client.auth.signOut();
  }

  // Gestión de Inventario General de Equipo (Compartido)
  static Future<Map<String, dynamic>?> fetchInventarioEquipo(String equipo) async {
    if (!_isInitialized) return null;
    try {
      final res = await client.from('ari_inventario_equipo').select('*').eq('equipo', equipo).maybeSingle();
      return res;
    } catch (e) {
      if (kDebugMode) print('Error leyendo inventario de equipo Supabase: $e');
      return null;
    }
  }

  static Future<void> updateInventarioEquipo(String equipo, Map<String, dynamic> updateData) async {
    if (!_isInitialized) return;
    try {
      await client.from('ari_inventario_equipo').update(updateData).eq('equipo', equipo);
    } catch (e) {
      if (kDebugMode) print('Error actualizando inventario de equipo Supabase: $e');
    }
  }

  // Operaciones Colaborativas Alfa (Poste) / Omega (Casa)
  static Future<void> saveDatosPosteAlfa(String clienteId, Map<String, dynamic> posteData) async {
    if (!_isInitialized) return;
    try {
      posteData['poste_completado'] = true;
      posteData['tecnico_alfa_id'] = currentUser?.id;
      await client.from('ari_clientes').update(posteData).eq('id', clienteId);
    } catch (e) {
      if (kDebugMode) print('Error guardando datos Poste Alfa en Supabase: $e');
    }
  }

  static Future<void> saveDatosCasaOmega(String clienteId, Map<String, dynamic> casaData) async {
    if (!_isInitialized) return;
    try {
      casaData['casa_completado'] = true;
      casaData['tecnico_omega_id'] = currentUser?.id;
      await client.from('ari_clientes').update(casaData).eq('id', clienteId);
    } catch (e) {
      if (kDebugMode) print('Error guardando datos Casa Omega en Supabase: $e');
    }
  }

  static Future<List<Map<String, dynamic>>> fetchClientesEquipo(String equipo) async {
    if (!_isInitialized) return [];
    try {
      final res = await client.from('ari_clientes').select('*').eq('equipo', equipo).order('created_at', ascending: false);
      return List<Map<String, dynamic>>.from(res);
    } catch (e) {
      if (kDebugMode) print('Error leyendo clientes de equipo Supabase: $e');
      return [];
    }
  }

  static Future<void> insertCliente(Map<String, dynamic> clienteData) async {
    if (!_isInitialized) return;
    try {
      await client.from('ari_clientes').insert(clienteData);
    } catch (e) {
      if (kDebugMode) print('Error insertando cliente Supabase: $e');
    }
  }

  static Future<void> insertJornada(Map<String, dynamic> jornadaData) async {
    if (!_isInitialized) return;
    try {
      jornadaData['user_id'] = currentUser?.id;
      await client.from('ari_jornadas').insert(jornadaData);
    } catch (e) {
      if (kDebugMode) print('Error guardando jornada Supabase: $e');
    }
  }
}
