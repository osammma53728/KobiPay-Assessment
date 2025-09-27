

class TransactionModel {
final int id;
final String merchant;
final String image;
final double amount;
final String method;
final String status;
final DateTime date;


const TransactionModel({
required this.id,
required this.merchant,
required this.image,
required this.amount,
required this.method,
required this.status,
required this.date,
});


factory TransactionModel.fromJson(Map<String, dynamic> json) {
return TransactionModel(
id: json['id'] as int,
merchant: json['merchant'] as String,
image: json['image'] as String,
amount: (json['amount'] as num).toDouble(),
method: json['method'] as String,
status: json['status'] as String,
date: DateTime.parse(json['date'] as String),
);
}


TransactionModel copyWith({String? status}) {
return TransactionModel(
id: id,
merchant: merchant,
image: image,
amount: amount,
method: method,
status: status ?? this.status,
date: date,
);
}

}