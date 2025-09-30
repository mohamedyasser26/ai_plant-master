import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/componat.dart';
import '../../payment/page/payment_screen.dart';

class CartCubit extends Cubit<List<Map<String, dynamic>>> {
  CartCubit() : super([]);

  static CartCubit get(context) => BlocProvider.of(context);

  void fetchCartItems() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    FirebaseFirestore.instance
        .collection('carts')
        .doc(user.uid)
        .collection('items')
        .snapshots()
        .listen((snapshot) {
      final items = snapshot.docs.map((doc) {
        return {
          'id': doc.id,
          ...doc.data(),
        };
      }).toList();

      emit(items);
    });
  }

  void updateCartItemQuantity(String productId, int newQuantity) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final docRef = FirebaseFirestore.instance
        .collection('carts')
        .doc(user.uid)
        .collection('items')
        .doc(productId);

    if (newQuantity > 0) {
      docRef.update({'quantity': newQuantity});
    } else {
      docRef.delete();
    }
  }

  // Future<void> completePurchase() async {
  //   final user = FirebaseAuth.instance.currentUser;
  //   if (user == null) return;
  //
  //   final cartRef = FirebaseFirestore.instance
  //       .collection('carts')
  //       .doc(user.uid)
  //       .collection('items');
  //
  //   final snapshot = await cartRef.get();
  //
  //   if (snapshot.docs.isEmpty) {
  //     showToast(text: "العربة فارغة!", state: ToastStates.WARNING);
  //     return;
  //   }
  //
  //   double totalAmount = 0;
  //   List<Map<String, dynamic>> orderItems = [];
  //
  //   for (var doc in snapshot.docs) {
  //     var data = doc.data();
  //     totalAmount += (data['price'] ?? 0) * (data['quantity'] ?? 1);
  //     orderItems.add(data);
  //   }
  //
  //   await FirebaseFirestore.instance.collection('orders').add({
  //     'userId': user.uid,
  //     'items': orderItems,
  //     'total': totalAmount,
  //     'timestamp': FieldValue.serverTimestamp(),
  //   });
  //
  //   for (var doc in snapshot.docs) {
  //     await doc.reference.delete();
  //   }
  //   await clearCart();
  //
  //
  //   showToast(text: "تم إتمام الطلب بنجاح!", state: ToastStates.SUCCESS);
  // }


  Future<void> clearCart() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final cartRef = FirebaseFirestore.instance
        .collection('carts')
        .doc(user.uid)
        .collection('items');

    final snapshot = await cartRef.get();
    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }

    //showToast(text: "تم مسح العربة!", state: ToastStates.SUCCESS);
  }

  Future<void> addToCart( String productId, String name, double price, String image,BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final cartItemRef = FirebaseFirestore.instance
        .collection('carts')
        .doc(user.uid)
        .collection('items')
        .doc(productId);

    final docSnapshot = await cartItemRef.get();

    if (docSnapshot.exists) {
      // إذا كان العنصر موجودًا بالفعل، قم بزيادة الكمية
      await cartItemRef.update({
        'quantity': FieldValue.increment(1),
      });

      // إظهار رسالة نجاح
      showToast(text: "تمت زيادة الكمية في العربة ✅", state: ToastStates.SUCCESS);
    } else {
      // إذا كان العنصر غير موجود، أضفه لأول مرة
      await cartItemRef.set({
        'name': name,
        'price': price,
        'quantity': 1,
        'image': image,
      });
      fetchCartItems();

      // إظهار رسالة نجاح
      showToast(text: "تمت إضافة المنتج إلى العربة ✅", state: ToastStates.SUCCESS);
    }
  }


  Future<void> completePurchaseDone(
      BuildContext context, double total, List<Map<String, dynamic>> cartItems,
      {required String address, required String phone, required String paymentMethod}) async {

    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('يجب تسجيل الدخول أولاً!')));
      return;
    }

    String userId = user.uid;

    await FirebaseFirestore.instance.collection('orders').add({
      'userId': userId, // ✅ حفظ الطلب بناءً على المستخدم
      'totalPrice': total,
      'items': cartItems,
      'deliveryInfo': {  // ✅ بيانات التوصيل
        'address': address,
        'phone': phone,
        'paymentMethod': paymentMethod,
      },
      'status': 'معلق', // ✅ إضافة حالة الطلب عند إنشائه

      'timestamp': FieldValue.serverTimestamp(),
    });

    showToast(text: "تم إتمام الطلب بنجاح ✅", state: ToastStates.SUCCESS);
  }

  void showDeliveryForm(BuildContext context, double total, List<Map<String, dynamic>> cartItems) {
    TextEditingController addressController = TextEditingController();
    TextEditingController phoneController = TextEditingController();
    String paymentMethod = 'الدفع عند الاستلام';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('📦 تفاصيل التوصيل', style: GoogleFonts.cairo(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: addressController,
              decoration: InputDecoration(labelText: '🏠 العنوان'),
            ),
            TextField(
              controller: phoneController,
              decoration: InputDecoration(labelText: '📞 رقم الهاتف'),
              keyboardType: TextInputType.phone,
            ),
            DropdownButton<String>(
              value: paymentMethod,
              onChanged: (newValue) {
                paymentMethod = newValue!;
              },
              items: ['الدفع عند الاستلام', 'الدفع الإلكتروني'].map((method) {
                return DropdownMenuItem<String>(
                  value: method,
                  child: Text(method),
                );
              }).toList(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              if (addressController.text.isEmpty || phoneController.text.isEmpty) {
                showToast(text: "يرجى إدخال جميع البيانات!", state: ToastStates.WARNING);
                return;
              }

              // استدعاء الدالة بعد إدخال بيانات التوصيل
              CartCubit.get(context).completePurchaseDone(
                context,
                total,
                cartItems,
                address: addressController.text,
                phone: phoneController.text,
                paymentMethod: paymentMethod,
              );

              Navigator.pop(context);
            },
            child: Text('إتمام الطلب'),
          ),
        ],
      ),
    );
  }



}

