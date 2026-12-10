class Order {
  int? id;
  String? createdAt;
  String? updatedAt;
  String? transactionId;
  String? orderId;
  String? paymentStatus;
  String? paymentMethod;
  int? amount;
  int? vaNumber;
  List<PaymentInstructions>? paymentInstructions;
  String? expiredAt;

  Order({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.transactionId,
    this.orderId,
    this.paymentStatus,
    this.paymentMethod,
    this.amount,
    this.vaNumber,
    this.paymentInstructions,
    this.expiredAt,
  });

  Order.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    transactionId = json['transaction_id'];
    orderId = json['order_id'];
    paymentStatus = json['payment_status'];
    paymentMethod = json['payment_method'];
    amount = json['amount'];
    vaNumber = json['va_number'];
    if (json['payment_instructions'] != null) {
      paymentInstructions = <PaymentInstructions>[];
      json['payment_instructions'].forEach((v) {
        paymentInstructions!.add(PaymentInstructions.fromJson(v));
      });
    }
    expiredAt = json['expired_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['transaction_id'] = transactionId;
    data['order_id'] = orderId;
    data['payment_status'] = paymentStatus;
    data['payment_method'] = paymentMethod;
    data['amount'] = amount;
    data['va_number'] = vaNumber;
    if (paymentInstructions != null) {
      data['payment_instructions'] = paymentInstructions!
          .map((v) => v.toJson())
          .toList();
    }
    data['expired_at'] = expiredAt;
    return data;
  }
}

class PaymentInstructions {
  List<String>? steps;
  String? title;

  PaymentInstructions({this.steps, this.title});

  PaymentInstructions.fromJson(Map<String, dynamic> json) {
    steps = json['steps'].cast<String>();
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['steps'] = steps;
    data['title'] = title;
    return data;
  }
}
