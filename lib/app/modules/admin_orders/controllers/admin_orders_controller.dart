import 'package:get/get.dart';
import '../../../data/models/order_model.dart';
import '../../../data/repositories/order_repository.dart';

class AdminOrdersController extends GetxController {
  final OrderRepository _repo = OrderRepository();

  final orders = <OrderModel>[].obs;
  final isLoading = false.obs;
  final filterStatus = 'Semua'.obs;

  final statusOptions = const [
    'Semua',
    'pending',
    'diproses',
    'dikirim',
    'selesai',
    'dibatalkan',
  ];

  @override
  void onInit() {
    super.onInit();
    loadOrders();
  }

  List<OrderModel> get filteredOrders {
    if (filterStatus.value == 'Semua') return orders;
    return orders.where((o) => o.status == filterStatus.value).toList();
  }

  Future<void> loadOrders() async {
    isLoading.value = true;
    try {
      orders.assignAll(await _repo.getAllOrders());
    } catch (e) {
      Get.snackbar('Gagal memuat pesanan', '$e', snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateStatus(String orderId, String status) async {
    try {
      await _repo.updateStatus(orderId, status);
      await loadOrders();
    } catch (e) {
      Get.snackbar('Gagal mengubah status', '$e', snackPosition: SnackPosition.BOTTOM);
    }
  }
}
