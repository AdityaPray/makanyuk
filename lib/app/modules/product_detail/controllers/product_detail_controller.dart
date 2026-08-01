import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../cart/controllers/cart_controller.dart';

class ProductDetailController extends GetxController {
  late final ProductModel product;
  final quantity = 1.obs;
  final note = ''.obs;
  final spicyLevel = 2.obs;
  final spicyLevels = const [1, 2, 3, 4];
  final isFavorite = false.obs;

  void toggleFavorite() => isFavorite.value = !isFavorite.value;

  final CartController cartController = Get.find<CartController>();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    // Halaman ini selalu dibuka lewat Get.toNamed(..., arguments: product),
    // jadi arguments seharusnya selalu ada. Fallback kosong hanya untuk
    // mencegah crash kalau ada cara lain membuka halaman ini secara tidak sengaja.
    product = args is ProductModel
        ? args
        : const ProductModel(
            id: '',
            name: 'Menu tidak ditemukan',
            description: '',
            price: 0,
            imageUrl: '',
            rating: 0,
            reviewCount: 0,
          );
    isFavorite.value = product.isFavorite;
  }

  double get totalPrice => product.price * quantity.value;

  void selectSpicyLevel(int level) => spicyLevel.value = level;

  void increment() => quantity.value++;

  void decrement() {
    if (quantity.value > 1) quantity.value--;
  }

  void addToCart() {
    cartController.addProduct(product, quantity: quantity.value, note: note.value);
    Get.back();
  }
}
