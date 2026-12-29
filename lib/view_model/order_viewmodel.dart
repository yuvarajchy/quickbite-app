import 'package:flutter_bloc/flutter_bloc.dart';

import '../pages/order_history_data.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderViewmodel extends Bloc<OrderEvent, OrderState> {
  OrderViewmodel() : super(const OrderState()) {
    on<AddOrderEvent>(_onAddOrder);
  }

  void _onAddOrder(AddOrderEvent event, Emitter<OrderState> emit) {
    OrderHistoryData.addOrder(
      items: event.items,
      deliveryAddress: event.deliveryAddress,
      paymentMethod: event.paymentMethod,
      total: event.total,
    );

    emit(
      state.copyWith(
        orders: List<Map<String, dynamic>>.from(OrderHistoryData.orders),
      ),
    );
  }
}
