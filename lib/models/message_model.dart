class MessageModel {
  final String id;
  final String text;
  final String time;
  final bool isSent; // true = kanan (saya), false = kiri (lawan bicara)

  const MessageModel({
    required this.id,
    required this.text,
    required this.time,
    required this.isSent,
  });
}
