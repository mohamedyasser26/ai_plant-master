import 'package:ai/modules/cart/page/cart_screen.dart';
import 'package:ai/modules/login/manger/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/componat.dart';
import '../../../core/const.dart';
import '../../../core/utils/network.dart';
import '../../../core/utils/preferenc_utils.dart';
import '../../cart/manger/cart_cubit.dart';
import '../layout_screen.dart';

// class TreesListPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // appBar: AppBar(
//       //   leading: BlocBuilder<CartCubit, List<Map<String, dynamic>>>(
//       //     builder: (context, cartCount) {
//       //       return Stack(
//       //         children: [
//       //           IconButton(
//       //             onPressed: () {
//       //               Navigator.push(
//       //                 context,
//       //                 MaterialPageRoute(builder: (context) => CartScreen()),
//       //               );
//       //             },
//       //             icon: Icon(Icons.shopping_cart, size: 28,color: Colors.white,),
//       //           ),
//       //           if (cartCount.isNotEmpty)
//       //             Positioned(
//       //               right: 8,
//       //               top: 8,
//       //               child: Container(
//       //                 padding: EdgeInsets.all(3),
//       //                 decoration: BoxDecoration(
//       //                   color: Colors.red,
//       //                   shape: BoxShape.circle,
//       //                 ),
//       //                 child: Text(
//       //                   '${cartCount.length}', // ✅ الحل هنا
//       //                   style: TextStyle(
//       //                     color: Colors.white,
//       //                     fontSize: 12,
//       //                     fontWeight: FontWeight.bold,
//       //                   ),
//       //                 ),
//       //               ),
//       //             ),
//       //         ],
//       //       );
//       //     },
//       //   ),
//       //   // actions: [
//       //   //   IconButton(
//       //   //     icon: Icon(Icons.logout,color: Colors.white,),
//       //   //     onPressed: () {
//       //   //       signOut(context);
//       //   //     },
//       //   //   ),
//       //   // ],
//       //   title: Text(
//       //     'قائمة الأشجار 🌿',
//       //     style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
//       //   ),
//       //   centerTitle: true,
//       //   backgroundColor: Colors.green[700],
//       // ),
//       body: FutureBuilder<List<dynamic>>(
//         future: fetchTrees(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(child: Text('حدث خطأ: ${snapshot.error}'));
//           } else {
//             final trees = snapshot.data!;
//             return Padding(
//               padding: const EdgeInsets.all(10.0),
//               child: GridView.builder(
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 10,
//                   mainAxisSpacing: 10,
//                   childAspectRatio: 0.7,
//                 ),
//                 itemCount: trees.length,
//                 itemBuilder: (context, index) {
//                   final tree = trees[index];
//
//                   return GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => TreeDetailsPage(tree: tree),
//                         ),
//                       );
//                     },
//                     child: Card(
//                       elevation: 4,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Expanded(
//                             child: Hero(
//                               tag: tree['image_url'] ?? '',
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.vertical(
//                                     top: Radius.circular(12)),
//                                 child: tree['image_url'] != null
//                                     ? Image.network(
//                                         tree['image_url'],
//                                         fit: BoxFit.cover,
//                                         width: double.infinity,
//                                         height: 150,
//                                       )
//                                     : Container(
//                                         height: 150,
//                                         color: Colors.grey[300],
//                                         child: Icon(Icons.image_not_supported,
//                                             size: 50, color: Colors.grey),
//                                       ),
//                               ),
//                             ),
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Column(
//                               children: [
//                                 Text(
//                                   tree['common_name'] ?? 'اسم غير متوفر',
//                                   style: GoogleFonts.cairo(
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 16),
//                                   textAlign: TextAlign.center,
//                                 ),
//                                 SizedBox(height: 4),
//                                 Text(
//                                   tree['scientific_name'] ?? '',
//                                   style: GoogleFonts.cairo(
//                                       fontSize: 14, color: Colors.grey[700]),
//                                   textAlign: TextAlign.center,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             );
//           }
//         },
//       ),
//     );
//   }
// }
//
// class TreeDetailsPage extends StatefulWidget {
//   final Map<String, dynamic> tree;
//
//   TreeDetailsPage({required this.tree});
//
//   @override
//   _TreeDetailsPageState createState() => _TreeDetailsPageState();
// }
//
// class _TreeDetailsPageState extends State<TreeDetailsPage> {
//   bool isLoading = false; // ✅ لتتبع تحميل الزر
//   bool isAddedToCart = false; // ✅ لتحديد إن كانت الشجرة مضافة للسلة
//
//   @override
//   void initState() {
//     super.initState();
//     checkIfAddedToCart();
//   }
//
//   void checkIfAddedToCart() {
//     final cart = CartCubit.get(context).state;
//     setState(() {
//       isAddedToCart =
//           cart.any((item) => item['id'] == widget.tree['id'].toString());
//     });
//   }
//
//   void _addToCart() async {
//     setState(() {
//       isLoading = true;
//     });
//
//     await CartCubit.get(context).addToCart(
//       widget.tree['id'].toString(),
//       widget.tree['common_name'] ?? 'اسم غير متوفر',
//       double.tryParse(
//             ((widget.tree['bibliography']?.split(":").length ?? 0) > 1)
//                 ? widget.tree['bibliography'].split(":")[1].split(" ")[1]
//                 : '0',
//           ) ??
//           0.0,
//       widget.tree['image_url'] ?? '',
//       context,
//     );
//
//     setState(() {
//       isLoading = false;
//       isAddedToCart = true; // ✅ تحديث الحالة بعد الإضافة
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading:  IconButton(
//           icon: Icon(Icons.arrow_back_ios_outlined,color: Colors.white,),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         iconTheme: IconThemeData(color: Colors.black),
//         title: Text(
//           widget.tree['common_name'] ?? 'تفاصيل الشجرة',
//           style: GoogleFonts.cairo(fontWeight: FontWeight.bold,color: Colors.white),
//         ),
//         backgroundColor: Colors.green[700],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Hero(
//               tag: widget.tree['image_url'] ?? '',
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: widget.tree['image_url'] != null
//                     ? Image.network(
//                         widget.tree['image_url'],
//                         width: double.infinity,
//                         height: 250,
//                         fit: BoxFit.cover,
//                       )
//                     : Container(
//                         height: 250,
//                         color: Colors.grey[300],
//                         child: Icon(Icons.image_not_supported,
//                             size: 100, color: Colors.grey),
//                       ),
//               ),
//             ),
//             SizedBox(height: 16),
//             Text(
//               widget.tree['common_name'] ?? 'اسم غير متوفر',
//               style:
//                   GoogleFonts.cairo(fontWeight: FontWeight.bold, fontSize: 22),
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 8),
//             Text(
//               widget.tree['scientific_name'] ?? '',
//               style: GoogleFonts.cairo(fontSize: 18, color: Colors.grey[700]),
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 16),
//             Text(
//               'السعر: ${(widget.tree['bibliography']?.split(":").length ?? 0) > 1 ? widget.tree['bibliography'].split(":")[1].split(" ")[1] : 'غير متوفر'} \$',
//               style: GoogleFonts.cairo(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.green[800]),
//             ),
//             SizedBox(height: 16),
//             Spacer(),
//             isAddedToCart
//                 ? ElevatedButton(
//                     onPressed: null,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.grey,
//                       padding:
//                           EdgeInsets.symmetric(horizontal: 32, vertical: 12),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8)),
//                     ),
//                     child: Text(
//                       'تمت الإضافة ✅',
//                       style: GoogleFonts.cairo(
//                           fontSize: 18, fontWeight: FontWeight.bold),
//                     ),
//                   )
//                 : ElevatedButton(
//                     onPressed: isLoading ? null : _addToCart,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green[700],
//                       padding:
//                           EdgeInsets.symmetric(horizontal: 32, vertical: 12),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8)),
//                     ),
//                     child: isLoading
//                         ? CircularProgressIndicator(color: Colors.white)
//                         : Text(
//                             'إضافة إلى السلة 🛒',
//                             style: GoogleFonts.cairo(
//                                 fontSize: 18, fontWeight: FontWeight.bold),
//                           ),
//                   ),
//           ],
//         ),
//       ),
//     );
//   }
// }


class TreesListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: fetchTrees(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('حدث خطأ: ${snapshot.error}'));
          } else {
            final trees = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.all(10.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.7,
                ),
                itemCount: trees.length,
                itemBuilder: (context, index) {
                  final tree = trees[index];

                  final image = tree['Image'] ?? '';
                  final name = (tree['Name'] ?? 'اسم غير متوفر').toString().split('\r\n')[0];
                  final scientific = tree['Scintific name'] ?? '';

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TreeDetailsPage(tree: tree),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Hero(
                              tag: image,
                              child: ClipRRect(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(12)),
                                child: Image.asset(
                                  image,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text(
                                  name,
                                  style: GoogleFonts.cairo(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  scientific,
                                  style: GoogleFonts.cairo(
                                      fontSize: 14, color: Colors.grey[700]),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}


class TreeDetailsPage extends StatefulWidget {
  final Map<String, dynamic> tree;

  TreeDetailsPage({required this.tree});

  @override
  _TreeDetailsPageState createState() => _TreeDetailsPageState();
}

class _TreeDetailsPageState extends State<TreeDetailsPage> {
  bool isLoading = false;
  bool isAddedToCart = false;

  @override
  void initState() {
    super.initState();
    checkIfAddedToCart();
  }

  void checkIfAddedToCart() {
    final cart = CartCubit.get(context).state;
    setState(() {
      isAddedToCart = cart.any(
            (item) => item['id'] == widget.tree['Name'],
      );
    });
  }

  void _addToCart() async {
    setState(() {
      isLoading = true;
    });

    await CartCubit.get(context).addToCart(
      widget.tree['Name'] ?? 'بدون اسم',
      widget.tree['Name']?.toString().split('\r\n')[0] ?? 'اسم غير متوفر',
      double.tryParse(widget.tree['Price (depending on size)']?.toString() ?? '0') ?? 0.0,
      widget.tree['Image'] ?? '',
      context,
    );

    setState(() {
      isLoading = false;
      isAddedToCart = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final name = widget.tree['Name']?.toString().split('\r\n')[0] ?? 'اسم غير متوفر';
    final scientificName = widget.tree['Scintific name'] ?? '';
    final imagePath = widget.tree['Image'] ?? '';
    final price = widget.tree['Price (depending on size)'] ?? 'غير متوفر';
    final irrigation = widget.tree['Irrigation rates'] ?? 'غير متوفر';
    final temperature = widget.tree['Optimal temperature for growth'] ?? 'غير متوفر';

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_outlined, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          name,
          style: GoogleFonts.cairo(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.green[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Hero(
              tag: imagePath,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  imagePath,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              name,
              style: GoogleFonts.cairo(fontWeight: FontWeight.bold, fontSize: 22),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              scientificName,
              style: GoogleFonts.cairo(fontSize: 18, color: Colors.grey[700]),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Text(
              'السعر: $price جنيه',
              style: GoogleFonts.cairo(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800]),
            ),
            SizedBox(height: 16),
            Text(
              'معدل الري: $irrigation',
              style: GoogleFonts.cairo(fontSize: 16, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'درجة الحرارة المثالية للنمو: $temperature',
              style: GoogleFonts.cairo(fontSize: 16, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            Spacer(),
            isAddedToCart
                ? ElevatedButton(
              onPressed: null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(
                'تمت الإضافة ✅',
                style: GoogleFonts.cairo(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
                : ElevatedButton(
              onPressed: isLoading ? null : _addToCart,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: isLoading
                  ? CircularProgressIndicator(color: Colors.white)
                  : Text(
                'إضافة إلى السلة 🛒',
                style: GoogleFonts.cairo(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
