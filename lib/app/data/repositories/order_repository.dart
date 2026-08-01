import '../models/order_model.dart';
import '../supabase/supa_service.dart';

class OrderRepository {
  final _orders = SupaService.client.from('orders');
  final _orderItems = SupaService.client.from('order_items');

  /// Buat pesanan baru + item-itemnya (dipanggil dari layar Checkout).
  Future<String> createOrder({
    required String userId,
    required String deliveryAddress,
    required String deliveryMethod,
    required double deliveryPrice,
    required double serviceFee,
    required double subtotal,
    required double total,
    required String paymentMethod,
    required List<Map<String, dynamic>> items,
  }) async {
    final orderRow = await _orders
        .insert({
          'user_id': userId,
          'status': 'pending',
          'delivery_address': deliveryAddress,
          'delivery_method': deliveryMethod,
          'delivery_price': deliveryPrice,
          'service_fee': serviceFee,
          'subtotal': subtotal,
          'total': total,
          'payment_method': paymentMethod,
        })
        .select()
        .single();

    final orderId = orderRow['id'] as String;

    final itemRows = items
        .map((item) => {...item, 'order_id': orderId})
        .toList();
    await _orderItems.insert(itemRows);

    return orderId;
  }

  /// Riwayat pesanan milik user yang sedang login.
  Future<List<OrderModel>> getMyOrders(String userId) async {
    final data = await _orders
        .select('*, order_items(*)')
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return (data as List)
        .map((e) => OrderModel.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  /// Semua pesanan (dipakai Admin Panel), lengkap dengan nama customer.
  Future<List<OrderModel>> getAllOrders() async {
    final data = await _orders
        .select('*, order_items(*), profiles(full_name)')
        .order('created_at', ascending: false);
    return (data as List)
        .map((e) => OrderModel.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> updateStatus(String orderId, String status) async {
    await _orders.update({'status': status}).eq('id', orderId);
  }
}
