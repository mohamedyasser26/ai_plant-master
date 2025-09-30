import 'package:ai/core/componat.dart';
import 'package:ai/modules/login/manger/login_cubit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../layout/layout_screen.dart';
import '../../order/page/order_screen.dart';
import '../../payment/page/payment_screen.dart';
import '../manger/cart_cubit.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    CartCubit.get(context).fetchCartItems();

    return Scaffold(
      appBar: AppBar(
        elevation: 5,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () => navigateAndFinish(context, LayoutScreen()),
        ),
        title: Text('cart'.tr()),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).iconTheme.color,
      ),
      body: BlocBuilder<CartCubit, List<Map<String, dynamic>>>(
        builder: (context, cartItems) {
          if (cartItems.isEmpty) {
            return Center(
              child: Text(
                'empty_cart'.tr(),
                style: GoogleFonts.cairo(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            );
          }

          double totalPrice =
              cartItems.fold(0, (sum, item) => sum + (item['price'] as double));

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartItems[index];
                    final productId = item['id'];
                    final quantity = item['quantity'];

                    return Card(
                      elevation: 3,
                      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: ListTile(
                        leading: item['image'] != null && item['image'] != ''
                            ? Image.asset(
                                item['image'],
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                width: 50,
                                height: 50,
                                color: Colors.grey[300],
                                child: Icon(Icons.image_not_supported,
                                    color: Colors.grey),
                              ),
                        title: Text(
                          item['name'],
                          style: GoogleFonts.cairo(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          '${'price'.tr()}: ${(item['price'] * quantity).toStringAsFixed(2)} EGP',
                          style: GoogleFonts.cairo(
                              fontSize: 14, color: Colors.grey[700]),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(Icons.remove, color: Colors.red),
                              onPressed: quantity > 1
                                  ? () => CartCubit.get(context)
                                      .updateCartItemQuantity(
                                          productId, quantity - 1)
                                  : null,
                            ),
                            Text('$quantity',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            IconButton(
                              icon: Icon(Icons.add, color: Colors.green),
                              onPressed: () => CartCubit.get(context)
                                  .updateCartItemQuantity(
                                      productId, quantity + 1),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () => CartCubit.get(context)
                                  .updateCartItemQuantity(productId, 0),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    BlocBuilder<CartCubit, List<Map<String, dynamic>>>(
                      builder: (context, cartItems) {
                        double totalPrice = cartItems.fold(
                            0.0,
                            (sum, item) =>
                                sum + (item['price'] * item['quantity']));
                        return Text(
                          '${'total'.tr()}: ${totalPrice.toStringAsFixed(2)} EGP',
                          style: GoogleFonts.cairo(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green[800]),
                        );
                      },
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                          builder: (context) => Container(
                            padding: EdgeInsets.all(16),
                            height: MediaQuery.of(context).size.height * 0.8,
                            child: FakeVisaPaymentScreen(
                              cartItems: cartItems,
                              totalPrice: totalPrice,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        padding:
                            EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(
                        'complete_purchase'.tr(),
                        style: GoogleFonts.cairo(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
