class ClientModel {
  final String id;
  final String name;
  final String code;
  final String phone;
  final String address;
  final String nap;
  final int port;
  final String status;
  final String plan;
  final String ip;
  final double? signalDbm;

  ClientModel({
    required this.id,
    required this.name,
    required this.code,
    required this.phone,
    required this.address,
    required this.nap,
    required this.port,
    required this.status,
    required this.plan,
    this.ip = '192.168.1.100',
    this.signalDbm,
  });
}
