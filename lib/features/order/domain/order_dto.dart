class OrderDto {
  final String paymentStatus;
  final String paymentMethod;
  final double amount;

  OrderDto({
    required this.paymentStatus,
    required this.paymentMethod,
    required this.amount,
  });

  Map<String, dynamic> toJson() => {
    "payment_status": paymentStatus,
    "payment_method": paymentMethod,
    "amount": amount,
  };

  factory OrderDto.fromJson(Map<String, dynamic> data) => OrderDto(
    paymentStatus: data["payment_status"],
    paymentMethod: data["payment_method"],
    amount: data["amount"],
  );
}
