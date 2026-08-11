enum AriOnuType { tpLink, vSol }
enum AriOnuStatus { disponible, asignada, instalada, defectuosa }
enum AriZonaTipo { economica, estandar }
enum AriTipoServicio { domiciliario, corporativo, mudanza }
enum AriClienteEstado { planificada, enProceso, exitosa, fallida, reagendada }
enum AriPagoTipo { titular, tercero }
enum AriRolCuadrilla { alfaPoste, omegaCasa, independiente }

class AriOnuModel {
  final String serial;
  final AriOnuType type;
  final String tag; // N1, N2, V1, V2
  final AriOnuStatus status;
  final String? defectReason;

  AriOnuModel({
    required this.serial,
    required this.type,
    required this.tag,
    this.status = AriOnuStatus.disponible,
    this.defectReason,
  });

  AriOnuModel copyWith({
    String? serial,
    AriOnuType? type,
    String? tag,
    AriOnuStatus? status,
    String? defectReason,
  }) {
    return AriOnuModel(
      serial: serial ?? this.serial,
      type: type ?? this.type,
      tag: tag ?? this.tag,
      status: status ?? this.status,
      defectReason: defectReason ?? this.defectReason,
    );
  }
}

class AriJornadaModel {
  final String fecha;
  final String equipo; // C, M, A
  final String tecnicos; // Delgado/Marcano
  final String zona; // Zona Oeste/Los Teques
  final String panel; // Panel 03
  final double tasaBs; // 623.02
  final int conectoresBase; // 12
  final int conectoresUsados;
  final int conectoresDefectuosos;
  final int tensoresDisponibles; // 30
  final int tensoresUsados;
  final String carreteId; // C-2000
  final int metrajeCarrete; // 1500
  final int metrajeUsado;
  final int precintoActual;
  final bool autorizada;

  AriJornadaModel({
    required this.fecha,
    required this.equipo,
    required this.tecnicos,
    required this.zona,
    required this.panel,
    required this.tasaBs,
    this.conectoresBase = 12,
    this.conectoresUsados = 0,
    this.conectoresDefectuosos = 0,
    this.tensoresDisponibles = 30,
    this.tensoresUsados = 0,
    this.carreteId = 'C-2000',
    this.metrajeCarrete = 1500,
    this.metrajeUsado = 0,
    this.precintoActual = 84501,
    this.autorizada = false,
  });

  AriJornadaModel copyWith({
    String? fecha,
    String? equipo,
    String? tecnicos,
    String? zona,
    String? panel,
    double? tasaBs,
    int? conectoresBase,
    int? conectoresUsados,
    int? conectoresDefectuosos,
    int? tensoresDisponibles,
    int? tensoresUsados,
    String? carreteId,
    int? metrajeCarrete,
    int? metrajeUsado,
    int? precintoActual,
    bool? autorizada,
  }) {
    return AriJornadaModel(
      fecha: fecha ?? this.fecha,
      equipo: equipo ?? this.equipo,
      tecnicos: tecnicos ?? this.tecnicos,
      zona: zona ?? this.zona,
      panel: panel ?? this.panel,
      tasaBs: tasaBs ?? this.tasaBs,
      conectoresBase: conectoresBase ?? this.conectoresBase,
      conectoresUsados: conectoresUsados ?? this.conectoresUsados,
      conectoresDefectuosos: conectoresDefectuosos ?? this.conectoresDefectuosos,
      tensoresDisponibles: tensoresDisponibles ?? this.tensoresDisponibles,
      tensoresUsados: tensoresUsados ?? this.tensoresUsados,
      carreteId: carreteId ?? this.carreteId,
      metrajeCarrete: metrajeCarrete ?? this.metrajeCarrete,
      metrajeUsado: metrajeUsado ?? this.metrajeUsado,
      precintoActual: precintoActual ?? this.precintoActual,
      autorizada: autorizada ?? this.autorizada,
    );
  }
}

class AriClienteModel {
  final String id;
  final String nombre;
  final String cedula;
  final String telefono;
  final String ubicacion;
  final AriTipoServicio tipoServicio;
  final String plan; // 400MB, 600MB+TV, 800MB+TV, 1GB+TV
  final AriZonaTipo zonaTipo;
  final String powerGo; // No solicitado / ACTIVO
  final String? onuSerial;
  final AriOnuType onuTipo;
  final String? routerSerial;
  final String? routerMac;
  final String? wifiSsid;
  final String? wifiClave;
  final String? napIdentificador;
  final String? puertoConectado; // 12, 1x2, En punta
  final double? potenciaNap;
  final double? potenciaCliente;
  final int? precintoNumero;
  final int? metrajeUtilizado;
  final int? tensoresUtilizados;
  final String? horaFinalizacion;
  final AriClienteEstado estado;
  final AriPagoTipo pagoTipo;
  final String? pagadorNombre;
  final String? pagadorCedula;
  final String? pagadorTelefono;
  final String? banco;
  final String? referencia;
  final bool fotoCedulaTitular;
  final String? observacion;

  // Campos Colaborativos Alfa / Omega
  final String? tecnicoAlfaNombre; // Técnico Poste
  final String? tecnicoOmegaNombre; // Técnico Casa
  final bool posteCompletado;
  final bool casaCompletado;

  AriClienteModel({
    required this.id,
    required this.nombre,
    required this.cedula,
    required this.telefono,
    required this.ubicacion,
    this.tipoServicio = AriTipoServicio.domiciliario,
    required this.plan,
    required this.zonaTipo,
    this.powerGo = 'No solicitado',
    this.onuSerial,
    this.onuTipo = AriOnuType.tpLink,
    this.routerSerial,
    this.routerMac,
    this.wifiSsid,
    this.wifiClave,
    this.napIdentificador,
    this.puertoConectado,
    this.potenciaNap,
    this.potenciaCliente,
    this.precintoNumero,
    this.metrajeUtilizado,
    this.tensoresUtilizados,
    this.horaFinalizacion,
    this.estado = AriClienteEstado.planificada,
    this.pagoTipo = AriPagoTipo.titular,
    this.pagadorNombre,
    this.pagadorCedula,
    this.pagadorTelefono,
    this.banco,
    this.referencia,
    this.fotoCedulaTitular = true,
    this.observacion,
    this.tecnicoAlfaNombre,
    this.tecnicoOmegaNombre,
    this.posteCompletado = false,
    this.casaCompletado = false,
  });

  AriClienteModel copyWith({
    String? id,
    String? nombre,
    String? cedula,
    String? telefono,
    String? ubicacion,
    AriTipoServicio? tipoServicio,
    String? plan,
    AriZonaTipo? zonaTipo,
    String? powerGo,
    String? onuSerial,
    AriOnuType? onuTipo,
    String? routerSerial,
    String? routerMac,
    String? wifiSsid,
    String? wifiClave,
    String? napIdentificador,
    String? puertoConectado,
    double? potenciaNap,
    double? potenciaCliente,
    int? precintoNumero,
    int? metrajeUtilizado,
    int? tensoresUtilizados,
    String? horaFinalizacion,
    AriClienteEstado? estado,
    AriPagoTipo? pagoTipo,
    String? pagadorNombre,
    String? pagadorCedula,
    String? pagadorTelefono,
    String? banco,
    String? referencia,
    bool? fotoCedulaTitular,
    String? observacion,
    String? tecnicoAlfaNombre,
    String? tecnicoOmegaNombre,
    bool? posteCompletado,
    bool? casaCompletado,
  }) {
    return AriClienteModel(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      cedula: cedula ?? this.cedula,
      telefono: telefono ?? this.telefono,
      ubicacion: ubicacion ?? this.ubicacion,
      tipoServicio: tipoServicio ?? this.tipoServicio,
      plan: plan ?? this.plan,
      zonaTipo: zonaTipo ?? this.zonaTipo,
      powerGo: powerGo ?? this.powerGo,
      onuSerial: onuSerial ?? this.onuSerial,
      onuTipo: onuTipo ?? this.onuTipo,
      routerSerial: routerSerial ?? this.routerSerial,
      routerMac: routerMac ?? this.routerMac,
      wifiSsid: wifiSsid ?? this.wifiSsid,
      wifiClave: wifiClave ?? this.wifiClave,
      napIdentificador: napIdentificador ?? this.napIdentificador,
      puertoConectado: puertoConectado ?? this.puertoConectado,
      potenciaNap: potenciaNap ?? this.potenciaNap,
      potenciaCliente: potenciaCliente ?? this.potenciaCliente,
      precintoNumero: precintoNumero ?? this.precintoNumero,
      metrajeUtilizado: metrajeUtilizado ?? this.metrajeUtilizado,
      tensoresUtilizados: tensoresUtilizados ?? this.tensoresUtilizados,
      horaFinalizacion: horaFinalizacion ?? this.horaFinalizacion,
      estado: estado ?? this.estado,
      pagoTipo: pagoTipo ?? this.pagoTipo,
      pagadorNombre: pagadorNombre ?? this.pagadorNombre,
      pagadorCedula: pagadorCedula ?? this.pagadorCedula,
      pagadorTelefono: pagadorTelefono ?? this.pagadorTelefono,
      banco: banco ?? this.banco,
      referencia: referencia ?? this.referencia,
      fotoCedulaTitular: fotoCedulaTitular ?? this.fotoCedulaTitular,
      observacion: observacion ?? this.observacion,
      tecnicoAlfaNombre: tecnicoAlfaNombre ?? this.tecnicoAlfaNombre,
      tecnicoOmegaNombre: tecnicoOmegaNombre ?? this.tecnicoOmegaNombre,
      posteCompletado: posteCompletado ?? this.posteCompletado,
      casaCompletado: casaCompletado ?? this.casaCompletado,
    );
  }
}
