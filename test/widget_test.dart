import 'package:flutter_test/flutter_test.dart';
import 'package:quickbite_app/pages/order_history_data.dart';
import 'package:quickbite_app/view_model/order_event.dart';
import 'package:quickbite_app/view_model/order_viewmodel.dart';

void main() {
  setUp(() {
    OrderHistoryData.orders.clear();
  });

  test('OrderViewmodel adds an order successfully', () async {
    final orderViewmodel = OrderViewmodel();

    orderViewmodel.add(
      const AddOrderEvent(
        items: [
          {'name': 'Chicken Momo', 'price': 150, 'quantity': 1},
        ],
        deliveryAddress: 'Koteshwor',
        paymentMethod: 'Cash on Delivery',
        total: 150,
      ),
    );

    await Future<void>.delayed(Duration.zero);

    expect(orderViewmodel.state.orders.length, 1);
    expect(orderViewmodel.state.orders.first['deliveryAddress'], 'Koteshwor');
    expect(orderViewmodel.state.orders.first['total'], 150);

    await orderViewmodel.close();
  });
}
