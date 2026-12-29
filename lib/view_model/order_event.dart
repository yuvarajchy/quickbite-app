abstract class OrderEvent {
  const OrderEvent();
}

class AddOrderEvent extends OrderEvent {
  final List<Map<String, dynamic>> items;
  final String deliveryAddress;
  final String paymentMethod;
  final int total;

  const AddOrderEvent({
    required this.items,
    required this.deliveryAddress,
    required this.paymentMethod,
    required this.total,
  });
}
