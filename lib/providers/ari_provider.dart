import 'package:flutter/material.dart';
import '../models/ari_models.dart';
import '../services/supabase_service.dart';

class AriProvider with ChangeNotifier {
  AriRolCuadrilla _activeRole = AriRolCuadrilla.alfaPoste;
  String _activeTecnicoNombre = 'Técnico Delgado';

  AriJornadaModel _jornada = AriJornadaModel(
    fecha: 'Lunes 29/06',
    equipo: 'C',
    tecnicos: 'Delgado (Alfa) / Marcano (Omega)',
    zona: 'Zona Oeste',
    panel: 'Santarosa-Cmdp-03',
    tasaBs: 623.02,
    conectoresBase: 12,
    conectoresUsados: 2,
    conectoresDefectuosos: 0,
    tensoresDisponibles: 30,
    tensoresUsados: 8,
    carreteId: 'C-2000',
    metrajeCarrete: 1500,
    metrajeUsado: 168,
    precintoActual: 84501,
  );

  final List<AriOnuModel> _onus = [
    AriOnuModel(serial: 'HWTC9944A1B1', tag: 'N1', type: AriOnuType.vSol, status: AriOnuStatus.disponible),
    AriOnuModel(serial: 'HWTC9944A1B2', tag: 'N2', type: AriOnuType.vSol, status: AriOnuStatus.disponible),
    AriOnuModel(serial: 'TPLK8822B101', tag: 'A', type: AriOnuType.tpLink, status: AriOnuStatus.disponible),
    AriOnuModel(serial: 'TPLK8822B102', tag: 'B', type: AriOnuType.tpLink, status: AriOnuStatus.disponible),
  ];

  final List<AriClienteModel> _clientes = [
    AriClienteModel(
      id: '1',
      nombre: 'MARÍA GONZÁLEZ',
      cedula: '22666253',
      telefono: '0414-123.45.67',
      ubicacion: 'Coche, Sector El Carmen, Calle 3',
      plan: '400MB',
      zonaTipo: AriZonaTipo.economica,
      powerGo: 'ACTIVO',
      onuSerial: 'HWTC9944A1B1',
      onuTipo: AriOnuType.vSol,
      pagoTipo: AriPagoTipo.titular,
      precintoNumero: 84501,
      tecnicoAlfaNombre: 'Técnico Delgado',
      tecnicoOmegaNombre: 'Técnico Marcano',
      posteCompletado: true,
      casaCompletado: true,
    ),
  ];

  int _instalacionesExitosas = 1;

  AriRolCuadrilla get activeRole => _activeRole;
  String get activeTecnicoNombre => _activeTecnicoNombre;
  AriJornadaModel get jornada => _jornada;
  List<AriOnuModel> get onus => _onus;
  List<AriClienteModel> get clientes => _clientes;
  int get instalacionesExitosas => _instalacionesExitosas;

  void setActiveRole(AriRolCuadrilla role, String nombre) {
    _activeRole = role;
    _activeTecnicoNombre = nombre;
    notifyListeners();
  }

  void iniciarJornada(AriJornadaModel nuevaJornada) {
    _jornada = nuevaJornada;

    // Sincronización Supabase Cloud
    SupabaseService.insertJornada({
      'fecha': nuevaJornada.fecha,
      'equipo': nuevaJornada.equipo,
      'tasa_bs': nuevaJornada.tasaBs,
      'conectores_base': nuevaJornada.conectoresBase,
      'conectores_usados': nuevaJornada.conectoresUsados,
      'tensores_disponibles': nuevaJornada.tensoresDisponibles,
      'carrete_id': nuevaJornada.carreteId,
      'metraje_carrete': nuevaJornada.metrajeCarrete,
      'precinto_actual': nuevaJornada.precintoActual,
    });

    notifyListeners();
  }

  void agregarCliente(AriClienteModel cliente) {
    _clientes.add(cliente);

    // Sincronización Supabase Cloud
    SupabaseService.insertCliente({
      'equipo': _jornada.equipo,
      'nombre': cliente.nombre,
      'cedula': cliente.cedula,
      'telefono': cliente.telefono,
      'ubicacion': cliente.ubicacion,
      'plan': cliente.plan,
      'zona_tipo': cliente.zonaTipo.name,
      'onu_serial': cliente.onuSerial,
      'onu_tipo': cliente.onuTipo.name,
      'pago_tipo': cliente.pagoTipo.name,
      'status': 'en_proceso',
    });

    notifyListeners();
  }

  void guardarDatosPosteAlfa(String clienteId, {required String napBox, required String puerto, required double pNap, required int metraje, required int tensores}) {
    final idx = _clientes.indexWhere((c) => c.id == clienteId);
    if (idx != -1) {
      _clientes[idx] = _clientes[idx].copyWith(
        napIdentificador: napBox,
        puertoConectado: puerto,
        potenciaNap: pNap,
        metrajeUtilizado: metraje,
        tensoresUtilizados: tensores,
        tecnicoAlfaNombre: _activeTecnicoNombre,
        posteCompletado: true,
      );

      // Descontar inventario general del equipo
      _jornada = _jornada.copyWith(
        conectoresUsados: _jornada.conectoresUsados + 2,
        tensoresUsados: _jornada.tensoresUsados + tensores,
        metrajeUsado: _jornada.metrajeUsado + metraje,
      );

      // Guardar en Supabase Cloud
      SupabaseService.saveDatosPosteAlfa(clienteId, {
        'nap_box': napBox,
        'puerto_conectado': puerto,
        'potencia_nap': pNap,
        'metraje_drop': metraje,
        'tensores_usados': tensores,
        'tecnico_alfa_nombre': _activeTecnicoNombre,
      });

      _checkInstalacionCompleta(idx);
      notifyListeners();
    }
  }

  void guardarDatosCasaOmega(
    String clienteId, {
    required double pCliente,
    required String onuSerial,
    required String wifiSsid,
    required String wifiClave,
    required String banco,
    required String referencia,
  }) {
    final idx = _clientes.indexWhere((c) => c.id == clienteId);
    if (idx != -1) {
      _clientes[idx] = _clientes[idx].copyWith(
        potenciaCliente: pCliente,
        onuSerial: onuSerial,
        wifiSsid: wifiSsid,
        wifiClave: wifiClave,
        banco: banco,
        referencia: referencia,
        tecnicoOmegaNombre: _activeTecnicoNombre,
        casaCompletado: true,
      );

      // Guardar en Supabase Cloud
      SupabaseService.saveDatosCasaOmega(clienteId, {
        'potencia_cliente': pCliente,
        'onu_serial': onuSerial,
        'wifi_ssid': wifiSsid,
        'wifi_clave': wifiClave,
        'banco': banco,
        'referencia': referencia,
        'tecnico_omega_nombre': _activeTecnicoNombre,
      });

      _checkInstalacionCompleta(idx);
      notifyListeners();
    }
  }

  void completarInstalacionCliente(
    String clienteId, {
    required int metraje,
    required int tensores,
    required String hora,
    required double pNap,
    required double pCliente,
    required String puerto,
    required String napBox,
    required String banco,
    required String referencia,
  }) {
    final idx = _clientes.indexWhere((c) => c.id == clienteId);
    if (idx != -1) {
      _clientes[idx] = _clientes[idx].copyWith(
        metrajeUtilizado: metraje,
        tensoresUtilizados: tensores,
        horaFinalizacion: hora,
        potenciaNap: pNap,
        potenciaCliente: pCliente,
        puertoConectado: puerto,
        napIdentificador: napBox,
        banco: banco,
        referencia: referencia,
        posteCompletado: true,
        casaCompletado: true,
        estado: AriClienteEstado.exitosa,
        precintoNumero: _jornada.precintoActual,
      );

      _instalacionesExitosas += 1;
      _jornada = _jornada.copyWith(
        conectoresUsados: _jornada.conectoresUsados + 2,
        tensoresUsados: _jornada.tensoresUsados + tensores,
        metrajeUsado: _jornada.metrajeUsado + metraje,
        precintoActual: _jornada.precintoActual + 1,
      );
      notifyListeners();
    }
  }

  void _checkInstalacionCompleta(int index) {
    if (_clientes[index].posteCompletado && _clientes[index].casaCompletado) {
      _clientes[index] = _clientes[index].copyWith(
        estado: AriClienteEstado.exitosa,
        precintoNumero: _jornada.precintoActual,
      );
      _jornada = _jornada.copyWith(precintoActual: _jornada.precintoActual + 1);
      _instalacionesExitosas += 1;
    }
  }

  double getPrecioBaseResidencial(String plan, AriZonaTipo zona) {
    double recargoZona = (zona == AriZonaTipo.estandar) ? 25.0 : 0.0;
    switch (plan) {
      case '400MB':
        return 15.0 + recargoZona;
      case '600MB+TV':
        return 22.0 + recargoZona;
      case '800MB+TV':
        return 27.0 + recargoZona;
      case '1GB+TV':
        return 30.0 + recargoZona;
      default:
        return 15.0 + recargoZona;
    }
  }

  double getPrecioBaseCorporativo(String plan, AriZonaTipo zona) {
    switch (plan) {
      case '400MB':
        return 89.0;
      case '600MB+TV':
        return 100.60;
      case '800MB+TV':
        return 135.60;
      case '1GB+TV':
        return 175.0;
      default:
        return 89.0;
    }
  }

  double getComisionDiariaTotal() {
    bool esSabado = DateTime.now().weekday == DateTime.saturday;
    if (esSabado) {
      return _instalacionesExitosas * 5.0;
    } else {
      if (_instalacionesExitosas >= 5) {
        return _instalacionesExitosas * 3.50;
      } else {
        return _instalacionesExitosas * 2.50;
      }
    }
  }
}
