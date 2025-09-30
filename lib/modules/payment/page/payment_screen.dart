import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/componat.dart';
import '../../cart/manger/cart_cubit.dart';
import '../../layout/layout_screen.dart';
import '../../order/page/order_screen.dart';

class FakeVisaPaymentScreen extends StatefulWidget {

  List<Map<String, dynamic>>? cartItems;
  double? totalPrice ;


  FakeVisaPaymentScreen({this.cartItems, this.totalPrice});
  @override
  _FakeVisaPaymentScreenState createState() => _FakeVisaPaymentScreenState();
}

class _FakeVisaPaymentScreenState extends State<FakeVisaPaymentScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryDateController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  String paymentMethod = 'فيزا'; // ✅ تأكيد أن الدفع بالفيزا

  void showDeliveryForm(BuildContext context, double total, List<Map<String, dynamic>> cartItems) {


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

              // ✅ حفظ الطلب بعد إدخال بيانات التوصيل
              CartCubit.get(context).completePurchaseDone(
                context,
                total,
                cartItems,
                address: addressController.text,
                phone: phoneController.text,
                paymentMethod: paymentMethod,
              );

              // ✅ عرض رسالة نجاح الدفع
              showPaymentSuccessDialog(context);
            },
            child: Text('إتمام الطلب'),
          ),
        ],
      ),
    );
  }

  // void showDeliveryForm(BuildContext context, double total, List<Map<String, dynamic>> cartItems) {
  //   TextEditingController addressController = TextEditingController();
  //   TextEditingController phoneController = TextEditingController();
  //   String paymentMethod = 'الدفع عند الاستلام';
  //
  //   showDialog(
  //     context: context,
  //     builder: (context) => AlertDialog(
  //       title: Text('📦 تفاصيل التوصيل', style: GoogleFonts.cairo(fontWeight: FontWeight.bold)),
  //       content: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           TextField(
  //             controller: addressController,
  //             decoration: InputDecoration(labelText: '🏠 العنوان'),
  //           ),
  //           TextField(
  //             controller: phoneController,
  //             decoration: InputDecoration(labelText: '📞 رقم الهاتف'),
  //             keyboardType: TextInputType.phone,
  //           ),
  //           DropdownButton<String>(
  //             value: paymentMethod,
  //             onChanged: (newValue) {
  //               paymentMethod = newValue!;
  //             },
  //             items: ['الدفع عند الاستلام', 'الدفع الإلكتروني'].map((method) {
  //               return DropdownMenuItem<String>(
  //                 value: method,
  //                 child: Text(method),
  //               );
  //             }).toList(),
  //           ),
  //         ],
  //       ),
  //       actions: [
  //         TextButton(
  //           onPressed: () {
  //             Navigator.pop(context);
  //           },
  //           child: Text('إلغاء'),
  //         ),
  //         TextButton(
  //           onPressed: () {
  //             if (addressController.text.isEmpty || phoneController.text.isEmpty) {
  //               showToast(text: "يرجى إدخال جميع البيانات!", state: ToastStates.WARNING);
  //               return;
  //             }
  //
  //             // استدعاء الدالة بعد إدخال بيانات التوصيل
  //             CartCubit.get(context).completePurchaseDone(
  //               context,
  //               total,
  //               cartItems,
  //               address: addressController.text,
  //               phone: phoneController.text,
  //               paymentMethod: paymentMethod,
  //             );
  //
  //             Navigator.pop(context);
  //           },
  //           child: Text('إتمام الطلب'),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  void _submitPayment() {
    if (_formKey.currentState!.validate()) {
      // فتح نافذة إدخال بيانات التوصيل
      showDeliveryForm(context, widget.totalPrice ?? 0, widget.cartItems ?? []);

      // بعد إتمام الدفع ومسح السلة، إعادة تحميل العناصر
      Future.delayed(Duration(seconds: 2), () { // تأخير بسيط للتأكد من اكتمال العملية
        CartCubit.get(context).clearCart(); // مسح سلة التسوق
        CartCubit.get(context).fetchCartItems(); // إعادة تحميل العناصر
      });
    }
  }


  void showPaymentSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('✅ الدفع ناجح!', style: GoogleFonts.cairo(fontWeight: FontWeight.bold)),
        content: Text('تم الدفع بنجاح وسيتم تجهيز طلبك.', style: GoogleFonts.cairo()),
        actions: [
          TextButton(
            onPressed: () {
              CartCubit.get(context).clearCart(); // مسح سلة التسوق
              CartCubit.get(context).fetchCartItems(); // إعادة تحميل البيانات
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LayoutScreen()),
                    (route) => false,
              );
            },
            child: Text('القائمة الرئيسية'),
          ),
        ],
      ),
    );
  }


  // void _submitPayment() {
  //   if (_formKey.currentState!.validate()) {
  //     showDialog(
  //       context: context,
  //       builder: (context) => AlertDialog(
  //         title: Text('تم الحفظ ✅', style: GoogleFonts.cairo(fontWeight: FontWeight.bold)),
  //         content: Text('تم حفظ بيانات البطاقة بنجاح!', style: GoogleFonts.cairo()),
  //         actions: [
  //           TextButton(
  //             onPressed: () {
  //               CartCubit.get(context).completePurchaseDone(
  //                 context,
  //                 widget.totalPrice??0 ,
  //                 widget.cartItems??[],
  //                 paymentMethod: 'فيزا',
  //                 address: _cardHolderController.text,
  //                 phone: _cardNumberController.text,
  //               );
  //               Navigator.push(context, MaterialPageRoute(builder: (context) => LayoutScreen()));
  //               CartCubit.get(context).clearCart();
  //               CartCubit.get(context).fetchCartItems();
  //
  //
  //
  //             },
  //             child: Text(' القائمه الرئيسيه', style: GoogleFonts.cairo()),
  //           ),
  //         ],
  //       ),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text('💳 إدخال بيانات الفيزا'),
      //   backgroundColor: Colors.green[700],
      //   leading: IconButton(
      //     icon: Icon(Icons.arrow_back_ios_outlined,color: Colors.white,),
      //     onPressed: () {
      //       Navigator.pop(context);
      //     },
      //   ),
      // ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // اسم صاحب البطاقة
                TextFormField(
                  controller: _cardHolderController,
                  decoration: InputDecoration(
                    labelText: 'اسم صاحب البطاقة',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  validator: (value) => value!.isEmpty ? 'يجب إدخال الاسم' : null,
                ),
                SizedBox(height: 15),
            
                // رقم البطاقة
                TextFormField(
                  controller: _cardNumberController,
                  decoration: InputDecoration(
                    labelText: 'رقم البطاقة',
                    hintText: '1234 5678 9012 3456',
                    prefixIcon: Icon(Icons.credit_card),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(16), // 16 رقم + 3 مسافات
                    CardNumberInputFormatter(), // تنسيق رقم البطاقة
                  ],
                  validator: (value) => value!.replaceAll(' ', '').length != 16 ? 'يجب أن يكون 16 رقمًا' : null,
                ),
                SizedBox(height: 15),
            
                Row(
                  children: [
                    // تاريخ الانتهاء
                    Expanded(
                      child: TextFormField(
                        controller: _expiryDateController,
                        decoration: InputDecoration(
                          labelText: 'تاريخ الانتهاء',
                          hintText: 'MM/YY',
                          prefixIcon: Icon(Icons.date_range),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(5), // MM/YY
                          ExpiryDateInputFormatter(), // تنسيق التاريخ
                        ],
                        validator: (value) => value!.length != 5 ? 'يجب إدخال تاريخ صحيح' : null,
                      ),
                    ),
                    SizedBox(width: 10),
            
                    // CVV
                    Expanded(
                      child: TextFormField(
                        controller: _cvvController,
                        decoration: InputDecoration(
                          labelText: 'CVV',
                          hintText: '123',
                          prefixIcon: Icon(Icons.lock),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(3), // الحد الأقصى 3 أرقام
                        ],
                        validator: (value) => value!.length != 3 ? 'يجب أن يكون 3 أرقام' : null,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
            
                // زر تأكيد الدفع
                ElevatedButton(
                  onPressed: _submitPayment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[700],
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Center(
                    child: Text(
                      'حفظ البطاقة ✅',
                      style: GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ✅ **تنسيق رقم البطاقة: إضافة مسافة بعد كل 4 أرقام**
class CardNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), ''); // إزالة أي شيء غير الأرقام
    String formattedText = '';

    for (int i = 0; i < digitsOnly.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formattedText += ' ';
      }
      formattedText += digitsOnly[i];
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}

/// ✅ **تنسيق تاريخ الانتهاء: إضافة `/` بعد شهر من رقم واحد أو بعد `11` أو `12`**
class ExpiryDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), ''); // إزالة أي شيء غير الأرقام
    String formattedText = '';

    if (digitsOnly.isNotEmpty) {
      formattedText += digitsOnly[0];
    }
    if (digitsOnly.length >= 2) {
      String month = digitsOnly.substring(0, 2);
      int monthInt = int.tryParse(month) ?? 0;

      if (monthInt > 12) {
        month = '12'; // تصحيح القيم الأكبر من 12 إلى 12
      } else if (monthInt == 0) {
        month = '01'; // تجنب القيم غير الصالحة مثل 00
      }

      formattedText = month + '/'; // إضافة "/"
    }
    if (digitsOnly.length >= 3) {
      String year = digitsOnly.substring(2, digitsOnly.length.clamp(2, 4));

      if (year.isNotEmpty && year[0] != '2') {
        year = '2' + (year.length > 1 ? year[1] : ''); // يجب أن تبدأ السنة بـ 2
      }

      formattedText += year;
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}


