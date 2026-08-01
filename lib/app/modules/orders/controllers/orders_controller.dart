import 'package:get/get.dart';
import '../../../data/models/order_model.dart';
import '../../../data/repositories/order_repository.dart';
import '../../../data/supabase/supa_service.dart';

class OrdersController extends GetxController {
  final OrderRepository _repo = OrderRepository();

  final orders = <OrderModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadOrders();
  }

  Future<void> loadOrders() async {
    final userId = SupaService.currentUser?.id;
    if (userId == null) return;
    isLoading.value = true;
    try {
      orders.assignAll(await _repo.getMyOrders(userId));
    } catch (e) {
      Get.snackbar('Gagal memuat pesanan', '$e', snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
