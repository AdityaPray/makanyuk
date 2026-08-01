class OrderItemModel {
  final String id;
  final String? productId;
  final String productName;
  final double price;
  final int quantity;
  final String note;
  final double subtotal;

  const OrderItemModel({
    required this.id,
    this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    this.note = '',
    required this.subtotal,
  });

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      id: map['id'] as String,
      productId: map['product_id'] as String?,
      productName: map['product_name'] as String? ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0,
      quantity: (map['quantity'] as num?)?.toInt() ?? 1,
      note: map['note'] as String? ?? '',
      subtotal: (map['subtotal'] as num?)?.toDouble() ?? 0,
    );
  }
}

class OrderModel {
  final String id;
  final String userId;
  final String status;
  final String deliveryAddress;
  final String deliveryMethod;
  final double deliveryPrice;
  final double serviceFee;
  final double subtotal;
  final double total;
  final String paymentMethod;
  final DateTime createdAt;
  final List<OrderItemModel> items;
  final String? customerName;

  const OrderModel({
    required this.id,
    required this.userId,
    required this.status,
    required this.deliveryAddress,
    required this.deliveryMethod,
    required this.deliveryPrice,
    required this.serviceFee,
    required this.subtotal,
    required this.total,
    required this.paymentMethod,
    required this.createdAt,
    this.items = const [],
    this.customerName,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    final rawItems = map['order_items'] as List<dynamic>? ?? [];
    return OrderModel(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      status: map['status'] as String? ?? 'pending',
      deliveryAddress: map['delivery_address'] as String? ?? '',
      deliveryMethod: map['delivery_method'] as String? ?? '',
      deliveryPrice: (map['delivery_price'] as num?)?.toDouble() ?? 0,
      serviceFee: (map['service_fee'] as num?)?.toDouble() ?? 0,
      subtotal: (map['subtotal'] as num?)?.toDouble() ?? 0,
      total: (map['total'] as num?)?.toDouble() ?? 0,
      paymentMethod: map['payment_method'] as String? ?? '',
      createdAt: DateTime.tryParse(map['created_at'] as String? ?? '') ?? DateTime.now(),
      items: rawItems
          .map((e) => OrderItemModel.fromMap(e as Map<String, dynamic>))
          .toList(),
      customerName: (map['profiles'] is Map)
          ? map['profiles']['full_name'] as String?
          : null,
    );
  }
}
