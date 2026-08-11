class WhatsAppMessageModel {
  final String id;
  final String code;
  final String to;
  final String clientName;
  final String template;
  final String status;
  final String timestamp;
  final String content;

  WhatsAppMessageModel({
    required this.id,
    this.code = 'WA-100',
    required this.to,
    required this.clientName,
    required this.template,
    required this.status,
    required this.timestamp,
    required this.content,
  });
}
