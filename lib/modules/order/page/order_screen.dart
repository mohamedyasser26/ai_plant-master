import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';

class OrdersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return Scaffold(
        // appBar: AppBar(title: Text('📋 طلباتي', style: GoogleFonts.cairo())),
        body: Center(
            child: Text('يجب تسجيل الدخول لرؤية الطلبات!',
                style: GoogleFonts.cairo(fontSize: 18))),
      );
    }

    String userId = user.uid;

    return Scaffold(
      // appBar: AppBar(
      //   title: Text('📋 طلباتي', style: GoogleFonts.cairo()),
      //   backgroundColor: Colors.green[700],
      // ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('userId', isEqualTo: userId)
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
                child: Text('📭 لا يوجد طلبات حتى الآن!',
                    style: GoogleFonts.cairo(fontSize: 18)));
          }
          var orders = snapshot.data!.docs;

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              var order = orders[index];
              var items = order['items'] as List<dynamic>;
              String status = order['status'] ?? 'معلق';
              Map<String, dynamic> deliveryInfo = order['deliveryInfo'] ?? {};
              String address = deliveryInfo['address'] ?? 'غير متوفر';
              String phone = deliveryInfo['phone'] ?? 'غير متوفر';

              Color getStatusColor(String status) {
                switch (status) {
                  case 'معلق':
                    return Colors.orange;
                  case 'قيد التجهيز':
                    return Colors.blue;
                  case 'تم الشحن':
                    return Colors.purple;
                  case 'تم التوصيل':
                    return Colors.green;
                  default:
                    return Colors.grey;
                }
              }

              double _calculateTotal(List<dynamic> items) {
                double total = 0;
                for (var item in items) {
                  double price = (item['price'] is int)
                      ? (item['price'] as int).toDouble()
                      : (item['price'] as double);
                  int quantity = item['quantity'] as int;
                  total += price * quantity;
                }
                return total;
              }

              return Card(
                shadowColor: Colors.black,
                margin: EdgeInsets.all(10),
                elevation: 5,
                child: ExpansionTile(
                  title: Text(
                    'order_number'.tr(namedArgs: {"order_id": order.id}),
                    style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'total_price'.tr(namedArgs: {"total_price": _calculateTotal(items).toString()}),
                        style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'address'.tr(namedArgs: {"address": address}),
                        style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'phone_number'.tr(namedArgs: {"phone": phone}),
                        style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Text(
                            'order_status'.tr(),
                            style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: getStatusColor(status).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              status.tr(),
                              style: GoogleFonts.cairo(
                                fontWeight: FontWeight.bold,
                                color: getStatusColor(status),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  children: items.map((item) {
                    return ListTile(

                      leading: item['image'] != null && item['image'].toString().startsWith('assets/')
                          ? Image.asset(
                        item['image'],
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      )
                          : Image.network(
                        item['image'] ?? '',
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Icon(Icons.error, color: Colors.red),
                      ),
                      title: Text(
                        item['name'],
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black),
                      ),
                      trailing: Text(
                        item['quantity'].toString(),
                        style: TextStyle(color: Colors.black), // 👈 اجعل اللون أسود
                      ),
                      subtitle: Text(
                        'price'.tr(
                          namedArgs: {
                            "price": (item['price'] ?? '').toString(),
                            "quantity": (item['quantity'] ?? '').toString(),
                          },
                        ),
                        style: TextStyle(color: Colors.black), // 👈 اجعل اللون أسود
                      ),
                    );
                  }).toList(),

                ),

              );
            },
          );
        },
      ),
    );
  }
}
