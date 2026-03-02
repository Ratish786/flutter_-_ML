import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get.dart';
import 'dart:io';

class SellItemModel {
  final String id;
  final String title;
  final String category;
  final String description;
  final double price;
  final String condition;
  final List<String> images;
  final String sellerId;
  final DateTime createdAt;

  SellItemModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.price,
    required this.condition,
    required this.images,
    required this.sellerId,
    required this.createdAt,
  });

  // 🔹 Convert Model → Map (for Firebase)
  Map<String, dynamic> toMap() {
    return {
      "title": title,
      "category": category,
      "description": description,
      "price": price,
      "condition": condition,
      "images": images,
      "sellerId": sellerId,
      "createdAt": createdAt,
    };
  }

  // 🔹 Convert Firebase Map → Model
  factory SellItemModel.fromMap(String id, Map<String, dynamic> map) {
    return SellItemModel(
      id: id,
      title: map["title"] ?? "",
      category: map["category"] ?? "",
      description: map["description"] ?? "",
      price: (map["price"] as num).toDouble(),
      condition: map["condition"] ?? "",
      images: List<String>.from(map["images"] ?? []),
      sellerId: map["sellerId"] ?? "",
      createdAt: map["createdAt"].toDate(),
    );
  }
}

final List<String> dummyData = [
  "https://leaderbicycles.com/cdn/shop/products/Desktop-1_d6c1b121-6a9b-489d-8af4-6ab1a98b885d.jpg?v=1655808417",
  "https://www.herocycles.com/dw/image/v2/BGQH_PRD/on/demandware.static/-/Sites-cycles-master/default/dwf57e4c62/Products/Next/Black/4.png?sh=523&sfrm=png",
  "https://s.alicdn.com/@sc04/kf/H4114a86ae9b14b8db5d918267643343fP/cheap-smartphone-5-6-7-7plus-8-8Plus-X-XS-XS-Max-11-Pro-unlocked-original-mobile-phones.jpg_300x300.jpg",
  "https://tiimg.tistatic.com/fp/1/007/621/blue-power-blue-real-me-c-15-mobile-phone-with-4-gb-ram-64-gb-internal-memory-236.jpg",
  "https://i.pinimg.com/originals/cf/35/91/cf3591df9bfec3802311fbf497c6ba84.jpg",
  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRzwuNo8HsyQgmYdB47lG6jozFQ_IS-tp_-0w&s",
  "https://images.pexels.com/photos/17394011/pexels-photo-17394011.jpeg?cs=srgb&dl=pexels-jisso-heby-597210750-17394011.jpg&fm=jpg",
  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3Qkm_lp_jJZ6qdjumezHI6730dvagPpGxfQ&s",
  "https://rukminim2.flixcart.com/image/480/640/xif0q/watch/g/3/4/1-996-overfly-men-original-imah34ztmwwjrhhd.jpeg?q=90",
  "https://images-cdn.ubuy.co.in/675aff4a173f15487a51fe58-poedagar-luxury-automatic-mechanical.jpg",
  "https://static.helioswatchstore.com/media/catalog/product/c/e/ceciwgn0019503w_1_3.jpg",
  "https://i0.wp.com/www.smartprix.com/bytes/wp-content/uploads/2024/05/A-2024-05-21T185632.262.jpg?fit=1366%2C768&ssl=1",
];

class SellItemController extends GetxController {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();

  // Selection states
  RxString category = "Select Category".obs;
  RxString condition = "Brand New".obs;

  // Images
  //  RxList<File?> images = RxList<File?>([null, null, null]);

  // Loading
  RxBool isLoading = false.obs;
  RxList<SellItemModel> itemsList = <SellItemModel>[].obs;

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    super.onClose();
  }

 @override
  void onInit() {
    super.onInit();
    getData(); // auto load data
  }

 Future<void> getData() async {
    try {
      isLoading.value = true;

      final snapshot = await FirebaseFirestore.instance
          .collection("sell_items")
          .orderBy("createdAt", descending: true)
          .get();

      itemsList.value = snapshot.docs.map((doc) {
        return SellItemModel.fromMap(
          doc.id,
          doc.data(),
        );
      }).toList();
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }











  Future<void> sellData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

     if (titleController.text.trim().isEmpty ||
      descriptionController.text.trim().isEmpty ||
      priceController.text.trim().isEmpty ||
      category.value == "Select Category") {
    
    Get.snackbar(
      "Incomplete Details",
      "Please fill all details",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
    return; // ⛔ STOP HERE
  }

  final price = double.tryParse(priceController.text);
  if (price == null || price <= 0) {
    Get.snackbar(
      "Invalid Price",
      "Please enter a valid price",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
    return;
  }

    final now = DateTime.now();
    final selectedImages = dummyData.take(3).toList();

    final uid = user.uid;

    final item = SellItemModel(
      id: "",
      title: titleController.text,
      category: category.value,
      description: descriptionController.text,
      price: double.tryParse(priceController.text) ?? 0.0,
      condition: condition.value,
      images: selectedImages,
      sellerId: uid,
      createdAt: DateTime.now(),
    );

    await FirebaseFirestore.instance.collection("sell_items").add(item.toMap());
      Get.snackbar(
    "Success",
    "Item posted successfully",
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: Colors.green,
    colorText: Colors.white,
  );
  }
}
