// // import 'package:flutter/material.dart';
// // import 'package:medical_delivery_app/view/scan/order_scan_screen.dart';

// // class OrderDeliveredModal extends StatelessWidget {
// //   const OrderDeliveredModal({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.grey[100],
// //       appBar: AppBar(
// //         backgroundColor: Colors.transparent,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
// //           onPressed: () => Navigator.pop(context),
// //         ),
// //         title: Container(
// //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// //           decoration: BoxDecoration(
// //             color: Colors.white,
// //             borderRadius: BorderRadius.circular(20),
// //             boxShadow: [
// //               BoxShadow(
// //                 color: Colors.black.withOpacity(0.1),
// //                 blurRadius: 8,
// //                 offset: const Offset(0, 2),
// //               ),
// //             ],
// //           ),
// //           child: const Text(
// //             'Drop Details!',
// //             style: TextStyle(
// //               color: Colors.black,
// //               fontSize: 16,
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),
// //         ),
// //         centerTitle: true,
// //       ),
// //       body: SingleChildScrollView(
// //         child: Column(
// //           children: [
// //             // Map area
// //             Container(
// //               height: 200,
// //               width: double.infinity,
// //               child: Image.asset(
// //                 'assets/mapimage.png',
// //                 fit: BoxFit.cover,
// //                 errorBuilder: (context, error, stackTrace) {
// //                   return Container(
// //                     color: Colors.grey[300],
// //                     child: const Center(
// //                       child: Icon(Icons.map, size: 50, color: Colors.grey),
// //                     ),
// //                   );
// //                 },
// //               ),
// //             ),

// //             // Main content
// //             Container(
// //               width: double.infinity,
// //               decoration: const BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius: BorderRadius.only(
// //                   topLeft: Radius.circular(20),
// //                   topRight: Radius.circular(20),
// //                 ),
// //               ),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   // Drop section
// //                   Container(
// //                     padding: const EdgeInsets.all(16),
// //                     child: Row(
// //                       children: [
// //                         Container(
// //                           padding: const EdgeInsets.symmetric(
// //                             horizontal: 12,
// //                             vertical: 8,
// //                           ),
// //                           decoration: BoxDecoration(
// //                             color: const Color(0xFF5931DD).withOpacity(0.1),
// //                             borderRadius: BorderRadius.circular(6),
// //                             border: Border.all(
// //                               color: const Color(0xFF5931DD).withOpacity(0.3),
// //                               width: 1,
// //                             ),
// //                           ),
// //                           child: Row(
// //                             mainAxisSize: MainAxisSize.min,
// //                             children: [
// //                               Icon(
// //                                 Icons.location_on_outlined,
// //                                 color: const Color(0xFF5931DD),
// //                                 size: 16,
// //                               ),
// //                               const SizedBox(width: 6),
// //                               const Text(
// //                                 'Drop',
// //                                 style: TextStyle(
// //                                   color: Color(0xFF5931DD),
// //                                   fontSize: 12,
// //                                   fontWeight: FontWeight.w600,
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   // Customer details
// //                   Padding(
// //                     padding: const EdgeInsets.symmetric(horizontal: 20),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         const Text(
// //                           'Manoj Kumar',
// //                           style: TextStyle(
// //                             fontSize: 18,
// //                             fontWeight: FontWeight.bold,
// //                             color: Colors.black,
// //                           ),
// //                         ),
// //                         const SizedBox(height: 4),
// //                         Text(
// //                           'Gandhi nagar, 7 nd street, 1-1-11, kakinada',
// //                           style: TextStyle(
// //                             fontSize: 14,
// //                             color: Colors.grey[600],
// //                           ),
// //                         ),
// //                         const SizedBox(height: 8),
// //                         Text(
// //                           'Order: 123456789',
// //                           style: TextStyle(
// //                             fontSize: 14,
// //                             color: Colors.grey[600],
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   const SizedBox(height: 20),

// //                   // How To Reach section
// //                   Padding(
// //                     padding: const EdgeInsets.symmetric(horizontal: 20),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Text(
// //                           'How To Reach:',
// //                           style: TextStyle(
// //                             fontSize: 16,
// //                             fontWeight: FontWeight.w600,
// //                             color: Colors.grey[700],
// //                           ),
// //                         ),
// //                         const SizedBox(height: 12),

// //                         // Action buttons
// //                         Row(
// //                           children: [
// //                             Expanded(
// //                               child: _buildActionButton(
// //                                 icon: Icons.call,
// //                                 label: 'Call',
// //                                 onTap: () {},
// //                               ),
// //                             ),
// //                             const SizedBox(width: 12),
// //                             Expanded(
// //                               child: _buildActionButton(
// //                                 icon: Icons.chat_bubble_outline,
// //                                 label: 'Chat',
// //                                 onTap: () {},
// //                               ),
// //                             ),
// //                             const SizedBox(width: 12),
// //                             Expanded(
// //                               child: _buildActionButton(
// //                                 icon: Icons.map_outlined,
// //                                 label: 'Map',
// //                                 onTap: () {},
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   const SizedBox(height: 20),

// //                   // Payment status
// //                   Padding(
// //                     padding: const EdgeInsets.symmetric(horizontal: 20),
// //                     child: Container(
// //                       padding: const EdgeInsets.symmetric(
// //                         horizontal: 16,
// //                         vertical: 12,
// //                       ),
// //                       decoration: BoxDecoration(
// //                         color: const Color(0xFFF0F9F0),
// //                         borderRadius: BorderRadius.circular(8),
// //                         border: Border.all(
// //                           color: const Color(0xFFE0F2E0),
// //                           width: 1,
// //                         ),
// //                       ),
// //                       child: Row(
// //                         children: [
// //                           Container(
// //                             width: 20,
// //                             height: 20,
// //                             decoration: const BoxDecoration(
// //                               color: Colors.green,
// //                               shape: BoxShape.circle,
// //                             ),
// //                             child: const Icon(
// //                               Icons.check,
// //                               color: Colors.white,
// //                               size: 14,
// //                             ),
// //                           ),
// //                           const SizedBox(width: 12),
// //                           const Text(
// //                             'Bill Paid Through Online',
// //                             style: TextStyle(
// //                               fontSize: 14,
// //                               fontWeight: FontWeight.w500,
// //                               color: Colors.black,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ),

// //                   const SizedBox(height: 20),

// //                   // Bill details
// //                   Container(
// //                     margin: const EdgeInsets.symmetric(horizontal: 20),
// //                     padding: const EdgeInsets.all(16),
// //                     decoration: BoxDecoration(
// //                       color: Colors.grey[50],
// //                       borderRadius: BorderRadius.circular(12),
// //                     ),
// //                     child: Column(
// //                       children: [
// //                         _buildBillRow('Total Items', '03'),
// //                         _buildBillRow('Sub Total', '₹225.00'),
// //                         _buildBillRow('Platform fee', '₹10.00'),
// //                         _buildBillRow('Delivery charge', '₹22.00'),
// //                         const Divider(height: 20),
// //                         _buildBillRow('Total Paid', '₹247.00', isTotal: true),
// //                       ],
// //                     ),
// //                   ),

// //                   const SizedBox(height: 20),

// //                   // Order Delivered Button
// //                   Container(
// //                     width: double.infinity,
// //                     margin: const EdgeInsets.all(20),
// //                     child: GestureDetector(
// //                       onTap: () {
// //                         Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderScanScreen()));
// //                         // Navigator.pop(context);
// //                         // ScaffoldMessenger.of(context).showSnackBar(
// //                         //   const SnackBar(
// //                         //     content: Text('Order Delivered Successfully!'),
// //                         //     backgroundColor: Color(0xFF5931DD),
// //                         //   ),
// //                         // );
// //                       },
// //                       child: Container(
// //                         padding: const EdgeInsets.all(4),
// //                         decoration: BoxDecoration(
// //                           color: const Color(0xFF5931DD),
// //                           borderRadius: BorderRadius.circular(35),
// //                         ),
// //                         child: Row(
// //                           children: [
// //                             Container(
// //                               padding: const EdgeInsets.symmetric(
// //                                 horizontal: 20,
// //                                 vertical: 16,
// //                               ),
// //                               decoration: BoxDecoration(
// //                                 color: Colors.white,
// //                                 borderRadius: BorderRadius.circular(30),
// //                               ),
// //                               child: const Icon(
// //                                 Icons.keyboard_double_arrow_right,
// //                                 color: Colors.deepPurple,
// //                                 size: 20,
// //                               ),
// //                             ),
// //                             const Expanded(
// //                               child: Center(
// //                                 child: Text(
// //                                   'Order Delivered',
// //                                   style: TextStyle(
// //                                     color: Colors.white,
// //                                     fontSize: 16,
// //                                     fontWeight: FontWeight.w600,
// //                                   ),
// //                                 ),
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildActionButton({
// //     required IconData icon,
// //     required String label,
// //     required VoidCallback onTap,
// //   }) {
// //     return GestureDetector(
// //       onTap: onTap,
// //       child: Container(
// //         padding: const EdgeInsets.symmetric(vertical: 12),
// //         decoration: BoxDecoration(
// //           border: Border.all(color: Colors.grey[300]!),
// //           borderRadius: BorderRadius.circular(8),
// //         ),
// //         child: Column(
// //           children: [
// //             Icon(icon, color: const Color(0xFF5931DD), size: 24),
// //             const SizedBox(height: 4),
// //             Text(
// //               label,
// //               style: const TextStyle(
// //                 fontSize: 12,
// //                 fontWeight: FontWeight.w500,
// //                 color: Colors.black,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildBillRow(String label, String amount, {bool isTotal = false}) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 4),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: [
// //           Text(
// //             label,
// //             style: TextStyle(
// //               fontSize: 14,
// //               color: isTotal ? Colors.black : Colors.grey[600],
// //               fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
// //             ),
// //           ),
// //           Text(
// //             amount,
// //             style: TextStyle(
// //               fontSize: 14,
// //               color: Colors.black,
// //               fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/providers/order_delivered_provider.dart';
// import 'package:medical_delivery_app/view/chat/chat_screen.dart';
// import 'package:medical_delivery_app/view/map/map_screen.dart';
// import 'package:provider/provider.dart';
// import 'package:medical_delivery_app/view/scan/order_scan_screen.dart';
// import 'package:medical_delivery_app/providers/accept_pickup_provider.dart';
// import 'package:medical_delivery_app/models/accepted_order_model.dart';
// import 'package:url_launcher/url_launcher.dart';

// class OrderDeliveredModal extends StatefulWidget {
//   final String? orderId;

//   const OrderDeliveredModal({super.key, this.orderId});

//   @override
//   State<OrderDeliveredModal> createState() => _OrderDeliveredModalState();
// }

// class _OrderDeliveredModalState extends State<OrderDeliveredModal> {
//   AcceptedOrder? currentOrder;
//   bool isUpdatingStatus = false;

//   @override
//   void initState() {
//     super.initState();
//     _loadOrderData();
//   }

//   // void _loadOrderData() {
//   //   if (widget.orderId != null) {
//   //     final provider = context.read<AcceptPickupProvider>();
//   //     currentOrder = provider.getOrderById(widget.orderId!);
//   //     setState(() {});
//   //   }
//   // }

//   // Add this debug code in your _loadOrderData() method
//   void _loadOrderData() {
//     if (widget.orderId != null) {
//       final provider = context.read<AcceptPickupProvider>();
//       currentOrder = provider.getOrderById(widget.orderId!);

//       // Debug: Print billing details
//       if (currentOrder != null) {
//         print('=== DEBUG BILLING DETAILS ===');
//         print('Total Items: ${currentOrder!.order.billingDetails.totalItems}');
//         print('Sub Total: ${currentOrder!.order.billingDetails.subTotal}');
//         print(
//           'Platform Fee: ${currentOrder!.order.billingDetails.platformFee}',
//         );
//         print(
//           'Delivery Charge: ${currentOrder!.order.billingDetails.deliveryCharge}',
//         );
//         print('Total Paid: ${currentOrder!.order.billingDetails.totalPaid}');
//         print('Order Total Amount: ${currentOrder!.order.totalAmount}');
//         print('============================');
//       } else {
//         print('Current order is null');
//       }

//       setState(() {});
//     }
//   }





//   Future<void> _openGoogleMaps(location) async {
//     try {

//       print('locaaaaaaaaaaaaaaaaaaaaaaaaaaaaation${location}');
//       if (location.cordinates.length >= 2) {
//         final double latitude = location.cordinates[1].toDouble();
//         final double longitude = location.cordinates[0].toDouble();

//         final String googleMapsUrl =
//             'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';

//         final String googleMapsAppUrl =
//             'google.navigation:q=$latitude,$longitude';

//         bool launched = false;

//         try {
//           launched = await launchUrl(
//             Uri.parse(googleMapsAppUrl),
//             mode: LaunchMode.externalApplication,
//           );
//         } catch (e) {
//           print('Could not launch Google Maps app: $e');
//         }

//         if (!launched) {
//           launched = await launchUrl(
//             Uri.parse(googleMapsUrl),
//             mode: LaunchMode.externalApplication,
//           );
//         }

//         if (!launched) {
//           _showErrorSnackbar(
//             'Could not open Google Maps. Please check if you have Google Maps installed.',
//           );
//         }
//       } else {
//         _showErrorSnackbar('Location coordinates are not available.');
//       }
//     } catch (e) {
//       _showErrorSnackbar('Failed to open Google Maps: $e');
//     }
//   }


//   void _showErrorSnackbar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.red,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         margin: EdgeInsets.all(16),
//       ),
//     );
//   }

//   Future<void> _handleOrderDelivered() async {
//     if (widget.orderId == null) return;

//     setState(() {
//       isUpdatingStatus = true;
//     });

//     try {
//       final provider = context.read<OrderDeliveredProvider>();
//       final success = await provider.deliverOrder(
//         // newStatus:'delivered' ,
//         orderId: widget.orderId.toString(),

//         // 'delivered',
//       );

//       if (success) {
//         if (mounted) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   OrderScanScreen(orderId: widget.orderId.toString()),
//             ),
//           );
//         }
//       } else {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(
//                 provider.message.isNotEmpty
//                     ? provider.message
//                     : 'Failed to update order status',
//               ),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
//         );
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           isUpdatingStatus = false;
//         });
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<AcceptPickupProvider>(
//       builder: (context, provider, child) {
//         // Update current order if it exists in provider
//         if (widget.orderId != null && currentOrder == null) {
//           currentOrder = provider.getOrderById(widget.orderId!);
//         }

//         return Scaffold(
//           backgroundColor: Colors.grey[100],
//           appBar: AppBar(
//             backgroundColor: Colors.transparent,
//             elevation: 0,
//             leading: IconButton(
//               icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
//               onPressed: () => Navigator.pop(context),
//             ),
//             title: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.1),
//                     blurRadius: 8,
//                     offset: const Offset(0, 2),
//                   ),
//                 ],
//               ),
//               child: const Text(
//                 'Drop Details!',
//                 style: TextStyle(
//                   color: Colors.black,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//             centerTitle: true,
//           ),
//           body: provider.isLoading
//               ? const Center(child: CircularProgressIndicator())
//               : SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       // Map area
//                       Container(
//                         height: 200,
//                         width: double.infinity,
//                         child: Image.asset(
//                           'assets/mapimage.png',
//                           fit: BoxFit.cover,
//                           errorBuilder: (context, error, stackTrace) {
//                             return Container(
//                               color: Colors.grey[300],
//                               child: const Center(
//                                 child: Icon(
//                                   Icons.map,
//                                   size: 50,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),

//                       // Main content
//                       Container(
//                         width: double.infinity,
//                         decoration: const BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.only(
//                             topLeft: Radius.circular(20),
//                             topRight: Radius.circular(20),
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Drop section
//                             Container(
//                               padding: const EdgeInsets.all(16),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 12,
//                                       vertical: 8,
//                                     ),
//                                     decoration: BoxDecoration(
//                                       color: const Color(
//                                         0xFF5931DD,
//                                       ).withOpacity(0.1),
//                                       borderRadius: BorderRadius.circular(6),
//                                       border: Border.all(
//                                         color: const Color(
//                                           0xFF5931DD,
//                                         ).withOpacity(0.3),
//                                         width: 1,
//                                       ),
//                                     ),
//                                     child: Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Icon(
//                                           Icons.location_on_outlined,
//                                           color: const Color(0xFF5931DD),
//                                           size: 16,
//                                         ),
//                                         const SizedBox(width: 6),
//                                         const Text(
//                                           'Drop',
//                                           style: TextStyle(
//                                             color: Color(0xFF5931DD),
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w600,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             // Customer details
//                             Padding(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     '${currentOrder?.order.userId.name}',
//                                     // currentOrder?.order.customerName ?? 'Manoj Kumar',
//                                     style: const TextStyle(
//                                       fontSize: 18,
//                                       fontWeight: FontWeight.bold,
//                                       color: Colors.black,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),

//                                   // Text(
//                                   //   '${currentOrder?.order.deliveryAddress.state}',
//                                   //   // currentOrder?.order.deliveryAddress ?? 'Gandhi nagar, 7 nd street, 1-1-11, kakinada',
//                                   //   style: TextStyle(
//                                   //     fontSize: 14,
//                                   //     color: Colors.grey[600],
//                                   //   ),
//                                   // ),
//                                   Text(
//                                     currentOrder!
//                                         .order
//                                         .deliveryAddress
//                                         .fullAddress,
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.grey[600],
//                                     ),
//                                   ),
//                                   const SizedBox(height: 8),
//                                   Text(
//                                     'Order: ${currentOrder?.order.id ?? '123456789'}',
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.grey[600],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             const SizedBox(height: 20),

//                             // How To Reach section
//                             Padding(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     'How To Reach:',
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w600,
//                                       color: Colors.grey[700],
//                                     ),
//                                   ),
//                                   const SizedBox(height: 12),

//                                   // Action buttons
//                                   Row(
//                                     children: [
//                                       Expanded(
//                                         child: _buildActionButton(
//                                           icon: Icons.call,
//                                           label: 'Call',
//                                           onTap: () {
//                                             _showHelpModal(context);
//                                             // Implement call functionality
//                                             // You can use url_launcher to make phone calls
//                                           },
//                                         ),
//                                       ),
//                                       const SizedBox(width: 12),
//                                       Expanded(
//                                         child: _buildActionButton(
//                                           icon: Icons.chat_bubble_outline,
//                                           label: 'Chat',
//                                           onTap: () {
//                                             Navigator.push(
//                                               context,
//                                               MaterialPageRoute(
//                                                 builder: (context) =>
//                                                     ChatScreen(),
//                                               ),
//                                             );
//                                             // Implement chat functionality
//                                           },
//                                         ),
//                                       ),
//                                       const SizedBox(width: 12),
//                                       Expanded(
//                                         child: _buildActionButton(
//                                           icon: Icons.map_outlined,
//                                           label: 'Map',
//                                           onTap: () {
//                                             _openGoogleMaps(currentOrder?.order.userId.location);
//                                             // Navigator.push(context, MaterialPageRoute(builder: (context)=>MapScreen()));
//                                             // Implement map navigation
//                                           },
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             const SizedBox(height: 20),

//                             // Payment status
//                             Padding(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                               ),
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 16,
//                                   vertical: 12,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFF0F9F0),
//                                   borderRadius: BorderRadius.circular(8),
//                                   border: Border.all(
//                                     color: const Color(0xFFE0F2E0),
//                                     width: 1,
//                                   ),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Container(
//                                       width: 20,
//                                       height: 20,
//                                       decoration: const BoxDecoration(
//                                         color: Colors.green,
//                                         shape: BoxShape.circle,
//                                       ),
//                                       child: const Icon(
//                                         Icons.check,
//                                         color: Colors.white,
//                                         size: 14,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 12),
//                                     Text(
//                                       'Bill Paid Through ${currentOrder?.order.paymentMethod ?? 'Online'}',
//                                       style: const TextStyle(
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.w500,
//                                         color: Colors.black,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),

//                             const SizedBox(height: 20),

//                             // Bill details
//                             // Container(
//                             //   margin: const EdgeInsets.symmetric(
//                             //     horizontal: 20,
//                             //   ),
//                             //   padding: const EdgeInsets.all(16),
//                             //   decoration: BoxDecoration(
//                             //     color: Colors.grey[50],
//                             //     borderRadius: BorderRadius.circular(12),
//                             //   ),
//                             //   child: Column(
//                             //     children: [
//                             //       // _buildBillRow('Total Items', '03'),
//                             //       // _buildBillRow('Sub Total', '₹225.00'),
//                             //       // _buildBillRow('Platform fee', '₹10.00'),
//                             //       // _buildBillRow('Delivery charge', '₹22.00'),
//                             //       // const Divider(height: 20),
//                             //       // _buildBillRow(
//                             //       //   'Total Paid',
//                             //       //   '₹247.00',
//                             //       //   isTotal: true,
//                             //       // ),
//                             //       _buildBillRow(
//                             //         'Total Items',
//                             //         currentOrder
//                             //                 ?.order
//                             //                 .billingDetails
//                             //                 .totalItems
//                             //                 ?.toString() ??
//                             //             '03',
//                             //       ),
//                             //       _buildBillRow(
//                             //         'Sub Total',
//                             //         '₹${currentOrder?.order.billingDetails.subTotal ?? '225.00'}',
//                             //       ),
//                             //       _buildBillRow(
//                             //         'Platform fee',
//                             //         '₹${currentOrder?.order.billingDetails.platformFee ?? '10.00'}',
//                             //       ),
//                             //       _buildBillRow(
//                             //         'Delivery charge',
//                             //         '₹${currentOrder?.order.billingDetails.deliveryCharge ?? '22.00'}',
//                             //       ),
//                             //       const Divider(height: 20),
//                             //       _buildBillRow(
//                             //         'Total Paid',
//                             //         '₹${currentOrder?.order.totalAmount?.toStringAsFixed(2) ?? '247.00'}',
//                             //         isTotal: true,
//                             //       ),
//                             //     ],
//                             //   ),
//                             // ),
//                             // Replace the bill details section in OrderDeliveredModal with this improved version

//                             // Bill details
//                             Container(
//                               margin: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                               ),
//                               padding: const EdgeInsets.all(16),
//                               decoration: BoxDecoration(
//                                 color: Colors.grey[50],
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: Column(
//                                 children: [
//                                   _buildBillRow(
//                                     'Total Items',
//                                     currentOrder
//                                             ?.order
//                                             .billingDetails
//                                             .totalItems
//                                             ?.toString() ??
//                                         '01',
//                                   ),
//                                   _buildBillRow(
//                                     'Sub Total',
//                                     currentOrder
//                                                 ?.order
//                                                 .billingDetails
//                                                 .subTotal
//                                                 ?.isNotEmpty ==
//                                             true
//                                         ? '₹${currentOrder!.order.billingDetails.subTotal}'
//                                         : '₹225.00',
//                                   ),
//                                   _buildBillRow(
//                                     'Platform fee',
//                                     currentOrder
//                                                 ?.order
//                                                 .billingDetails
//                                                 .platformFee
//                                                 ?.isNotEmpty ==
//                                             true
//                                         ? '₹${currentOrder!.order.billingDetails.platformFee}'
//                                         : '₹10',
//                                   ),
//                                   _buildBillRow(
//                                     'Delivery charge',
//                                     currentOrder
//                                                 ?.order
//                                                 .billingDetails
//                                                 .deliveryCharge
//                                                 ?.isNotEmpty ==
//                                             true
//                                         ? '₹${currentOrder!.order.billingDetails.deliveryCharge}'
//                                         : '₹25.00',
//                                   ),
//                                   const Divider(height: 20),
//                                   _buildBillRow(
//                                     'Total Paid',
//                                     currentOrder
//                                                 ?.order
//                                                 .billingDetails
//                                                 .totalPaid
//                                                 ?.isNotEmpty ==
//                                             true
//                                         ? '₹${currentOrder!.order.billingDetails.totalPaid}'
//                                         : '₹${currentOrder?.order.totalAmount?.toStringAsFixed(2) ?? '0.00'}',
//                                     isTotal: true,
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             const SizedBox(height: 20),

//                             // Order Delivered Button
//                             // Container(
//                             //   width: double.infinity,
//                             //   margin: const EdgeInsets.all(20),
//                             //   child: GestureDetector(
//                             //     onTap: isUpdatingStatus
//                             //         ? null
//                             //         : _handleOrderDelivered,
//                             //     child: Container(
//                             //       padding: const EdgeInsets.all(4),
//                             //       decoration: BoxDecoration(
//                             //         color: isUpdatingStatus
//                             //             ? Colors.grey
//                             //             : const Color(0xFF5931DD),
//                             //         borderRadius: BorderRadius.circular(35),
//                             //       ),
//                             //       child: Row(
//                             //         children: [
//                             //           Container(
//                             //             padding: const EdgeInsets.symmetric(
//                             //               horizontal: 20,
//                             //               vertical: 16,
//                             //             ),
//                             //             decoration: BoxDecoration(
//                             //               color: Colors.white,
//                             //               borderRadius: BorderRadius.circular(
//                             //                 30,
//                             //               ),
//                             //             ),
//                             //             child: isUpdatingStatus
//                             //                 ? const SizedBox(
//                             //                     width: 20,
//                             //                     height: 20,
//                             //                     child: CircularProgressIndicator(
//                             //                       strokeWidth: 2,
//                             //                       valueColor:
//                             //                           AlwaysStoppedAnimation<
//                             //                             Color
//                             //                           >(Colors.deepPurple),
//                             //                     ),
//                             //                   )
//                             //                 : const Icon(
//                             //                     Icons
//                             //                         .keyboard_double_arrow_right,
//                             //                     color: Colors.deepPurple,
//                             //                     size: 20,
//                             //                   ),
//                             //           ),
//                             //           Expanded(
//                             //             child: Center(
//                             //               child: Text(
//                             //                 isUpdatingStatus
//                             //                     ? 'Updating...'
//                             //                     : 'Order Delivered',
//                             //                 style: const TextStyle(
//                             //                   color: Colors.white,
//                             //                   fontSize: 16,
//                             //                   fontWeight: FontWeight.w600,
//                             //                 ),
//                             //               ),
//                             //             ),
//                             //           ),
//                             //         ],
//                             //       ),
//                             //     ),
//                             //   ),
//                             // ),

//                             Container(
//   width: double.infinity,
//   margin: const EdgeInsets.all(20),
//   child: Dismissible(
//     key: const ValueKey("orderDeliveredSwipe"),
//     direction: DismissDirection.startToEnd, // swipe left to right
//     confirmDismiss: (_) async {
//       if (!isUpdatingStatus) {
//         _handleOrderDelivered();
//       }
//       return false; // ✅ prevent removal from tree
//     },
//     background: Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFF5931DD),
//         borderRadius: BorderRadius.circular(35),
//       ),
//       alignment: Alignment.centerLeft,
//       padding: const EdgeInsets.only(left: 20),
//       child: const Icon(
//         Icons.keyboard_double_arrow_right,
//         color: Colors.white,
//         size: 28,
//       ),
//     ),
//     child: Container(
//       padding: const EdgeInsets.all(4),
//       decoration: BoxDecoration(
//         color: isUpdatingStatus ? Colors.grey : const Color(0xFF5931DD),
//         borderRadius: BorderRadius.circular(35),
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 20,
//               vertical: 16,
//             ),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(30),
//             ),
//             child: isUpdatingStatus
//                 ? const SizedBox(
//                     width: 20,
//                     height: 20,
//                     child: CircularProgressIndicator(
//                       strokeWidth: 2,
//                       valueColor: AlwaysStoppedAnimation<Color>(
//                         Colors.deepPurple,
//                       ),
//                     ),
//                   )
//                 : const Icon(
//                     Icons.keyboard_double_arrow_right,
//                     color: Colors.deepPurple,
//                     size: 20,
//                   ),
//           ),
//           Expanded(
//             child: Center(
//               child: Text(
//                 isUpdatingStatus ? 'Updating...' : 'Order Delivered',
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),
//   ),
// )

//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//         );
//       },
//     );
//   }

//   void _showHelpModal(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       backgroundColor: Colors.white,
//       builder: (BuildContext context) {
//         return Container(
//           padding: const EdgeInsets.all(0),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // Header with handle
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Container(
//                       width: 32,
//                       height: 4,
//                       decoration: BoxDecoration(
//                         color: Colors.grey[400],
//                         borderRadius: BorderRadius.circular(2),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               // Title
//               const Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 24),
//                 child: Text(
//                   'How can we help?',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//               Divider(),

//               const SizedBox(height: 24),

//               // Help Center option
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 16),
//                 child: ListTile(
//                   leading: Container(
//                     width: 40,
//                     height: 40,
//                     decoration: BoxDecoration(
//                       color: Colors.grey[100],
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.help_outline,
//                       color: Colors.black,
//                       size: 20,
//                     ),
//                   ),
//                   title: const Text(
//                     'Help Center',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.black,
//                     ),
//                   ),
//                   subtitle: Text(
//                     'Find answers to queries and raise ticket',
//                     style: TextStyle(fontSize: 13, color: Colors.grey[600]),
//                   ),
//                   onTap: () {
//                     Navigator.pop(context);
//                     // Add help center navigation logic here
//                   },
//                 ),
//               ),

//               Divider(),

//               // Divider
//               // Support tickets option
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 16),
//                 child: ListTile(
//                   leading: Container(
//                     width: 40,
//                     height: 40,
//                     decoration: BoxDecoration(
//                       color: Colors.grey[100],
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.headset_mic_outlined,
//                       color: Colors.black,
//                       size: 20,
//                     ),
//                   ),
//                   title: const Text(
//                     'Support tickets',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.black,
//                     ),
//                   ),
//                   subtitle: Text(
//                     'Check status of tickets raised',
//                     style: TextStyle(fontSize: 13, color: Colors.grey[600]),
//                   ),
//                   onTap: () {
//                     Navigator.pop(context);
//                     // Add support tickets navigation logic here
//                   },
//                 ),
//               ),

//               const SizedBox(height: 16),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildActionButton({
//     required IconData icon,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 12),
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.grey[300]!),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Column(
//           children: [
//             Icon(icon, color: const Color(0xFF5931DD), size: 24),
//             const SizedBox(height: 4),
//             Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildBillRow(String label, String amount, {bool isTotal = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 14,
//               color: isTotal ? Colors.black : Colors.grey[600],
//               fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//           Text(
//             amount,
//             style: TextStyle(
//               fontSize: 14,
//               color: Colors.black,
//               fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
















import 'package:flutter/material.dart';
import 'package:medical_delivery_app/providers/order_delivered_provider.dart';
import 'package:medical_delivery_app/view/chat/chat_screen.dart';
import 'package:medical_delivery_app/view/map/map_screen.dart';
import 'package:provider/provider.dart';
import 'package:medical_delivery_app/view/scan/order_scan_screen.dart';
import 'package:medical_delivery_app/providers/accept_pickup_provider.dart';
import 'package:medical_delivery_app/models/accepted_order_model.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderDeliveredModal extends StatefulWidget {
  final String? orderId;

  const OrderDeliveredModal({super.key, this.orderId});

  @override
  State<OrderDeliveredModal> createState() => _OrderDeliveredModalState();
}

class _OrderDeliveredModalState extends State<OrderDeliveredModal> {
  AcceptedOrder? currentOrder;
  bool isUpdatingStatus = false;

  @override
  void initState() {
    super.initState();
    _loadOrderData();
  }

  void _loadOrderData() {
    if (widget.orderId != null) {
      final provider = context.read<AcceptPickupProvider>();
      currentOrder = provider.getOrderById(widget.orderId!);

      // Debug: Print billing details
      if (currentOrder != null) {
        print('=== DEBUG BILLING DETAILS ===');
        print('Total Items: ${currentOrder!.order.billingDetails.totalItems}');
        print('Sub Total: ${currentOrder!.order.billingDetails.subTotal}');
        print('Platform Fee: ${currentOrder!.order.billingDetails.platformFee}');
        print('Delivery Charge: ${currentOrder!.order.billingDetails.deliveryCharge}');
        print('Total Paid: ${currentOrder!.order.billingDetails.totalPaid}');
        print('Order Total Amount: ${currentOrder!.order.totalAmount}');
        print('============================');
      } else {
        print('Current order is null');
      }

      setState(() {});
    }
  }

  Future<void> _openGoogleMaps(location) async {
    try {
      // Enhanced debugging for location object
      print('=== LOCATION DEBUG INFO ===');
      print('Location object type: ${location.runtimeType}');
      print('Location object: $location');
      
      // Try to access coordinates only (since we know other properties don't exist)
      try {
        if (location != null) {
          // Try both possible property names for coordinates
          var coords = location.coordinates ?? location.cordinates;
          print('Location coordinates: $coords');
          
          // Try to access other potential properties safely
          try { print('Location toString: ${location.toString()}'); } catch (_) {}
        }
      } catch (e) {
        print('Error accessing location properties: $e');
      }
      print('===========================');

      // Check for coordinates (handle both possible spellings)
      List<dynamic>? coords = location?.coordinates ?? location?.cordinates;
      
      if (coords != null && coords.length >= 2) {
        final double latitude = coords[1].toDouble();
        final double longitude = coords[0].toDouble();

        print('Extracted coordinates - Lat: $latitude, Lng: $longitude');

        final String googleMapsUrl =
            'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';

        final String googleMapsAppUrl =
            'google.navigation:q=$latitude,$longitude';

        bool launched = false;

        // Try different approaches for launching maps
        try {
          print('hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh');
          // First try the Google Maps app URL scheme
          if (await canLaunchUrl(Uri.parse(googleMapsAppUrl))) {
            launched = await launchUrl(
              Uri.parse(googleMapsAppUrl),
              mode: LaunchMode.externalApplication,
            );
            print('Launched Google Maps app successfully');
          }
        } catch (e) {
          print('Could not launch Google Maps app: $e');
        }

        // If app didn't launch, try web version
        if (!launched) {
          try {
            if (await canLaunchUrl(Uri.parse(googleMapsUrl))) {
              launched = await launchUrl(
                Uri.parse(googleMapsUrl),
                mode: LaunchMode.externalApplication,
              );
              print('Launched Google Maps web version successfully');
            }
          } catch (e) {
            print('Could not launch Google Maps web: $e');
          }
        }

        // Final fallback - try platform default
        if (!launched) {
          try {
            launched = await launchUrl(
              Uri.parse(googleMapsUrl),
              mode: LaunchMode.platformDefault,
            );
            print('Launched with platform default');
          } catch (e) {
            print('Platform default launch failed: $e');
          }
        }

        if (!launched) {
          _showErrorSnackbar(
            'Could not open Google Maps. Please check if you have Google Maps installed.',
          );
        }
      } else {
        print('Invalid coordinates: $coords');
        _showErrorSnackbar('Location coordinates are not available or invalid.');
      }
    } catch (e) {
      print('Failed to open Google Maps: $e');
      _showErrorSnackbar('Failed to open Google Maps: $e');
    }
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: EdgeInsets.all(16),
      ),
    );
  }

  Future<void> _handleOrderDelivered() async {
    if (widget.orderId == null) return;

    setState(() {
      isUpdatingStatus = true;
    });

    try {
      final provider = context.read<OrderDeliveredProvider>();
      final success = await provider.deliverOrder(
        orderId: widget.orderId.toString(),
      );

      if (success) {
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
              OrderScanScreen(
  orderId: widget.orderId.toString(),
  totalamount: provider.currentOrder?.totalAmount?.toString() ?? '0',
),

                  // OrderScanScreen(orderId: widget.orderId.toString(),totalamount: provider.currentOrder.totalAmount,),
            ),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                provider.message.isNotEmpty
                    ? provider.message
                    : 'Failed to update order status',
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isUpdatingStatus = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AcceptPickupProvider>(
      builder: (context, provider, child) {
        // Update current order if it exists in provider
        if (widget.orderId != null && currentOrder == null) {
          currentOrder = provider.getOrderById(widget.orderId!);
        }

        return Scaffold(
          backgroundColor: Colors.grey[100],
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
            title: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Text(
                'Drop Details!',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            centerTitle: true,
          ),
          body: provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      // Map area
                      Container(
                        height: 200,
                        width: double.infinity,
                        child: Image.asset(
                          'assets/mapimage.png',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: const Center(
                                child: Icon(
                                  Icons.map,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      // Main content
                      Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Drop section
                            Container(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF5931DD).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: const Color(0xFF5931DD).withOpacity(0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.location_on_outlined,
                                          color: const Color(0xFF5931DD),
                                          size: 16,
                                        ),
                                        const SizedBox(width: 6),
                                        const Text(
                                          'Drop',
                                          style: TextStyle(
                                            color: Color(0xFF5931DD),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Customer details
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${currentOrder?.order.userId.name ?? 'Customer Name'}',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    currentOrder?.order.deliveryAddress.fullAddress ?? 'Delivery Address',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Order: ${currentOrder?.order.id ?? '123456789'}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),

                            // How To Reach section
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'How To Reach:',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  const SizedBox(height: 12),

                                  // Action buttons
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _buildActionButton(
                                          icon: Icons.call,
                                          label: 'Call',
                                          onTap: () {
                                            _showHelpModal(context);
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: _buildActionButton(
                                          icon: Icons.chat_bubble_outline,
                                          label: 'Chat',
                                          onTap: () {
                                             Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ChatScreen(
                                            userId: currentOrder!.order.id ,
                                            chatPartnerName: currentOrder!.order.userId.name,
                                            riderId: currentOrder!.order.assignedRider,
                                            currentUserType: 'rider',
                                            
                                            // orderId: currentOrder!.order.id,
                                            // customerName: currentOrder!.order.userId.name,
                                          ),
                                        ),
                                      );
                                            // Navigator.push(
                                            //   context,
                                            //   MaterialPageRoute(
                                            //     builder: (context) => ChatScreen(),
                                            //   ),
                                            // );
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: _buildActionButton(
                                          icon: Icons.map_outlined,
                                          label: 'Map',
                                          onTap: () {
                                            _openGoogleMaps(currentOrder?.order.userId.location);
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Payment status
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF0F9F0),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: const Color(0xFFE0F2E0),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 20,
                                      height: 20,
                                      decoration: const BoxDecoration(
                                        color: Colors.green,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 14,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      'Bill Paid Through ${currentOrder?.order.paymentMethod ?? 'Online'}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Bill details
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 20),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                children: [
                                  // _buildBillRow(
                                  //   'Total Items',
                                  //   currentOrder?.order.billingDetails.totalItems?.toString() ?? '01',
                                  // ),
                                  // _buildBillRow(
                                  //   'Sub Total',
                                  //   currentOrder?.order.billingDetails.subTotal?.isNotEmpty == true
                                  //       ? '₹${currentOrder!.order.billingDetails.subTotal}'
                                  //       : '₹225.00',
                                  // ),
                                  // _buildBillRow(
                                  //   'Platform fee',
                                  //   currentOrder?.order.billingDetails.platformFee?.isNotEmpty == true
                                  //       ? '₹${currentOrder!.order.billingDetails.platformFee}'
                                  //       : '₹10',
                                  // ),
                                  // _buildBillRow(
                                  //   'Delivery charge',
                                  //   currentOrder?.order.billingDetails.deliveryCharge?.isNotEmpty == true
                                  //       ? '₹${currentOrder!.order.billingDetails.deliveryCharge}'
                                  //       : '₹25.00',
                                  // ),
                                  const Divider(height: 20),
                                  _buildBillRow(
                                    'Total Paid',
                                    currentOrder?.order.billingDetails.totalPaid?.isNotEmpty == true
                                        ? '₹${currentOrder!.order.billingDetails.totalPaid}'
                                        : '₹${currentOrder?.order.totalAmount?.toStringAsFixed(2) ?? '0.00'}',
                                    isTotal: true,
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Order Delivered Button with Swipe Gesture
                            Container(
                              width: double.infinity,
                              margin: const EdgeInsets.all(20),
                              child: Dismissible(
                                key: const ValueKey("orderDeliveredSwipe"),
                                direction: DismissDirection.startToEnd,
                                confirmDismiss: (_) async {
                                  if (!isUpdatingStatus) {
                                    _handleOrderDelivered();
                                  }
                                  return false; // Prevent removal from tree
                                },
                                background: Container(
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF5931DD),
                                    borderRadius: BorderRadius.circular(35),
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding: const EdgeInsets.only(left: 20),
                                  child: const Icon(
                                    Icons.keyboard_double_arrow_right,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: isUpdatingStatus ? Colors.grey : const Color(0xFF5931DD),
                                    borderRadius: BorderRadius.circular(35),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 20,
                                          vertical: 16,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(30),
                                        ),
                                        child: isUpdatingStatus
                                            ? const SizedBox(
                                                width: 20,
                                                height: 20,
                                                child: CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  valueColor: AlwaysStoppedAnimation<Color>(
                                                    Colors.deepPurple,
                                                  ),
                                                ),
                                              )
                                            : const Icon(
                                                Icons.keyboard_double_arrow_right,
                                                color: Colors.deepPurple,
                                                size: 20,
                                              ),
                                      ),
                                      Expanded(
                                        child: Center(
                                          child: Text(
                                            isUpdatingStatus ? 'Updating...' : 'Order Delivered',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }

  void _showHelpModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header with handle
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 32,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
              ),

              // Title
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'How can we help?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
              Divider(),

              const SizedBox(height: 24),

              // Help Center option
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.help_outline,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                  title: const Text(
                    'Help Center',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  subtitle: Text(
                    'Find answers to queries and raise ticket',
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    // Add help center navigation logic here
                  },
                ),
              ),

              Divider(),

              // Support tickets option
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.headset_mic_outlined,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                  title: const Text(
                    'Support tickets',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  subtitle: Text(
                    'Check status of tickets raised',
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    // Add support tickets navigation logic here
                  },
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF5931DD), size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBillRow(String label, String amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: isTotal ? Colors.black : Colors.grey[600],
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
