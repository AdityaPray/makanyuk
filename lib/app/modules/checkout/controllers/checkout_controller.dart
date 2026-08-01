import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart'; // Import package
import 'package:geocoding/geocoding.dart'; // Import package

import '../../../data/repositories/order_repository.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/supabase/supa_service.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../../routes/app_routes.dart';

class CheckoutController extends GetxController {
  final CartController cartController = Get.find<CartController>();
  final OrderRepository _orderRepo = OrderRepository();
  final ProfileRepository _profileRepo = ProfileRepository();

  final selectedPayment = 'E-Wallet (OVO, GoPay, dll)'.obs;
  final paymentMethods = const [
    'E-Wallet (OVO, GoPay, dll)',
    'Transfer Bank',
    'Cash on Delivery (COD)',
  ];

  final selectedDelivery = 0.obs;
  final deliveryOptions = const [
    {'name': 'Instan (Ojek Online)', 'eta': 'Estimasi 15-30 menit', 'price': 15000.0},
    {'name': 'Reguler', 'eta': 'Estimasi 45-60 menit', 'price': 10000.0},
  ];

  final address = ''.obs;
  final recipientName = ''.obs;
  final phone = ''.obs;
  final isPlacingOrder = false.obs;
  final isLoadingProfile = false.obs;
  
  // Tambahan Observable untuk koordinat map
  final lat = 0.0.obs;
  final lng = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    isLoadingProfile.value = true;
    try {
      final profile = await _profileRepo.getMyProfile();
      recipientName.value = profile.fullName.isEmpty ? profile.email : profile.fullName;
      phone.value = profile.phone;
      
      if (profile.address.isEmpty) {
        // Jika alamat kosong di database, otomatis cari lokasi saat ini
        await _getCurrentLocation();
      } else {
        address.value = profile.address;
      }
    } catch (_) {
      recipientName.value = 'Pelanggan MakanYuk';
      // Jika gagal load profil, coba ambil lokasi saat ini juga
      await _getCurrentLocation();
    } finally {
      isLoadingProfile.value = false;
    }
  }

  // --- FUNGSI BARU UNTUK AMBIL LOKASI SAAT INI ---
  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        address.value = 'GPS tidak aktif — ketuk "Ubah" untuk mengisi';
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          address.value = 'Izin lokasi ditolak — ketuk "Ubah" untuk mengisi';
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        address.value = 'Izin lokasi ditolak permanen — ketuk "Ubah" untuk mengisi';
        return;
      }

      // Ambil titik koordinat
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      lat.value = position.latitude;
      lng.value = position.longitude;

      // Konversi koordinat menjadi nama jalan/alamat lengkap
      List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude, position.longitude);
          
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        // Format alamat sesuai kebutuhan (Jalan, Kecamatan, Kota)
        String currentAddress = '${place.street}, ${place.subLocality}, ${place.locality}, ${place.subAdministrativeArea}';
        
        // Cek agar tidak ada double koma jika ada data yang null
        address.value = currentAddress.replaceAll(', ,', ',').trim(); 
      }
    } catch (e) {
      address.value = 'Gagal memuat lokasi otomatis — ketuk "Ubah" untuk mengisi';
    }
  }
  
  // ... (lanjutkan copy paste kodemu yang lama dari sini ke bawah)

  double get deliveryPrice => deliveryOptions[selectedDelivery.value]['price'] as double;

  double get total => cartController.subtotal + deliveryPrice + CartController.biayaLayanan;

  void selectPayment(String method) => selectedPayment.value = method;
  void selectDelivery(int index) => selectedDelivery.value = index;

  /// Dipanggil dari dialog "Ubah" alamat pengiriman.
  Future<void> updateAddress(String newAddress, String newPhone) async {
    if (newAddress.trim().isEmpty) return;
    address.value = newAddress.trim();
    phone.value = newPhone.trim();
    try {
      await _profileRepo.updateMyProfile(address: newAddress.trim(), phone: newPhone.trim());
    } catch (_) {
      // Simpan lokal tetap jalan walau update profil gagal (mis. offline).
    }
  }

  Future<void> placeOrder() async {
    if (cartController.items.isEmpty) return;
    if (address.value.trim().isEmpty || address.value.startsWith('Alamat belum diatur')) {
      Get.snackbar(
        'Alamat belum diisi',
        'Lengkapi alamat pengiriman terlebih dahulu.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    isPlacingOrder.value = true;
    try {
      final userId = SupaService.currentUser!.id;
      final itemsPayload = cartController.items
          .map((item) => {
                'product_id': item.product.id,
                'product_name': item.product.name,
                'price': item.product.price,
                'quantity': item.quantity,
                'note': item.note,
                'subtotal': item.subtotal,
              })
          .toList();

      await _orderRepo.createOrder(
        userId: userId,
        deliveryAddress: address.value,
        deliveryMethod: deliveryOptions[selectedDelivery.value]['name'] as String,
        deliveryPrice: deliveryPrice,
        serviceFee: CartController.biayaLayanan,
        subtotal: cartController.subtotal,
        total: total,
        paymentMethod: selectedPayment.value,
        items: itemsPayload,
      );

      cartController.clearCart();
      Get.snackbar(
        'Pesanan berhasil dibuat!',
        'Pesananmu sedang diproses dan akan segera diantar.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      );
      Get.offAllNamed(Routes.nav);
    } catch (e) {
      Get.snackbar(
        'Gagal membuat pesanan',
        '$e',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isPlacingOrder.value = false;
    }
  }
}
