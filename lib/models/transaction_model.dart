class TransactionModel {
  final String id;
  final String reference;
  final String senderId;
  final String receiverId;
  final double amount;
  final String currency;
  final String type;
  final String status;
  final String? description;
  final DateTime createdAt;
  final String senderName;
  final String receiverName;

  TransactionModel({
    required this.id,
    required this.reference,
    required this.senderId,
    required this.receiverId,
    required this.amount,
    required this.currency,
    required this.type,
    required this.status,
    this.description,
    required this.createdAt,
    required this.senderName,
    required this.receiverName,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      reference: json['reference'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      // ⚠️ amount arrive en String ("2500") → on parse en double
      amount: double.parse(json['amount'].toString()),
      currency: json['currency'] ?? 'CDF',
      type: json['type'],
      status: json['status'],
      description: json['description'],
      createdAt: DateTime.parse(json['createdAt']),
      senderName: json['sender']?['fullName'] ?? 'Inconnu',
      receiverName: json['receiver']?['fullName'] ?? 'Inconnu',
    );
  }
}
