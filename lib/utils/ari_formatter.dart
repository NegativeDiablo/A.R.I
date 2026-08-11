import '../models/ari_models.dart';

class AriFormatter {
  /// 1. Solicitud de Asignación (Paso 3.2)
  static String formatSolicitudAsignacion({
    required String equipo,
    required String clienteNombre,
    required String cedula,
    required String onuSerial,
    required String onuTag,
    required AriOnuType onuType,
    required String tecnicoApellido,
  }) {
    final onuLabel = onuType == AriOnuType.vSol ? '$onuSerial (V-Sol)' : onuSerial;
    return '''_*Solicitud asignación:*_
*Equipo:* $equipo
*Cliente:* $clienteNombre
*Cedula:* $cedula
*ONU:* $onuLabel
*Técnico:* $tecnicoApellido''';
  }

  /// 2. Solicitud de Revisión Inicial / Actualizada (Paso 3.3 / 4.3)
  static String formatSolicitudRevision({
    required String equipo,
    required String clienteNombre,
    required String ubicacion,
    required String cedula,
    required String onuSerial,
    required AriOnuType onuType,
    required String plan,
    String? precinto,
    String? napBox,
    String? napUbicacion,
    int cantidadPuertos = 16,
    String? puertoConectado,
    double? potenciaNap,
    double? potenciaCliente,
    String? wifiSsid,
    String? wifiClave,
    String? observacion,
    bool esMudanza = false,
    bool esCorporativo = false,
  }) {
    final titulo = esMudanza ? '_Solicitud De Mudanza:_' : '_Solicitud De Revisión:_';
    final planLabel = esCorporativo ? '$plan *Empresarial*' : plan;
    final onuLabel = onuType == AriOnuType.vSol ? '$onuSerial [V-Sol]' : onuSerial;

    final precintoStr = precinto ?? '[PENDIENTE]';
    final napBoxStr = napBox ?? '[PENDIENTE]';
    final napUbicacionStr = napUbicacion ?? '[PENDIENTE]';
    final puertoStr = puertoConectado ?? '[PENDIENTE]';
    final pNapStr = potenciaNap != null ? '${potenciaNap.toStringAsFixed(2)} db' : '[PENDIENTE]';
    final pClienteStr = potenciaCliente != null ? '${potenciaCliente.toStringAsFixed(2)} db' : '[PENDIENTE]';

    if (onuType == AriOnuType.vSol) {
      final ssidStr = wifiSsid ?? '[PENDIENTE]';
      final claveStr = wifiClave ?? '[PENDIENTE]';
      final obsBlock = (observacion != null && observacion.isNotEmpty) ? '\n*OBSERVACIÓN:* $observacion' : '\n*OBSERVACIÓN:*';

      return '''$titulo
*Equipo:* $equipo
*Cliente:* $clienteNombre
*Ubicación:* $ubicacion
*Cédula:* $cedula
*Precinto:* $precintoStr
*PON/ONU:* $onuLabel
*Plan:* $planLabel
*Caja-Nap:* $napBoxStr
*ubicación:* $napUbicacionStr
*Cantidad De Puertos:* $cantidadPuertos
*Puerto Conectado:* $puertoStr
*Potencia Nap:* $pNapStr
*Potencia Cliente:* $pClienteStr
*Configuración:*
Nombre: $ssidStr
Clave: $claveStr$obsBlock''';
    } else {
      final obsBlock = (observacion != null && observacion.isNotEmpty) ? '\n*OBSERVACIÓN:* $observacion' : '\n*OBSERVACIÓN:*';

      return '''$titulo
*Equipo:* $equipo
*Cliente:* $clienteNombre
*Ubicación:* $ubicacion
*Cédula:* $cedula
*Precinto:* $precintoStr
*PON/ONU:* $onuLabel
*Plan:* $planLabel
*Caja-Nap:* $napBoxStr
*ubicación:* $napUbicacionStr
*Cantidad De Puertos:* $cantidadPuertos
*Puerto Conectado:* $puertoStr
*Potencia Nap:* $pNapStr
*Potencia Cliente:* $pClienteStr$obsBlock''';
    }
  }

  /// 3. Reporte de Status NAP (Caja Llena, Baja Potencia, Puerto Temporal 1x2, Cliente en Punta)
  static String formatReporteStatusNap({
    required String fecha,
    required String napId,
    required int puertosTotales,
    required int puertosDisponibles,
    required double potencia,
    required String tecnicos,
    required String zona,
    required String coordenadas,
    required String casoTipo, // 'baja_potencia', 'caja_llena', 'puerto_temporal', 'cliente_en_punta'
    String? clienteCedula,
    String? precintoNumero,
  }) {
    final potenciaStr = '${potencia.toStringAsFixed(2)}db';

    if (casoTipo == 'baja_potencia') {
      return '''*Reporte De Status NAP:*
*Fecha:* $fecha
*Nomenclatura Nap:* $napId
*Puertos Totales:* $puertosTotales
*Puertos Disponibles:* $puertosDisponibles
*Potencia:* $potenciaStr
*Técnicos:* $tecnicos
*Zona:* $zona
*Coordenadas:* $coordenadas
*Observación:* Caja Nap Con potencia Baja''';
    } else if (casoTipo == 'caja_llena') {
      return '''*Reporte De Status NAP:*
*Fecha:* $fecha
*Nomenclatura Nap:* $napId
*Puertos Totales:* $puertosTotales
*Puertos Disponibles:* 0
*Potencia:* $potenciaStr
*Técnicos:* $tecnicos
*Zona:* $zona
*Coordenadas:* $coordenadas
*Observación:* Caja Nap Llena''';
    } else if (casoTipo == 'puerto_temporal') {
      return '''*Reporte De Status NAP:*
*Fecha:* $fecha
*Nomenclatura Nap:* $napId
*Puertos Totales:* $puertosTotales
*Puertos Disponibles:* 0
*Potencia:* $potenciaStr
*Técnicos:* $tecnicos
*Zona:* $zona
*Coordenadas:* $coordenadas
*Observación:* Caja Nap Llena y sin puertos disponibles.
Cliente $clienteCedula con precinto $precintoNumero en puerto Temporal. Realizar trabajos en la nap en la brevedad posible.''';
    } else {
      // cliente_en_punta
      return '''*Reporte De Status NAP:*
*Fecha:* $fecha
*Nomenclatura Nap:* $napId
*Puertos Totales:* $puertosTotales
*Puertos Disponibles:* 0
*Potencia:* $potenciaStr
*Técnicos:* $tecnicos
*Zona:* $zona
*Coordenadas:* $coordenadas
*Observación:* Caja Nap Llena y sin puertos disponibles.
Cliente $clienteCedula con precinto $precintoNumero Dejado en punta. Realizar trabajos en la nap en la brevedad posible.''';
    }
  }

  /// 4. Reporte de Instalación / Mudanza (Paso 6.3)
  static String formatReporteInstalacion({
    required String fecha,
    required String hora,
    required String equipo,
    required String precinto,
    required String clienteNombre,
    required String cedula,
    required String onuSerial,
    required AriOnuType onuType,
    required String zona,
    required String powerGo,
    required String plan,
    required String vDescarga,
    required String vSubida,
    required String puerto,
    required String napBox,
    required double potenciaNap,
    required double potenciaCliente,
    int conectores = 2,
    required String carreteId,
    required int metrajeUtilizado,
    int metrajeDesechado = 0,
    required int tensoresUtilizados,
    required String tecnico1,
    required String tecnico2,
    String? wifiSsid,
    String? wifiClave,
    String? routerSerial,
    String? routerMac,
    String? observacion,
    bool esMudanza = false,
  }) {
    final titulo = esMudanza ? '_Reporte de Mudanza:_' : '_Reporte de Instalación:_';
    final onuLabel = onuType == AriOnuType.vSol ? '$onuSerial + (V-Sol)' : onuSerial;
    final pNapStr = '${potenciaNap.toStringAsFixed(2)} dB';
    final pClienteStr = '${potenciaCliente.toStringAsFixed(2)} dB';
    final obsStr = (observacion != null && observacion.isNotEmpty) ? '\n*Observación:* $observacion' : '\n*Observación:*';

    if (onuType == AriOnuType.vSol) {
      return '''$titulo
*Fecha:* $fecha
*Hora:* $hora
*Equipo:* $equipo
*Precinto:* $precinto
*Cliente:* $clienteNombre
*Cédula:* $cedula
*ONU:* $onuLabel
*Plan:* $plan
*Zona:* $zona
*Power Go:* $powerGo
*Instalación:* EXITOSA
*V. Descarga:* $vDescarga
*V. Subida:* $vSubida
*Puerto:* $puerto
*Caja Nap:* $napBox
*Potencia Nap:* $pNapStr
*Potencia Cliente:* $pClienteStr
*Conectores Utilizados:* $conectores
*Carrete:* $carreteId
*Metraje Utilizado:* $metrajeUtilizado MTS
*Metraje Desechado:* $metrajeDesechado
*Tensores Utilizados:* $tensoresUtilizados
*Técnico 1:* $tecnico1
*Técnico 2:* $tecnico2
*Configuración:*
Nombre: ${wifiSsid ?? ''}
Clave: ${wifiClave ?? ''}$obsStr''';
    } else {
      return '''$titulo
*Fecha:* $fecha
*Hora:* $hora
*Equipo:* $equipo
*Precinto:* $precinto
*Cliente:* $clienteNombre
*Cédula:* $cedula
*ONU:* $onuLabel
*Router:* ${routerSerial ?? ''}
*MAC:* ${routerMac ?? ''}
*Zona:* $zona
*Power Go:* $powerGo
*Instalación:* EXITOSA
*PLAN:* $plan
*V. Descarga:* $vDescarga
*V. Subida:* $vSubida
*Puerto:* $puerto
*Caja Nap:* $napBox
*Potencia Nap:* $pNapStr
*Potencia Cliente:* $pClienteStr
*Conectores Utilizados:* $conectores
*Carrete:* $carreteId
*Metraje Utilizado:* $metrajeUtilizado MTS
*Metraje Desechado:* $metrajeDesechado
*Tensores Utilizados:* $tensoresUtilizados
*Técnico 1:* $tecnico1
*Técnico 2:* $tecnico2$obsStr''';
    }
  }

  /// 5. Control de Pago (Paso 6.5)
  static String formatControlPago({
    required AriPagoTipo tipo,
    required String clienteNombre,
    required String cedula,
    required String telefono,
    String? pagadorNombre,
    String? pagadorCedula,
    String? pagadorTelefono,
    String? banco,
    String? referencia,
    required double montoUsd,
    required double montoBs,
    bool desglose = false,
    double? montoPlan,
    double? montoInstalacion,
    double? montoRecargoRouter,
    bool fotoCedulaLaminada = true,
  }) {
    final bancoStr = banco ?? '[PENDIENTE]';
    final refStr = referencia ?? '[PENDIENTE]';
    final bsFormatted = _formatBs(montoBs);

    String desgloseText = '';
    if (desglose && (montoPlan != null || montoInstalacion != null || montoRecargoRouter != null)) {
      desgloseText = '\n*Desglose:*';
      if (montoPlan != null) desgloseText += '\n└ Plan: \$${montoPlan.toStringAsFixed(2)}';
      if (montoInstalacion != null) desgloseText += '\n└ Instalación: \$${montoInstalacion.toStringAsFixed(2)}';
      if (montoRecargoRouter != null) desgloseText += '\n└ Recargo Router: \$${montoRecargoRouter.toStringAsFixed(2)} ✓';
    }

    String notaTercero = '';
    if (!fotoCedulaLaminada) {
      notaTercero = '\n\n"No se pudo tomar la foto de la Cédula Laminada del titular debido a que fuimos recibidos por un *TERCERO*"';
    }

    if (tipo == AriPagoTipo.titular) {
      return '''_Titular_
*Formato: Pago Móvil*
*Cliente:* $clienteNombre
*Cédula/RIF:* $cedula
*Teléfono:* $telefono$desgloseText
*Banco:* $bancoStr
*Referencia:* $refStr
*TOTAL RECIBIDO:* \$${montoUsd.toStringAsFixed(2)} || Bs. $bsFormatted ✓$notaTercero''';
    } else {
      return '''_Tercero_
*Formato: Pago Movil*
*Cliente:* $clienteNombre
*Cédula/RIF:* $cedula
*Teléfono:* $telefono
*Pagador:* ${pagadorNombre ?? ''}
*Cédula Pagador:* ${pagadorCedula ?? ''}
*Teléfono Pagador:* ${pagadorTelefono ?? ''}$desgloseText
*Banco:* $bancoStr
*Referencia:* $refStr
*TOTAL RECIBIDO:* \$${montoUsd.toStringAsFixed(2)} || Bs. $bsFormatted ✓$notaTercero''';
    }
  }

  /// 6. Reporte de Entrada / Cierre de Jornada (Paso 10.2)
  static String formatReporteEntrada({
    required String equipo,
    required String fecha,
    required String instaladores,
    required String panel,
    required List<AriOnuModel> onusLibres,
    required List<AriOnuModel> onusDefectuosas,
    required int instalacionesExitosas,
    required int conectoresUtilizados,
    required int conectoresRestantes,
    required int conectoresDefectuosos,
    required int tensoresUtilizados,
    required String carreteId,
    required int metrajeUtilizado,
    required int metrajeDesechado,
    required int metrajeRestante,
  }) {
    final onusLibresStr = onusLibres.map((o) => o.serial).join('\n');
    final onusDefectuosasStr = onusDefectuosas.map((o) => '${o.serial} [DEFECTUOSA]').join('\n');

    return '''_Reporte De Entrada equipo "$equipo"_
*Fecha:* $fecha
*Nombre De Instaladores:* $instaladores
*Estatus ONUS:* Panel $panel

*ONUS:* ${onusLibres.length} Tp-Link / V-Sol
$onusLibresStr

*ONUS Defectuosas:* ${onusDefectuosas.length}
$onusDefectuosasStr

*Total De Instalaciones Realizadas:* $instalacionesExitosas
*Conectores Utilizados:* $conectoresUtilizados
*Conectores Restantes:* $conectoresRestantes
*Conectores Defectuosos:* $conectoresDefectuosos
*Tensores Utilizados:* $tensoresUtilizados

*Carrete [$carreteId]:*
*Metraje Utilizado:* $metrajeUtilizado MTS
*Metraje Desechado:* $metrajeDesechado
*Metraje Restante:* $metrajeRestante mts''';
  }

  static String _formatBs(double val) {
    String s = val.toStringAsFixed(2);
    List<String> parts = s.split('.');
    String whole = parts[0];
    String dec = parts[1];

    RegExp reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    String result = whole.replaceAllMapped(reg, (Match m) => '${m[1]}.');
    return '$result,$dec';
  }
}
