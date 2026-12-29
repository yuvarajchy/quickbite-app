class OrderHistoryData {
  static final List<Map<String, dynamic>> orders = [];

  static void addOrder({
    required List<Map<String, dynamic>> items,
    required String deliveryAddress,
    required String paymentMethod,
    required int total,
  }) {
    orders.insert(0, {
      'items': items.map((item) => Map<String, dynamic>.from(item)).toList(),
      'deliveryAddress': deliveryAddress,
      'paymentMethod': paymentMethod,
      'total': total,
      'status': 'Order Placed',
      'date': DateTime.now(),
    });
  }
}
