// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/models/order_model.dart';
// import 'package:medical_delivery_app/providers/accept_pickup_provider.dart';
// import 'package:medical_delivery_app/view/home/navbar_screen.dart';
// import 'package:provider/provider.dart';
// import 'package:medical_delivery_app/providers/new_order_provider.dart';
// import 'package:medical_delivery_app/widget/confirm_order_modal.dart';

// class OrderModal extends StatefulWidget {
//   final String orderId;
//   final VoidCallback? onOrderAccepted;
//   final VoidCallback? onOrderRejected;

//   const OrderModal({
//     super.key,
//     required this.orderId,
//     this.onOrderAccepted,
//     this.onOrderRejected,
//   });

//   @override
//   State<OrderModal> createState() => _OrderModalState();
// }

// class _OrderModalState extends State<OrderModal> {
//   bool _isAccepting = false;
//   bool _isRejecting = false;

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<NewOrderProvider>(
//       builder: (context, provider, child) {
//         final order = provider.getOrderById(widget.orderId);

//         if (order == null) {
//           return Container(
//             height: 300,
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(20),
//                 topRight: Radius.circular(20),
//               ),
//             ),
//             child: const Center(
//               child: Text('Order not found', style: TextStyle(fontSize: 16)),
//             ),
//           );
//         }

//         return Container(
//           height: MediaQuery.of(context).size.height * 0.85,
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(20),
//               topRight: Radius.circular(20),
//             ),
//           ),
//           child: Column(
//             children: [
//               // Handle bar
//               Container(
//                 margin: const EdgeInsets.only(top: 8),
//                 width: 40,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),

//               // Header with Reject button
//               if (order.assignedRiderStatus == "Assigned")
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       GestureDetector(
//                         onTap: _isRejecting
//                             ? null
//                             : () {
//                                 widget.onOrderRejected?.call();
//                                 _handleRejectOrder(context, provider, order.id);
//                               },
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 8,
//                           ),
//                           decoration: BoxDecoration(
//                             border: Border.all(
//                               color: _isRejecting ? Colors.grey : Colors.red,
//                             ),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: _isRejecting
//                               ? const SizedBox(
//                                   width: 16,
//                                   height: 16,
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                     valueColor: AlwaysStoppedAnimation<Color>(
//                                       Colors.red,
//                                     ),
//                                   ),
//                                 )
//                               : const Text(
//                                   'Reject',
//                                   style: TextStyle(
//                                     color: Colors.red,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 24.0),
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 20),

//                       // Order status badge
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 20,
//                           vertical: 10,
//                         ),
//                         decoration: BoxDecoration(
//                           border: Border.all(color: Colors.grey[400]!),
//                           borderRadius: BorderRadius.circular(25),
//                         ),
//                         child: Text(
//                           order.assignedRiderStatus == 'Assigned'
//                               ? 'New Order!'
//                               : order.assignedRiderStatus,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 30),

//                       // Estimated Earning
//                       const Text(
//                         'ESTIMATED EARNING',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey,
//                           fontWeight: FontWeight.w500,
//                           letterSpacing: 1,
//                         ),
//                       ),

//                       const SizedBox(height: 8),

//                       Text(
//                         '₹${order.totalAmount.toStringAsFixed(0)}',
//                         style: const TextStyle(
//                           fontSize: 36,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),

//                       const Divider(),
//                       const SizedBox(height: 20),

//                       // Distance info
//                       // Text(
//                       //   'Pickup ${order.formattedPickupDistance} | Drop ${order.dropTime}',
//                       //   style: const TextStyle(fontSize: 14, color: Colors.grey),
//                       // ),
//                       const SizedBox(height: 30),

//                       // Order details card
//                       Container(
//                         padding: const EdgeInsets.all(16),
//                         decoration: BoxDecoration(
//                           color: Colors.grey[50],
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: const Color.fromARGB(255, 117, 117, 117),
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Order info
//                             Row(
//                               children: [
//                                 Container(
//                                   width: 8,
//                                   height: 8,
//                                   decoration: const BoxDecoration(
//                                     color: Colors.deepPurple,
//                                     shape: BoxShape.circle,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 12),
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       'Order #${order.id.substring(0, 8)}',
//                                       style: const TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                     Text(
//                                       _formatDateTime(order.createdAt),
//                                       style: const TextStyle(
//                                         fontSize: 12,
//                                         color: Colors.grey,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),

//                             const SizedBox(height: 16),

//                             // Delivery location info
//                             Row(
//                               children: [
//                                 Container(
//                                   width: 8,
//                                   height: 8,
//                                   decoration: BoxDecoration(
//                                     color: Colors.grey[400],
//                                     shape: BoxShape.circle,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 12),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         order.deliveryAddress.street,
//                                         style: const TextStyle(
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                         maxLines: 2,
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),

//                       const SizedBox(height: 20),

//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Pickup',
//                               style: TextStyle(
//                                 color: Colors.black,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       // Notes section (if available)
//                       if (order.notes?.isNotEmpty == true) ...[
//                         const SizedBox(height: 20),
//                         Align(
//                           alignment: Alignment.centerLeft,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 'Special Instructions',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               Text(
//                                 order.notes!,
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey,
//                                   height: 1.4,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],

//                       const Spacer(),

//                       // Accept Order button
//                       if (order.assignedRiderStatus == 'Assigned')
//                         Container(
//                           width: double.infinity,
//                           margin: const EdgeInsets.only(bottom: 20),
//                           child: Dismissible(
//                             key: const ValueKey("acceptOrderSwipe"),
//                             direction: DismissDirection
//                                 .startToEnd, // swipe left to right
//                             confirmDismiss: (_) async {
//                               if (!_isAccepting) {
//                                 widget.onOrderAccepted?.call();

//                                 await _handleAcceptOrder(context, provider, order);
//                               }
//                               return false; // ✅ prevent actual removal from tree
//                             },
//                             background: Container(
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFF5931DD),
//                                 borderRadius: BorderRadius.circular(35),
//                               ),
//                               alignment: Alignment.centerLeft,
//                               padding: const EdgeInsets.only(left: 20),
//                               child: const Icon(
//                                 Icons.keyboard_double_arrow_right,
//                                 color: Colors.white,
//                                 size: 28,
//                               ),
//                             ),
//                             child: Container(
//                               padding: const EdgeInsets.all(4),
//                               decoration: BoxDecoration(
//                                 color: _isAccepting
//                                     ? Colors.grey
//                                     : const Color(0xFF5931DD),
//                                 borderRadius: BorderRadius.circular(35),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 20,
//                                       vertical: 16,
//                                     ),
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.circular(30),
//                                     ),
//                                     child: _isAccepting
//                                         ? const SizedBox(
//                                             width: 20,
//                                             height: 20,
//                                             child: CircularProgressIndicator(
//                                               strokeWidth: 2,
//                                               valueColor:
//                                                   AlwaysStoppedAnimation<Color>(
//                                                     Colors.deepPurple,
//                                                   ),
//                                             ),
//                                           )
//                                         : const Icon(
//                                             Icons.keyboard_double_arrow_right,
//                                             color: Colors.deepPurple,
//                                             size: 20,
//                                           ),
//                                   ),
//                                   Expanded(
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         vertical: 14,
//                                       ),
//                                       child: Center(
//                                         child: Text(
//                                           _isAccepting
//                                               ? 'Accepting...'
//                                               : 'Accept Order',
//                                           style: const TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 16,
//                                             fontWeight: FontWeight.w600,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),

//                       // Show current status if not pending
//                       if (order.assignedRiderStatus != 'Assigned')
//                         GestureDetector(
//                           onTap: () {
//                             print("jjjjjjjjjjjjjjjjjjjjjjjjjjj${order.status}");
//                             if (order.status == 'Accepted' && order.assignedRiderStatus == 'Accepted') {
//                               showModalBottomSheet(
//                                 context: context,
//                                 backgroundColor: Colors.transparent,
//                                 isScrollControlled: true,
//                                 builder: (context) =>
//                                     ConfirmOrderModal(orderId: order.id),
//                               );
//                             } else if (order.status == 'Rejected') {
//                               Navigator.pushReplacement(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => NavbarScreen(),
//                                 ),
//                               );
//                             }
//                           },
//                           child: Container(
//                             width: double.infinity,
//                             margin: const EdgeInsets.only(bottom: 30),
//                             padding: const EdgeInsets.all(16),
//                             decoration: BoxDecoration(
//                               color: _getStatusColor(order.status),
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: Center(
//                               child: Text(
//                                 'Order Status: ${order.status}',
//                                 style: const TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Future<void> _handleAcceptOrder(
//     BuildContext context,
//     NewOrderProvider provider,
//     Order order,
//   ) async {
//     setState(() {
//       _isAccepting = true;
//     });

//     try {
//       final success = await provider.updateOrderStatus(order.id, 'Accepted');

//       if (success) {
//         if (mounted) {
//           //    final acceptPickupProvider = Provider.of<AcceptPickupProvider>(context, listen: false);
//           // await acceptPickupProvider.refreshData();
//           // Close the modal
//           Navigator.of(context).pop();

//           // Show confirmation modal or navigate to order tracking
//           showModalBottomSheet(
//             context: context,
//             backgroundColor: Colors.transparent,
//             isScrollControlled: true,
//             builder: (context) => ConfirmOrderModal(orderId: order.id),
//           );

//           // Show success message
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(provider.updateMessage),
//               backgroundColor: Colors.green,
//             ),
//           );
//         }
//       } else {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(
//                 provider.updateMessage.isEmpty
//                     ? 'Failed to accept order'
//                     : provider.updateMessage,
//               ),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isAccepting = false;
//         });
//       }
//     }
//   }

//   Future<void> _handleRejectOrder(
//     BuildContext context,
//     NewOrderProvider provider,
//     String orderId,
//   ) async {
//     setState(() {
//       _isRejecting = true;
//     });

//     try {
//       final success = await provider.updateOrderStatus(orderId, 'Rejected');

//       if (success) {
//         if (mounted) {
//           // Close the modal
//           Navigator.of(context).pop();
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => NavbarScreen()),
//           );

//           // Show success message
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(provider.updateMessage),
//               backgroundColor: Colors.orange,
//             ),
//           );
//         }
//       } else {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(
//                 provider.updateMessage.isEmpty
//                     ? 'Failed to reject order'
//                     : provider.updateMessage,
//               ),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isRejecting = false;
//         });
//       }
//     }
//   }

//   String _formatDateTime(DateTime dateTime) {
//     final now = DateTime.now();
//     final difference = now.difference(dateTime);

//     if (difference.inDays == 0) {
//       return 'Today • ${_formatTime(dateTime)}';
//     } else if (difference.inDays == 1) {
//       return 'Yesterday • ${_formatTime(dateTime)}';
//     } else {
//       return '${dateTime.day}/${dateTime.month}/${dateTime.year} • ${_formatTime(dateTime)}';
//     }
//   }

//   String _formatTime(DateTime dateTime) {
//     final hour = dateTime.hour;
//     final minute = dateTime.minute.toString().padLeft(2, '0');
//     final period = hour >= 12 ? 'PM' : 'AM';
//     final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);

//     return '$displayHour:$minute $period';
//   }

//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'accepted':
//         return Colors.green;
//       case 'rejected':
//         return Colors.red;
//       case 'pickedup':
//         return Colors.blue;
//       case 'delivered':
//         return Colors.deepPurple;
//       default:
//         return Colors.grey;
//     }
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/models/order_model.dart';
// import 'package:medical_delivery_app/view/home/navbar_screen.dart';
// import 'package:provider/provider.dart';
// import 'package:medical_delivery_app/providers/new_order_provider.dart';
// import 'package:medical_delivery_app/widget/confirm_order_modal.dart';

// class OrderModal extends StatefulWidget {
//   final String orderId;
//   final VoidCallback? onOrderAccepted;
//   final VoidCallback? onOrderRejected;

//   const OrderModal({
//     super.key,
//     required this.orderId,
//     this.onOrderAccepted,
//     this.onOrderRejected,
//   });

//   @override
//   State<OrderModal> createState() => _OrderModalState();
// }

// class _OrderModalState extends State<OrderModal> {
//   bool _isAccepting = false;
//   bool _isRejecting = false;

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<NewOrderProvider>(
//       builder: (context, provider, child) {
//         final order = provider.getOrderById(widget.orderId);

//         // final NewOrderItem? newOrderItem = provider.newOrders.firstWhere(
//         //   (item) => item.order.id == widget.orderId,
//         //   orElse: () => null as NewOrderItem, // safe cast for nullability
//         // );

//         NewOrderItem? newOrderItem;
//         try {
//           newOrderItem = provider.newOrders.firstWhere(
//             (item) => item.order.id == widget.orderId,
//           );
//         } catch (e) {
//           newOrderItem = null;
//         }

//         if (order == null || newOrderItem == null) {
//           return Container(
//             height: 300,
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(20),
//                 topRight: Radius.circular(20),
//               ),
//             ),
//             child: const Center(
//               child: Text('Order not found', style: TextStyle(fontSize: 16)),
//             ),
//           );
//         }

//         return Container(
//           height: MediaQuery.of(context).size.height * 0.85,
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(20),
//               topRight: Radius.circular(20),
//             ),
//           ),
//           child: Column(
//             children: [
//               // Handle bar
//               Container(
//                 margin: const EdgeInsets.only(top: 8),
//                 width: 40,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),

//               // Header with Reject button
//               if (order.assignedRiderStatus == "Assigned")
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       GestureDetector(
//                         onTap: _isRejecting
//                             ? null
//                             : () {
//                                 widget.onOrderRejected?.call();
//                                 _handleRejectOrder(context, provider, order.id);
//                               },
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 8,
//                           ),
//                           decoration: BoxDecoration(
//                             border: Border.all(
//                               color: _isRejecting ? Colors.grey : Colors.red,
//                             ),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: _isRejecting
//                               ? const SizedBox(
//                                   width: 16,
//                                   height: 16,
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                     valueColor: AlwaysStoppedAnimation<Color>(
//                                       Colors.red,
//                                     ),
//                                   ),
//                                 )
//                               : const Text(
//                                   'Reject',
//                                   style: TextStyle(
//                                     color: Colors.red,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 24.0),
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 20),

//                       // Order status badge
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 20,
//                           vertical: 10,
//                         ),
//                         decoration: BoxDecoration(
//                           border: Border.all(color: Colors.grey[400]!),
//                           borderRadius: BorderRadius.circular(25),
//                         ),
//                         child: Text(
//                           order.assignedRiderStatus == 'Assigned'
//                               ? 'New Order!'
//                               : order.assignedRiderStatus,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 30),

//                       // Estimated Earning
//                       const Text(
//                         'ESTIMATED EARNING',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey,
//                           fontWeight: FontWeight.w500,
//                           letterSpacing: 1,
//                         ),
//                       ),

//                       const SizedBox(height: 8),

//                       Text(
//                         '${newOrderItem.estimatedEarning}',
//                         style: const TextStyle(
//                           fontSize: 36,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),

//                       // Text(
//                       //   '₹${newOrderItem.billingDetails.deliveryCharge}',
//                       //   style: const TextStyle(
//                       //     fontSize: 36,
//                       //     fontWeight: FontWeight.bold,
//                       //   ),
//                       // ),

//                       // Text(
//                       //   '₹${order.totalAmount.toStringAsFixed(0)}',
//                       //   style: const TextStyle(
//                       //     fontSize: 36,
//                       //     fontWeight: FontWeight.bold,
//                       //   ),
//                       // ),
//                       const Divider(),
//                       const SizedBox(height: 20),

//                       // Distance info
//                       // Text(
//                       //   'Pickup ${order.formattedPickupDistance} | Drop ${order.dropTime}',
//                       //   style: const TextStyle(fontSize: 14, color: Colors.grey),
//                       // ),
//                       const SizedBox(height: 30),

//                       // Order details card
//                       Container(
//                         padding: const EdgeInsets.all(16),
//                         decoration: BoxDecoration(
//                           color: Colors.grey[50],
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: const Color.fromARGB(255, 117, 117, 117),
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Order info
//                             Row(
//                               children: [
//                                 Container(
//                                   width: 8,
//                                   height: 8,
//                                   decoration: const BoxDecoration(
//                                     color: Colors.deepPurple,
//                                     shape: BoxShape.circle,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 12),
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       'Order #${order.id.substring(0, 8)}',
//                                       style: const TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                     Text(
//                                       _formatDateTime(order.createdAt),
//                                       style: const TextStyle(
//                                         fontSize: 12,
//                                         color: Colors.grey,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),

//                             const SizedBox(height: 16),

//                             // Delivery location info
//                             Row(
//                               children: [
//                                 Container(
//                                   width: 8,
//                                   height: 8,
//                                   decoration: BoxDecoration(
//                                     color: Colors.grey[400],
//                                     shape: BoxShape.circle,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 12),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         order.deliveryAddress.fullAddress,
//                                         style: const TextStyle(
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                         maxLines: 2,
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),

//                       const SizedBox(height: 20),

//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Pickup',
//                               style: TextStyle(
//                                 color: Colors.black,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       // Notes section (if available)
//                       if (order.notes?.isNotEmpty == true) ...[
//                         const SizedBox(height: 20),
//                         Align(
//                           alignment: Alignment.centerLeft,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 'Special Instructions',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               Text(
//                                 order.notes!,
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey,
//                                   height: 1.4,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],

//                       const Spacer(),

//                       // Accept Order button
//                       if (order.assignedRiderStatus == 'Assigned')
//                         Container(
//                           width: double.infinity,
//                           margin: const EdgeInsets.only(bottom: 20),
//                           child: Stack(
//                             children: [
//                               // Fixed background button
//                               Container(
//                                 padding: const EdgeInsets.all(4),
//                                 height: 60,
//                                 decoration: BoxDecoration(
//                                   color: _isAccepting
//                                       ? Colors.grey
//                                       : const Color(0xFF5931DD),
//                                   borderRadius: BorderRadius.circular(35),
//                                 ),
//                                 child: Center(
//                                   child: Text(
//                                     _isAccepting
//                                         ? 'Accepting...'
//                                         : 'Accept Order',
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               // Dismissible white container only
//                               Dismissible(
//                                 key: const ValueKey("acceptOrderSwipe"),
//                                 direction: DismissDirection.startToEnd,
//                                 dismissThresholds: const {
//                                   DismissDirection.startToEnd: 0.9,
//                                 },
//                                 confirmDismiss: (_) async {
//                                   if (!_isAccepting) {
//                                     widget.onOrderAccepted?.call();
//                                     await _handleAcceptOrder(
//                                       context,
//                                       provider,
//                                       order,
//                                     );
//                                   }
//                                   return false;
//                                 },
//                                 child: Align(
//                                   alignment: Alignment.centerLeft,
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 20,
//                                       vertical: 16,
//                                     ),
//                                     margin: const EdgeInsets.all(4),
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.circular(30),
//                                     ),
//                                     child: _isAccepting
//                                         ? const SizedBox(
//                                             width: 20,
//                                             height: 20,
//                                             child: CircularProgressIndicator(
//                                               strokeWidth: 2,
//                                               valueColor:
//                                                   AlwaysStoppedAnimation<Color>(
//                                                     Colors.deepPurple,
//                                                   ),
//                                             ),
//                                           )
//                                         : const Icon(
//                                             Icons.keyboard_double_arrow_right,
//                                             color: Colors.deepPurple,
//                                             size: 20,
//                                           ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       // Container(
//                       //   width: double.infinity,
//                       //   margin: const EdgeInsets.only(bottom: 20),
//                       //   child: Dismissible(
//                       //     key: const ValueKey("acceptOrderSwipe"),
//                       //     direction: DismissDirection.startToEnd,
//                       //     confirmDismiss: (_) async {
//                       //       if (!_isAccepting) {
//                       //         widget.onOrderAccepted?.call();
//                       //         await _handleAcceptOrder(context, provider, order);
//                       //       }
//                       //       return false;
//                       //     },
//                       //     background: Container(
//                       //       decoration: BoxDecoration(
//                       //         color: const Color(0xFF5931DD),
//                       //         borderRadius: BorderRadius.circular(35),
//                       //       ),
//                       //       alignment: Alignment.centerLeft,
//                       //       padding: const EdgeInsets.only(left: 20),
//                       //       child: const Icon(
//                       //         Icons.keyboard_double_arrow_right,
//                       //         color: Colors.white,
//                       //         size: 28,
//                       //       ),
//                       //     ),
//                       //     child: Container(
//                       //       padding: const EdgeInsets.all(4),
//                       //       decoration: BoxDecoration(
//                       //         color: _isAccepting
//                       //             ? Colors.grey
//                       //             : const Color(0xFF5931DD),
//                       //         borderRadius: BorderRadius.circular(35),
//                       //       ),
//                       //       child: Row(
//                       //         children: [
//                       //           Container(
//                       //             padding: const EdgeInsets.symmetric(
//                       //               horizontal: 20,
//                       //               vertical: 16,
//                       //             ),
//                       //             decoration: BoxDecoration(
//                       //               color: Colors.white,
//                       //               borderRadius: BorderRadius.circular(30),
//                       //             ),
//                       //             child: _isAccepting
//                       //                 ? const SizedBox(
//                       //                     width: 20,
//                       //                     height: 20,
//                       //                     child: CircularProgressIndicator(
//                       //                       strokeWidth: 2,
//                       //                       valueColor:
//                       //                           AlwaysStoppedAnimation<Color>(
//                       //                             Colors.deepPurple,
//                       //                           ),
//                       //                     ),
//                       //                   )
//                       //                 : const Icon(
//                       //                     Icons.keyboard_double_arrow_right,
//                       //                     color: Colors.deepPurple,
//                       //                     size: 20,
//                       //                   ),
//                       //           ),
//                       //           Expanded(
//                       //             child: Container(
//                       //               padding: const EdgeInsets.symmetric(
//                       //                 vertical: 14,
//                       //               ),
//                       //               child: Center(
//                       //                 child: Text(
//                       //                   _isAccepting
//                       //                       ? 'Accepting...'
//                       //                       : 'Accept Order',
//                       //                   style: const TextStyle(
//                       //                     color: Colors.white,
//                       //                     fontSize: 16,
//                       //                     fontWeight: FontWeight.w600,
//                       //                   ),
//                       //                 ),
//                       //               ),
//                       //             ),
//                       //           ),
//                       //         ],
//                       //       ),
//                       //     ),
//                       //   ),
//                       // ),

//                       // Show current status if not pending
//                       if (order.assignedRiderStatus != 'Assigned')
//                         GestureDetector(
//                           onTap: () {
//                             print("Order status: ${order.status}");
//                             if (order.status == 'Accepted' &&
//                                 order.assignedRiderStatus == 'Accepted') {
//                               // Pop current modal first
//                               Navigator.of(context).pop();

//                               // Show confirm modal after a brief delay
//                               Future.delayed(
//                                 const Duration(milliseconds: 300),
//                                 () {
//                                   if (context.mounted) {
//                                     showModalBottomSheet(
//                                       context: context,
//                                       backgroundColor: Colors.transparent,
//                                       isScrollControlled: true,
//                                       builder: (context) =>
//                                           ConfirmOrderModal(orderId: order.id),
//                                     );
//                                   }
//                                 },
//                               );
//                             } else if (order.status == 'Rejected') {
//                               Navigator.of(context).pop();
//                               Navigator.pushReplacement(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => NavbarScreen(),
//                                 ),
//                               );
//                             }
//                           },
//                           child: Container(
//                             width: double.infinity,
//                             margin: const EdgeInsets.only(bottom: 30),
//                             padding: const EdgeInsets.all(16),
//                             decoration: BoxDecoration(
//                               color: _getStatusColor(order.status),
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: Center(
//                               child: Text(
//                                 'Order Status: ${order.status}',
//                                 style: const TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Future<void> _handleAcceptOrder(
//     BuildContext context,
//     NewOrderProvider provider,
//     Order order,
//   ) async {
//     setState(() {
//       _isAccepting = true;
//     });

//     try {
//       final success = await provider.updateOrderStatus(order.id, 'Accepted');

//       if (success) {
//         if (!mounted) return;

//         // Pop the current modal
//         Navigator.of(context).pop(true);

//         // Wait for modal to close, then show confirm modal
//         // await Future.delayed(const Duration(milliseconds: 300));

//         // if (!context.mounted) return;

//         // // Show success message
//         // ScaffoldMessenger.of(context).showSnackBar(
//         //   SnackBar(
//         //     content: Text("hhhhhhhhhhhhhhhhhhhhhhhh${provider.updateMessage}"),
//         //     backgroundColor: Colors.green,
//         //     duration: const Duration(seconds: 2),
//         //   ),
//         // );

//         // // Show confirmation modal
//         // await showModalBottomSheet(
//         //   context: context,
//         //   backgroundColor: Colors.transparent,
//         //   isScrollControlled: true,
//         //   isDismissible: false,
//         //   enableDrag: false,
//         //   builder: (context) => ConfirmOrderModal(orderId: order.id),
//         // );
//       } else {
//         if (!mounted) return;

//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               provider.updateMessage.isEmpty
//                   ? 'Failed to accept order'
//                   : provider.updateMessage,
//             ),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } catch (e) {
//       print('Error accepting order: $e');
//       if (!mounted) return;

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error: ${e.toString()}'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isAccepting = false;
//         });
//       }
//     }
//   }

//   Future<void> _handleRejectOrder(
//     BuildContext context,
//     NewOrderProvider provider,
//     String orderId,
//   ) async {
//     setState(() {
//       _isRejecting = true;
//     });

//     try {
//       final success = await provider.updateOrderStatus(orderId, 'Rejected');

//       if (success) {
//         if (!mounted) return;

//         // Close the modal
//         Navigator.of(context).pop(false);

//         // Navigate to home after brief delay
//         await Future.delayed(const Duration(milliseconds: 300));

//         if (!context.mounted) return;

//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => NavbarScreen()),
//         );

//         // Show success message
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(provider.updateMessage),
//             backgroundColor: Colors.orange,
//           ),
//         );
//       } else {
//         if (!mounted) return;

//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               provider.updateMessage.isEmpty
//                   ? 'Failed to reject order'
//                   : provider.updateMessage,
//             ),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } catch (e) {
//       print('Error rejecting order: $e');
//       if (!mounted) return;

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error: ${e.toString()}'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isRejecting = false;
//         });
//       }
//     }
//   }

//   String _formatDateTime(DateTime dateTime) {
//     final now = DateTime.now();
//     final difference = now.difference(dateTime);

//     if (difference.inDays == 0) {
//       return 'Today • ${_formatTime(dateTime)}';
//     } else if (difference.inDays == 1) {
//       return 'Yesterday • ${_formatTime(dateTime)}';
//     } else {
//       return '${dateTime.day}/${dateTime.month}/${dateTime.year} • ${_formatTime(dateTime)}';
//     }
//   }

//   String _formatTime(DateTime dateTime) {
//     final hour = dateTime.hour;
//     final minute = dateTime.minute.toString().padLeft(2, '0');
//     final period = hour >= 12 ? 'PM' : 'AM';
//     final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);

//     return '$displayHour:$minute $period';
//   }

//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'accepted':
//         return Colors.green;
//       case 'rejected':
//         return Colors.red;
//       case 'pickedup':
//         return Colors.blue;
//       case 'delivered':
//         return Colors.deepPurple;
//       default:
//         return Colors.grey;
//     }
//   }
// }





















import 'package:flutter/material.dart';
import 'package:medical_delivery_app/models/order_model.dart';
import 'package:medical_delivery_app/view/home/navbar_screen.dart';
import 'package:provider/provider.dart';
import 'package:medical_delivery_app/providers/new_order_provider.dart';
import 'package:medical_delivery_app/widget/confirm_order_modal.dart';

class OrderModal extends StatefulWidget {
  final String orderId;
  final VoidCallback? onOrderAccepted;
  final VoidCallback? onOrderRejected;

  const OrderModal({
    super.key,
    required this.orderId,
    this.onOrderAccepted,
    this.onOrderRejected,
  });

  @override
  State<OrderModal> createState() => _OrderModalState();
}

class _OrderModalState extends State<OrderModal> {
  bool _isAccepting = false;
  bool _isRejecting = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<NewOrderProvider>(
      builder: (context, provider, child) {
        final order = provider.getOrderById(widget.orderId);

        NewOrderItem? newOrderItem;
        try {
          newOrderItem = provider.newOrders.firstWhere(
            (item) => item.order.id == widget.orderId,
          );
        } catch (e) {
          newOrderItem = null;
        }

        if (order == null || newOrderItem == null) {
          return Container(
            height: 300,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: const Center(
              child: Text('Order not found', style: TextStyle(fontSize: 16)),
            ),
          );
        }

        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              // Handle bar
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Header with Reject button
              if (order.assignedRiderStatus == "Assigned")
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: _isRejecting
                            ? null
                            : () {
                                widget.onOrderRejected?.call();
                                _handleRejectOrder(context, provider, order.id);
                              },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: _isRejecting ? Colors.grey : Colors.red,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: _isRejecting
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.red,
                                    ),
                                  ),
                                )
                              : const Text(
                                  'Reject',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),

                      // Order status badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey[400]!),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          order.assignedRiderStatus == 'Assigned'
                              ? 'New Order!'
                              : order.assignedRiderStatus,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Estimated Earning
                      const Text(
                        'ESTIMATED EARNING',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        '${newOrderItem.estimatedEarning}',
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Divider(),
                      const SizedBox(height: 20),

                      // Order details card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color.fromARGB(255, 117, 117, 117),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Order info
                            Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Colors.deepPurple,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Order #${order.id.substring(0, 8)}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      _formatDateTime(order.createdAt),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            // Delivery location info
                            Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[400],
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        order.deliveryAddress.fullAddress,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Pharmacies Section
                      if (order.pharmacyResponses.isNotEmpty) ...[
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Pickup Locations',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${order.pharmacyResponses.length} ${order.pharmacyResponses.length == 1 ? 'Pharmacy' : 'Pharmacies'}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Pharmacies List
                        ...order.pharmacyResponses.map((pharmacyResponse) {
                          final pharmacy = pharmacyResponse.pharmacyId;
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.grey[300]!,
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Pharmacy icon
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.deepPurple.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.local_pharmacy,
                                    color: Colors.deepPurple,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 12),

                                // Pharmacy details
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        pharmacy.name,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.location_on_outlined,
                                            size: 14,
                                            color: Colors.grey[600],
                                          ),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              pharmacy.address,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey[700],
                                                height: 1.3,
                                              ),
                                              maxLines: 3,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 3,
                                            ),
                                            decoration: BoxDecoration(
                                              color: _getPharmacyStatusColor(
                                                pharmacyResponse.status,
                                              ).withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              pharmacyResponse.status,
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                                color: _getPharmacyStatusColor(
                                                  pharmacyResponse.status,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        const SizedBox(height: 10),
                      ],

                      // Notes section (if available)
                      if (order.notes?.isNotEmpty == true) ...[
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Special Instructions',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                order.notes!,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],

                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),

              // Bottom action buttons
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 10,
                      offset: const Offset(0, -3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Accept Order button
                    if (order.assignedRiderStatus == 'Assigned')
                      SizedBox(
                        width: double.infinity,
                        child: Stack(
                          children: [
                            // Fixed background button
                            Container(
                              padding: const EdgeInsets.all(4),
                              height: 60,
                              decoration: BoxDecoration(
                                color: _isAccepting
                                    ? Colors.grey
                                    : const Color(0xFF5931DD),
                                borderRadius: BorderRadius.circular(35),
                              ),
                              child: Center(
                                child: Text(
                                  _isAccepting
                                      ? 'Accepting...'
                                      : 'Accept Order',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            // Dismissible white container
                            Dismissible(
                              key: const ValueKey("acceptOrderSwipe"),
                              direction: DismissDirection.startToEnd,
                              dismissThresholds: const {
                                DismissDirection.startToEnd: 0.9,
                              },
                              confirmDismiss: (_) async {
                                if (!_isAccepting) {
                                  widget.onOrderAccepted?.call();
                                  await _handleAcceptOrder(
                                    context,
                                    provider,
                                    order,
                                  );
                                }
                                return false;
                              },
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 16,
                                  ),
                                  margin: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: _isAccepting
                                      ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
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
                              ),
                            ),
                          ],
                        ),
                      ),

                    // Show current status if not pending
                    if (order.assignedRiderStatus != 'Assigned')
                      GestureDetector(
                        onTap: () {
                          print("Order status: ${order.status}");
                          if (order.status == 'Accepted' &&
                              order.assignedRiderStatus == 'Accepted') {
                            // Pop current modal first
                            Navigator.of(context).pop();

                            // Show confirm modal after a brief delay
                            Future.delayed(
                              const Duration(milliseconds: 300),
                              () {
                                if (context.mounted) {
                                  showModalBottomSheet(
                                    context: context,
                                    backgroundColor: Colors.transparent,
                                    isScrollControlled: true,
                                    builder: (context) =>
                                        ConfirmOrderModal(orderId: order.id),
                                  );
                                }
                              },
                            );
                          } else if (order.status == 'Rejected') {
                            Navigator.of(context).pop();
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => NavbarScreen(),
                              ),
                            );
                          }
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: _getStatusColor(order.status),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              'Order Status: ${order.status}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _handleAcceptOrder(
    BuildContext context,
    NewOrderProvider provider,
    Order order,
  ) async {
    setState(() {
      _isAccepting = true;
    });

    try {
      final success = await provider.updateOrderStatus(order.id, 'Accepted');

      if (success) {
        if (!mounted) return;

        // Pop the current modal
        Navigator.of(context).pop(true);
      } else {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              provider.updateMessage.isEmpty
                  ? 'Failed to accept order'
                  : provider.updateMessage,
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print('Error accepting order: $e');
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isAccepting = false;
        });
      }
    }
  }

  Future<void> _handleRejectOrder(
    BuildContext context,
    NewOrderProvider provider,
    String orderId,
  ) async {
    setState(() {
      _isRejecting = true;
    });

    try {
      final success = await provider.updateOrderStatus(orderId, 'Rejected');

      if (success) {
        if (!mounted) return;

        // Close the modal
        Navigator.of(context).pop(false);

        // Navigate to home after brief delay
        await Future.delayed(const Duration(milliseconds: 300));

        if (!context.mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => NavbarScreen()),
        );

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.updateMessage),
            backgroundColor: Colors.orange,
          ),
        );
      } else {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              provider.updateMessage.isEmpty
                  ? 'Failed to reject order'
                  : provider.updateMessage,
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print('Error rejecting order: $e');
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isRejecting = false;
        });
      }
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      return 'Today • ${_formatTime(dateTime)}';
    } else if (difference.inDays == 1) {
      return 'Yesterday • ${_formatTime(dateTime)}';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year} • ${_formatTime(dateTime)}';
    }
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);

    return '$displayHour:$minute $period';
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'pickedup':
        return Colors.blue;
      case 'delivered':
        return Colors.deepPurple;
      default:
        return Colors.grey;
    }
  }

  Color _getPharmacyStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}