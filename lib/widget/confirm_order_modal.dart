// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/models/accepted_order_model.dart';
// import 'package:medical_delivery_app/providers/new_order_provider.dart';
// import 'package:medical_delivery_app/utils/helper_function.dart';
// import 'package:medical_delivery_app/view/home/navbar_screen.dart';
// import 'package:provider/provider.dart';
// import 'package:medical_delivery_app/widget/order_delivered_modal.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class ConfirmOrderModal extends StatefulWidget {
//   final String orderId;

//   const ConfirmOrderModal({super.key, required this.orderId});

//   @override
//   State<ConfirmOrderModal> createState() => _ConfirmOrderModalState();
// }

// class _ConfirmOrderModalState extends State<ConfirmOrderModal> {
//   AcceptedOrder? currentOrder;
//   bool isUpdatingStatus = false;
//   bool _isLoading = true;
//   String? errorMessage;

//   // Replace with your actual rider ID - you might get this from SharedPreferences or another provider
//   String riderid = '';
//   static const String baseUrl = "http://31.97.206.144:7021/api/rider";

//   @override
//   void initState() {
//     super.initState();
//     _resetState();

//     // Run async tasks in sequence after the first frame
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       await _loadRiderData(); // ✅ first complete this
//       await _loadOrderDetails(); // ✅ then only call order details
//     });
//   }

//   Future<void> _loadRiderData() async {
//     final rider = await SharedPreferenceService.getRiderData();
//     if (rider != null) {
//       setState(() {
//         riderid = rider.id;
//       });
//       print('Loaded rider data: ${rider.name}, Status: ${rider.status}');
//     }
//   }

//   void _resetState() {
//     currentOrder = null;
//     _isLoading = true;
//     isUpdatingStatus = false;
//     errorMessage = null;
//   }

//   @override
//   void didUpdateWidget(ConfirmOrderModal oldWidget) {
//     super.didUpdateWidget(oldWidget);

//     if (oldWidget.orderId != widget.orderId) {
//       _resetState();
//       _loadOrderDetails();
//     }
//   }

//   Future<void> _loadOrderDetails() async {
//     setState(() {
//       _isLoading = true;
//       errorMessage = null;
//     });

//     try {
//       print('bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb$baseUrl');
//       print('riderrrrrrrrrrrrrrrrrrridddddddddddddddddddd$riderid');
//       final response = await http.get(
//         Uri.parse('$baseUrl/acceptedorders/${riderid.toString()}'),
//         headers: {
//           'Content-Type': 'application/json',
//           // Add any authentication headers if needed
//           // 'Authorization': 'Bearer $token',
//         },
//       );

//       print('tttttttttttttttttttttttttttttttttttt${response.statusCode}');
//       print('kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk${response.body}');

//       if (response.statusCode == 200) {
//         final Map<String, dynamic> responseData = json.decode(response.body);

//         // Check if the response contains accepted orders
//         if (responseData.containsKey('acceptedOrders')) {
//           final List<dynamic> acceptedOrdersList =
//               responseData['acceptedOrders'];

//           // Find the order with matching ID
//           final orderData = acceptedOrdersList.firstWhere(
//             (order) => order['order']['_id'] == widget.orderId,
//             orElse: () => null,
//           );

//           if (orderData != null) {
//             currentOrder = AcceptedOrder.fromJson(orderData);
//           } else {
//             errorMessage = 'Order not found';
//           }
//         } else if (responseData.containsKey('acceptedOrder')) {
//           // Handle single order response format
//           final orderData = responseData['acceptedOrder'];
//           if (orderData['order']['_id'] == widget.orderId) {
//             currentOrder = AcceptedOrder.fromJson(orderData);
//           } else {
//             errorMessage = 'Order not found';
//           }
//         } else {
//           errorMessage = 'Invalid response format';
//         }
//       } else {
//         errorMessage = 'Failed to load order: ${response.statusCode}';
//       }
//     } catch (e) {
//       print('Error loading order details: $e');
//       errorMessage = 'Network error: $e';
//     }

//     if (mounted) {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }

//   Future<void> _refreshOrderDetails() async {
//     await _loadOrderDetails();
//   }

//   Future<void> _openGoogleMaps(location) async {
//     try {
//       print('=== LOCATION DEBUG INFO ===');
//       print('Location object type: ${location.runtimeType}');
//       print('Location object: $location');

//       try {
//         if (location != null) {
//           var coords = location.coordinates ?? location.cordinates;
//           print('Location coordinates: $coords');

//           try {
//             print('Location toString: ${location.toString()}');
//           } catch (_) {}
//         }
//       } catch (e) {
//         print('Error accessing location properties: $e');
//       }
//       print('===========================');

//       List<dynamic>? coords = location?.coordinates ?? location?.cordinates;

//       if (coords != null && coords.length >= 2) {
//         final double latitude = coords[1].toDouble();
//         final double longitude = coords[0].toDouble();

//         print('Extracted coordinates - Lat: $latitude, Lng: $longitude');

//         final String googleMapsUrl =
//             'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';

//         final String googleMapsAppUrl =
//             'google.navigation:q=$latitude,$longitude';

//         bool launched = false;

//         try {
//           print('Attempting to launch Google Maps app...');
//           if (await canLaunchUrl(Uri.parse(googleMapsAppUrl))) {
//             launched = await launchUrl(
//               Uri.parse(googleMapsAppUrl),
//               mode: LaunchMode.externalApplication,
//             );
//             print('Launched Google Maps app successfully');
//           }
//         } catch (e) {
//           print('Could not launch Google Maps app: $e');
//         }

//         if (!launched) {
//           try {
//             if (await canLaunchUrl(Uri.parse(googleMapsUrl))) {
//               launched = await launchUrl(
//                 Uri.parse(googleMapsUrl),
//                 mode: LaunchMode.externalApplication,
//               );
//               print('Launched Google Maps web version successfully');
//             }
//           } catch (e) {
//             print('Could not launch Google Maps web: $e');
//           }
//         }

//         if (!launched) {
//           try {
//             launched = await launchUrl(
//               Uri.parse(googleMapsUrl),
//               mode: LaunchMode.platformDefault,
//             );
//             print('Launched with platform default');
//           } catch (e) {
//             print('Platform default launch failed: $e');
//           }
//         }

//         if (!launched) {
//           _showErrorSnackbar(
//             'Could not open Google Maps. Please check if you have Google Maps installed.',
//           );
//         }
//       } else {
//         print('Invalid coordinates: $coords');
//         _showErrorSnackbar(
//           'Location coordinates are not available or invalid.',
//         );
//       }
//     } catch (e) {
//       print('Failed to open Google Maps: $e');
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

//   Future<void> _handleOrderPickup() async {
//     if (currentOrder == null) return;

//     setState(() {
//       isUpdatingStatus = true;
//     });

//     final provider = Provider.of<NewOrderProvider>(context, listen: false);

//     try {
//       final success = await provider.updateOrderStatus(
//         currentOrder!.order.id,
//         'PickedUp',
//       );

//       if (success) {
//         if (mounted) {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   OrderDeliveredModal(orderId: currentOrder!.order.id),
//             ),
//           );
//         }
//       } else {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(
//                 'Failed to update order status: ${provider.errorMessage}',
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
//     print('Order ID: ${widget.orderId}');

//     double _calculateTotalFromItems() {
//       if (currentOrder == null) return 0.0;

//       double total = 0.0;
//       for (var item in currentOrder!.order.orderItems) {
//         // Calculate: price × quantity for each item
//         total += (item.medicineId.mrp * item.quantity);
//       }

//       return total;
//     }

//     if (_isLoading) {
//       return Scaffold(
//         body: Container(
//           color: Colors.white,
//           child: const Center(
//             child: CircularProgressIndicator(color: Color(0xFF5931DD)),
//           ),
//         ),
//       );
//     }

//     if (errorMessage != null) {
//       return Scaffold(
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.error_outline, size: 64, color: Colors.grey),
//               SizedBox(height: 16),
//               Text(
//                 errorMessage!,
//                 style: TextStyle(fontSize: 16, color: Colors.grey[600]),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: _refreshOrderDetails,
//                 child: Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     if (currentOrder == null) {
//       return Scaffold(
//         body: const Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [SizedBox(height: 16), CircularProgressIndicator()],
//           ),
//         ),
//       );
//     }

//     final order = currentOrder!;

//     return Scaffold(
//       body: Stack(
//         children: [
//           Container(
//             width: double.infinity,
//             height: double.infinity,
//             child: Image.asset(
//               'assets/mapimage.png',
//               fit: BoxFit.cover,
//               errorBuilder: (context, error, stackTrace) {
//                 return Container(
//                   color: Colors.grey[100],
//                   child: const Center(
//                     child: Icon(Icons.map, size: 50, color: Colors.grey),
//                   ),
//                 );
//               },
//             ),
//           ),

//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               height: MediaQuery.of(context).padding.top + 50,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     Colors.white.withOpacity(0.9),
//                     Colors.white.withOpacity(0.7),
//                     Colors.transparent,
//                   ],
//                 ),
//               ),
//             ),
//           ),

//           // Back button
//           Positioned(
//             top: MediaQuery.of(context).padding.top + 60,
//             left: 16,
//             child: GestureDetector(
//               onTap: () {
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => const NavbarScreen(),
//                   ), // your first screen
//                   (Route<dynamic> route) => false, // remove all previous routes
//                 );
//               },
//               child: Container(
//                 padding: const EdgeInsets.all(9),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.9),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: const Icon(
//                   Icons.arrow_back_ios,
//                   color: Colors.black,
//                   size: 18,
//                 ),
//               ),
//             ),
//           ),

//           // Order Details button (floating on map)
//           Positioned(
//             bottom: MediaQuery.of(context).size.height * 0.55,
//             left: MediaQuery.of(context).size.width / 2 - 60,
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.1),
//                     blurRadius: 10,
//                     spreadRadius: 2,
//                   ),
//                 ],
//               ),
//               child: Text(
//                 'Order #${order.order.id.substring(order.order.id.length - 6)}',
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black,
//                 ),
//               ),
//             ),
//           ),

//           // Bottom sheet with order items
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               height: MediaQuery.of(context).size.height * 0.55,
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   topRight: Radius.circular(20),
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   // Handle bar
//                   Container(
//                     margin: const EdgeInsets.only(top: 8),
//                     width: 40,
//                     height: 4,
//                     decoration: BoxDecoration(
//                       color: Colors.grey[300],
//                       borderRadius: BorderRadius.circular(2),
//                     ),
//                   ),

//                   // Order info header
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Customer: ${order.order.userId.name}',
//                                 style: const TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                               Text(
//                                 'Phone: ${order.order.userId.mobile}',
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey[600],
//                                 ),
//                               ),

//                               // Text(
//                               //   'Total: ₹${order.order.totalAmount}',
//                               //   style: const TextStyle(
//                               //     fontSize: 14,
//                               //     fontWeight: FontWeight.w600,
//                               //     color: Color(0xFF5931DD),
//                               //   ),
//                               // ),
//                               Text(
//                                 'Total: ₹${_calculateTotalFromItems().toStringAsFixed(2)}',
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                   color: Color(0xFF5931DD),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 6,
//                           ),
//                           decoration: BoxDecoration(
//                             color: order.order.status == 'Pending'
//                                 ? Colors.orange.shade100
//                                 : Colors.green.shade100,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Text(
//                             order.order.status,
//                             style: TextStyle(
//                               fontSize: 12,
//                               fontWeight: FontWeight.w600,
//                               color: order.order.status == 'Pending'
//                                   ? Colors.orange.shade700
//                                   : Colors.green.shade700,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // Order items section
//                   Expanded(
//                     child: Container(
//                       margin: const EdgeInsets.symmetric(horizontal: 16),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             'Order Items',
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           const SizedBox(height: 12),

//                           // Order items list
//                           Expanded(
//                             child: ListView.builder(
//                               itemCount: order.order.orderItems.length,
//                               itemBuilder: (context, index) {
//                                 final item = order.order.orderItems[index];
//                                 return Container(
//                                   margin: const EdgeInsets.only(bottom: 12),
//                                   padding: const EdgeInsets.all(12),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(12),
//                                     border: Border.all(
//                                       color: Colors.grey[200]!,
//                                       width: 1,
//                                     ),
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       // Product image
//                                       Container(
//                                         width: 50,
//                                         height: 50,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(
//                                             8,
//                                           ),
//                                         ),
//                                         child: ClipRRect(
//                                           borderRadius: BorderRadius.circular(
//                                             8,
//                                           ),
//                                           child:
//                                               item.medicineId.images.isNotEmpty
//                                               ? Image.network(
//                                                   item.medicineId.images.first,
//                                                   fit: BoxFit.cover,
//                                                   errorBuilder:
//                                                       (
//                                                         context,
//                                                         error,
//                                                         stackTrace,
//                                                       ) {
//                                                         return _buildErrorImage();
//                                                       },
//                                                 )
//                                               : _buildErrorImage(),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 12),

//                                       // Product details
//                                       Expanded(
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Text(
//                                               item.medicineId.name,
//                                               style: const TextStyle(
//                                                 fontSize: 16,
//                                                 fontWeight: FontWeight.w600,
//                                                 color: Colors.black,
//                                               ),
//                                             ),
//                                             const SizedBox(height: 2),
//                                             Text(
//                                               '₹${item.medicineId.mrp}',
//                                               style: const TextStyle(
//                                                 fontSize: 14,
//                                                 color: Colors.grey,
//                                               ),
//                                             ),
//                                             const SizedBox(height: 2),
//                                             Text(
//                                               'Qty: ${item.quantity}',
//                                               style: TextStyle(
//                                                 fontSize: 12,
//                                                 color: Colors.grey[600],
//                                               ),
//                                             ),
//                                             Text(
//                                               'Pharmacy: ${item.medicineId.pharmacyId.name}',
//                                               style: TextStyle(
//                                                 fontSize: 12,
//                                                 color: Colors.grey[600],
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),

//                           // Notes section
//                           if (order.order.notes.isNotEmpty) ...[
//                             Container(
//                               margin: const EdgeInsets.only(bottom: 16),
//                               padding: const EdgeInsets.all(12),
//                               decoration: BoxDecoration(
//                                 color: Colors.grey[50],
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Icon(
//                                         Icons.edit_note,
//                                         color: Colors.grey[600],
//                                         size: 16,
//                                       ),
//                                       const SizedBox(width: 8),
//                                       Expanded(
//                                         child: Text(
//                                           order.order.notes,
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             color: Colors.grey[600],
//                                             height: 1.4,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],

//                           // Voice note section (if available)
//                           if (order.order.voiceNoteUrl.isNotEmpty) ...[
//                             Container(
//                               margin: const EdgeInsets.only(bottom: 16),
//                               padding: const EdgeInsets.all(12),
//                               decoration: BoxDecoration(
//                                 color: Colors.grey[50],
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: 24,
//                                     height: 24,
//                                     decoration: BoxDecoration(
//                                       color: Colors.purple,
//                                       borderRadius: BorderRadius.circular(4),
//                                     ),
//                                     child: const Icon(
//                                       Icons.play_arrow,
//                                       color: Colors.white,
//                                       size: 14,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 8),
//                                   const Expanded(
//                                     child: Text(
//                                       'Voice note available',
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         color: Colors.grey,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ],
//                       ),
//                     ),
//                   ),

//                   Container(
//                     width: double.infinity,
//                     margin: const EdgeInsets.only(
//                       left: 16,
//                       right: 16,
//                       bottom: 30,
//                     ),
//                     child: Dismissible(
//                       key: const ValueKey("orderPickupSwipe"),
//                       direction: DismissDirection.startToEnd,
//                       confirmDismiss: (_) async {
//                         if (!isUpdatingStatus) {
//                           _handleOrderPickup();
//                         }
//                         return false;
//                       },
//                       background: Container(
//                         decoration: BoxDecoration(
//                           color: const Color(0xFF5931DD),
//                           borderRadius: BorderRadius.circular(35),
//                         ),
//                         alignment: Alignment.centerLeft,
//                         padding: const EdgeInsets.only(left: 20),
//                         child: const Icon(
//                           Icons.keyboard_double_arrow_right,
//                           color: Colors.white,
//                           size: 28,
//                         ),
//                       ),
//                       child: Container(
//                         padding: const EdgeInsets.all(4),
//                         decoration: BoxDecoration(
//                           color: isUpdatingStatus
//                               ? Colors.grey
//                               : const Color(0xFF5931DD),
//                           borderRadius: BorderRadius.circular(35),
//                         ),
//                         child: Row(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                                 vertical: 16,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(30),
//                               ),
//                               child: isUpdatingStatus
//                                   ? const SizedBox(
//                                       width: 20,
//                                       height: 20,
//                                       child: CircularProgressIndicator(
//                                         strokeWidth: 2,
//                                         color: Colors.deepPurple,
//                                       ),
//                                     )
//                                   : const Icon(
//                                       Icons.keyboard_double_arrow_right,
//                                       color: Colors.deepPurple,
//                                       size: 20,
//                                     ),
//                             ),
//                             Expanded(
//                               child: Center(
//                                 child: Text(
//                                   isUpdatingStatus
//                                       ? 'Updating...'
//                                       : 'Order Pickup',
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildErrorImage() {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       child: const Center(
//         child: Icon(Icons.local_pharmacy, color: Colors.white, size: 25),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/models/accepted_order_model.dart';
// import 'package:medical_delivery_app/providers/new_order_provider.dart';
// import 'package:medical_delivery_app/utils/helper_function.dart';
// import 'package:medical_delivery_app/view/home/navbar_screen.dart';
// import 'package:medical_delivery_app/view/locationsearch/location_search_screen.dart';
// import 'package:provider/provider.dart';
// import 'package:medical_delivery_app/widget/order_delivered_modal.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';

// class ConfirmOrderModal extends StatefulWidget {
//   final String orderId;

//   const ConfirmOrderModal({super.key, required this.orderId});

//   @override
//   State<ConfirmOrderModal> createState() => _ConfirmOrderModalState();
// }

// class _ConfirmOrderModalState extends State<ConfirmOrderModal> {
//   AcceptedOrder? currentOrder;
//   bool isUpdatingStatus = false;
//   bool _isLoading = true;
//   String? errorMessage;

//   // Image upload related
//   File? _pickupImage;
//   bool _isUploadingImage = false;
//   bool _imageUploadedSuccessfully = false;
//   final ImagePicker _picker = ImagePicker();

//   // Replace with your actual rider ID - you might get this from SharedPreferences or another provider
//   String riderid = '';
//   static const String baseUrl = "http://31.97.206.144:7021/api/rider";

//   @override
//   void initState() {
//     super.initState();
//     _resetState();

//     // Run async tasks in sequence after the first frame
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       await _loadRiderData(); // ✅ first complete this
//       await _loadOrderDetails(); // ✅ then only call order details
//     });
//   }

//   Future<void> _loadRiderData() async {
//     final rider = await SharedPreferenceService.getRiderData();
//     if (rider != null) {
//       setState(() {
//         riderid = rider.id;
//       });
//       print('Loaded rider data: ${rider.name}, Status: ${rider.status}');
//     }
//   }

//   void _resetState() {
//     currentOrder = null;
//     _isLoading = true;
//     isUpdatingStatus = false;
//     errorMessage = null;
//     _pickupImage = null;
//     _isUploadingImage = false;
//     _imageUploadedSuccessfully = false;
//   }

//   @override
//   void didUpdateWidget(ConfirmOrderModal oldWidget) {
//     super.didUpdateWidget(oldWidget);

//     if (oldWidget.orderId != widget.orderId) {
//       _resetState();
//       _loadOrderDetails();
//     }
//   }

//   Future<void> _loadOrderDetails() async {
//     setState(() {
//       _isLoading = true;
//       errorMessage = null;
//     });

//     try {
//       print('bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb$baseUrl');
//       print('riderrrrrrrrrrrrrrrrrrridddddddddddddddddddd$riderid');
//       final response = await http.get(
//         Uri.parse('$baseUrl/acceptedorders/${riderid.toString()}'),
//         headers: {
//           'Content-Type': 'application/json',
//           // Add any authentication headers if needed
//           // 'Authorization': 'Bearer $token',
//         },
//       );

//       print('tttttttttttttttttttttttttttttttttttt${response.statusCode}');
//       print('kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk${response.body}');

//       if (response.statusCode == 200) {
//         final Map<String, dynamic> responseData = json.decode(response.body);

//         // Check if the response contains accepted orders
//         if (responseData.containsKey('acceptedOrders')) {
//           final List<dynamic> acceptedOrdersList =
//               responseData['acceptedOrders'];

//           // Find the order with matching ID
//           final orderData = acceptedOrdersList.firstWhere(
//             (order) => order['order']['_id'] == widget.orderId,
//             orElse: () => null,
//           );

//           if (orderData != null) {
//             currentOrder = AcceptedOrder.fromJson(orderData);
//           } else {
//             errorMessage = 'Order not found';
//           }
//         } else if (responseData.containsKey('acceptedOrder')) {
//           // Handle single order response format
//           final orderData = responseData['acceptedOrder'];
//           if (orderData['order']['_id'] == widget.orderId) {
//             currentOrder = AcceptedOrder.fromJson(orderData);
//           } else {
//             errorMessage = 'Order not found';
//           }
//         } else {
//           errorMessage = 'Invalid response format';
//         }
//       } else {
//         errorMessage = 'Failed to load order: ${response.statusCode}';
//       }
//     } catch (e) {
//       print('Error loading order details: $e');
//       errorMessage = 'Network error: $e';
//     }

//     if (mounted) {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }

//   Future<void> _refreshOrderDetails() async {
//     await _loadOrderDetails();
//   }

//   // Image picker function
//   Future<void> _pickImage() async {
//     try {
//       final XFile? pickedFile = await _picker.pickImage(
//         source: ImageSource.camera,
//         maxWidth: 1920,
//         maxHeight: 1080,
//         imageQuality: 85,
//       );

//       if (pickedFile != null) {
//         setState(() {
//           _pickupImage = File(pickedFile.path);
//         });
//         // Automatically upload after picking
//         await _uploadPickupImage();
//       }
//     } catch (e) {
//       print('Error picking image: $e');
//       _showErrorSnackbar('Failed to pick image: $e');
//     }
//   }

//   // Image upload API function (placeholder - replace with your actual API)
//   // Future<void> _uploadPickupImage() async {
//   //   if (_pickupImage == null) return;

//   //   setState(() {
//   //     _isUploadingImage = true;
//   //   });

//   //   try {
//   //     // TODO: Replace this with your actual API endpoint
//   //     // Example API call structure:

//   //     var request = http.MultipartRequest(
//   //       'POST',
//   //       Uri.parse('$baseUrl/rider/upload-medicine-proof/$riderid/${widget.orderId}'),
//   //     );

//   //     request.fields['orderId'] = widget.orderId;
//   //     request.fields['riderId'] = riderid;

//   //     request.files.add(
//   //       await http.MultipartFile.fromPath(
//   //         'image',
//   //         _pickupImage!.path,
//   //       ),
//   //     );

//   //     var response = await request.send();
//   //     // var responseData = await response.stream.bytesToString();

//   //     print("rrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr${response.statusCode}");

//   //     if (response.statusCode == 200) {
//   //       setState(() {
//   //         _imageUploadedSuccessfully = true;
//   //       });
//   //       _showSuccessSnackbar('Pickup image uploaded successfully!');
//   //     } else {
//   //       throw Exception('Upload failed: ${response.statusCode}');
//   //     }

//   //   } catch (e) {
//   //     print('Error uploading image: $e');
//   //     _showErrorSnackbar('Failed to upload image: $e');
//   //     setState(() {
//   //       _pickupImage = null; // Reset image on failure
//   //     });
//   //   } finally {
//   //     if (mounted) {
//   //       setState(() {
//   //         _isUploadingImage = false;
//   //       });
//   //     }
//   //   }
//   // }

//   Future<void> _uploadPickupImage() async {
//     if (_pickupImage == null) return;

//     setState(() {
//       _isUploadingImage = true;
//     });

//     try {
//       final url = Uri.parse(
//         'http://31.97.206.144:7021/api/rider/upload-medicine-proof/$riderid/${widget.orderId}',
//       );
//       var request = http.MultipartRequest('POST', url);

//       // Request fields
//       request.fields['orderId'] = widget.orderId;
//       request.fields['riderId'] = riderid;

//       // File
//       request.files.add(
//         await http.MultipartFile.fromPath('image', _pickupImage!.path),
//       );

//       // 🟡 Print request payload
//       print('--- Upload Request ---');
//       print('URL: $url');
//       print('Method: ${request.method}');
//       print('Fields: ${request.fields}');
//       print('Files: ${request.files.map((f) => f.filename).toList()}');
//       print('----------------------');

//       // Send the request
//       var response = await request.send();

//       // Read response body
//       var responseBody = await response.stream.bytesToString();

//       // 🟢 Print response details
//       print('--- Upload Response ---');
//       print('Status code: ${response.statusCode}');
//       print('Body: $responseBody');
//       print('------------------------');

//       if (response.statusCode == 200) {
//         setState(() {
//           _imageUploadedSuccessfully = true;
//         });
//         _showSuccessSnackbar('Pickup image uploaded successfully!');
//       } else {
//         throw Exception(
//           'Upload failed: ${response.statusCode} - $responseBody',
//         );
//       }
//     } catch (e) {
//       print('Error uploading image: $e');
//       _showErrorSnackbar('Failed to upload image: $e');
//       setState(() {
//         _pickupImage = null; // Reset image on failure
//       });
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isUploadingImage = false;
//         });
//       }
//     }
//   }

//   void _showSuccessSnackbar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.green,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         margin: EdgeInsets.all(16),
//       ),
//     );
//   }

//   Future<void> _openGoogleMaps(location) async {
//     try {
//       print('=== LOCATION DEBUG INFO ===');
//       print('Location object type: ${location.runtimeType}');
//       print('Location object: $location');

//       try {
//         if (location != null) {
//           var coords = location.coordinates ?? location.cordinates;
//           print('Location coordinates: $coords');

//           try {
//             print('Location toString: ${location.toString()}');
//           } catch (_) {}
//         }
//       } catch (e) {
//         print('Error accessing location properties: $e');
//       }
//       print('===========================');

//       List<dynamic>? coords = location?.coordinates ?? location?.cordinates;

//       if (coords != null && coords.length >= 2) {
//         final double latitude = coords[1].toDouble();
//         final double longitude = coords[0].toDouble();

//         print('Extracted coordinates - Lat: $latitude, Lng: $longitude');

//         final String googleMapsUrl =
//             'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';

//         final String googleMapsAppUrl =
//             'google.navigation:q=$latitude,$longitude';

//         bool launched = false;

//         try {
//           print('Attempting to launch Google Maps app...');
//           if (await canLaunchUrl(Uri.parse(googleMapsAppUrl))) {
//             launched = await launchUrl(
//               Uri.parse(googleMapsAppUrl),
//               mode: LaunchMode.externalApplication,
//             );
//             print('Launched Google Maps app successfully');
//           }
//         } catch (e) {
//           print('Could not launch Google Maps app: $e');
//         }

//         if (!launched) {
//           try {
//             if (await canLaunchUrl(Uri.parse(googleMapsUrl))) {
//               launched = await launchUrl(
//                 Uri.parse(googleMapsUrl),
//                 mode: LaunchMode.externalApplication,
//               );
//               print('Launched Google Maps web version successfully');
//             }
//           } catch (e) {
//             print('Could not launch Google Maps web: $e');
//           }
//         }

//         if (!launched) {
//           try {
//             launched = await launchUrl(
//               Uri.parse(googleMapsUrl),
//               mode: LaunchMode.platformDefault,
//             );
//             print('Launched with platform default');
//           } catch (e) {
//             print('Platform default launch failed: $e');
//           }
//         }

//         if (!launched) {
//           _showErrorSnackbar(
//             'Could not open Google Maps. Please check if you have Google Maps installed.',
//           );
//         }
//       } else {
//         print('Invalid coordinates: $coords');
//         _showErrorSnackbar(
//           'Location coordinates are not available or invalid.',
//         );
//       }
//     } catch (e) {
//       print('Failed to open Google Maps: $e');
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

//   Future<void> _handleOrderPickup() async {
//     if (currentOrder == null) return;

//     setState(() {
//       isUpdatingStatus = true;
//     });

//     final provider = Provider.of<NewOrderProvider>(context, listen: false);

//     try {
//       final success = await provider.updateOrderStatus(
//         currentOrder!.order.id,
//         'PickedUp',
//       );

//       if (success) {
//         if (mounted) {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   OrderDeliveredModal(orderId: currentOrder!.order.id),
//             ),
//           );
//         }
//       } else {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(
//                 'Failed to update order status: ${provider.errorMessage}',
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
//     print('Order ID: ${widget.orderId}');

//     double _calculateTotalFromItems() {
//       if (currentOrder == null) return 0.0;

//       double total = 0.0;
//       for (var item in currentOrder!.order.orderItems) {
//         // Calculate: price × quantity for each item
//         total += (item.medicineId.mrp * item.quantity);
//       }

//       return total;
//     }

//     if (_isLoading) {
//       return Scaffold(
//         body: Container(
//           color: Colors.white,
//           child: const Center(
//             child: CircularProgressIndicator(color: Color(0xFF5931DD)),
//           ),
//         ),
//       );
//     }

//     if (errorMessage != null) {
//       return Scaffold(
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.error_outline, size: 64, color: Colors.grey),
//               SizedBox(height: 16),
//               Text(
//                 errorMessage!,
//                 style: TextStyle(fontSize: 16, color: Colors.grey[600]),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: _refreshOrderDetails,
//                 child: Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     if (currentOrder == null) {
//       return Scaffold(
//         body: const Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [SizedBox(height: 16), CircularProgressIndicator()],
//           ),
//         ),
//       );
//     }

//     final order = currentOrder!;

//     return Scaffold(
//       body: Stack(
//         children: [
//           GestureDetector(
//             onTap: () {
//               _openGoogleMaps(currentOrder?.order.userId.location);
//               // _openGoogleMaps(
//               //                         currentOrder?['order']['userId']['location'],
//               //                       );
//             },
//             child: Container(
//               width: double.infinity,
//               height: double.infinity,
//               child: Image.asset(
//                 'assets/mapimage.png',
//                 fit: BoxFit.cover,
//                 errorBuilder: (context, error, stackTrace) {
//                   return Container(
//                     color: Colors.grey[100],
//                     child: const Center(
//                       child: Icon(Icons.map, size: 50, color: Colors.grey),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),

//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               height: MediaQuery.of(context).padding.top + 50,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     Colors.white.withOpacity(0.9),
//                     Colors.white.withOpacity(0.7),
//                     Colors.transparent,
//                   ],
//                 ),
//               ),
//             ),
//           ),

//           // Back button
//           Positioned(
//             top: MediaQuery.of(context).padding.top + 60,
//             left: 16,
//             child: GestureDetector(
//               onTap: () {
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => const NavbarScreen(),
//                   ), // your first screen
//                   (Route<dynamic> route) => false, // remove all previous routes
//                 );
//               },
//               child: Container(
//                 padding: const EdgeInsets.all(9),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.9),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: const Icon(
//                   Icons.arrow_back_ios,
//                   color: Colors.black,
//                   size: 18,
//                 ),
//               ),
//             ),
//           ),

//           // Order Details button (floating on map)
//           Positioned(
//             bottom: MediaQuery.of(context).size.height * 0.55,
//             left: MediaQuery.of(context).size.width / 2 - 60,
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.1),
//                     blurRadius: 10,
//                     spreadRadius: 2,
//                   ),
//                 ],
//               ),
//               child: Text(
//                 'Order #${order.order.id.substring(order.order.id.length - 6)}',
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black,
//                 ),
//               ),
//             ),
//           ),

//           // Bottom sheet with order items
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               height: MediaQuery.of(context).size.height * 0.55,
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   topRight: Radius.circular(20),
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   // Handle bar
//                   Container(
//                     margin: const EdgeInsets.only(top: 8),
//                     width: 40,
//                     height: 4,
//                     decoration: BoxDecoration(
//                       color: Colors.grey[300],
//                       borderRadius: BorderRadius.circular(2),
//                     ),
//                   ),

//                   // Order info header
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Customer: ${order.order.userId.name}',
//                                 style: const TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                               Text(
//                                 'Phone: ${order.order.userId.mobile}',
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey[600],
//                                 ),
//                               ),

//                               // Text(
//                               //   'Total: ₹${order.order.totalAmount}',
//                               //   style: const TextStyle(
//                               //     fontSize: 14,
//                               //     fontWeight: FontWeight.w600,
//                               //     color: Color(0xFF5931DD),
//                               //   ),
//                               // ),
//                               Text(
//                                 'Total: ₹${_calculateTotalFromItems().toStringAsFixed(2)}',
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                   color: Color(0xFF5931DD),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 6,
//                           ),
//                           decoration: BoxDecoration(
//                             color: order.order.status == 'Pending'
//                                 ? Colors.orange.shade100
//                                 : Colors.green.shade100,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Text(
//                             order.order.status,
//                             style: TextStyle(
//                               fontSize: 12,
//                               fontWeight: FontWeight.w600,
//                               color: order.order.status == 'Pending'
//                                   ? Colors.orange.shade700
//                                   : Colors.green.shade700,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // Order items section
//                   Expanded(
//                     child: Container(
//                       margin: const EdgeInsets.symmetric(horizontal: 16),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             'Order Items',
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           const SizedBox(height: 12),

//                           // Order items list
//                           Expanded(
//                             child: ListView.builder(
//                               itemCount: order.order.orderItems.length,
//                               itemBuilder: (context, index) {
//                                 final item = order.order.orderItems[index];
//                                 return Container(
//                                   margin: const EdgeInsets.only(bottom: 12),
//                                   padding: const EdgeInsets.all(12),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(12),
//                                     border: Border.all(
//                                       color: Colors.grey[200]!,
//                                       width: 1,
//                                     ),
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       // Product image
//                                       Container(
//                                         width: 50,
//                                         height: 50,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(
//                                             8,
//                                           ),
//                                         ),
//                                         child: ClipRRect(
//                                           borderRadius: BorderRadius.circular(
//                                             8,
//                                           ),
//                                           child:
//                                               item.medicineId.images.isNotEmpty
//                                               ? Image.network(
//                                                   item.medicineId.images.first,
//                                                   fit: BoxFit.cover,
//                                                   errorBuilder:
//                                                       (
//                                                         context,
//                                                         error,
//                                                         stackTrace,
//                                                       ) {
//                                                         return _buildErrorImage();
//                                                       },
//                                                 )
//                                               : _buildErrorImage(),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 12),

//                                       // Product details
//                                       Expanded(
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Text(
//                                               item.medicineId.name,
//                                               style: const TextStyle(
//                                                 fontSize: 16,
//                                                 fontWeight: FontWeight.w600,
//                                                 color: Colors.black,
//                                               ),
//                                             ),
//                                             const SizedBox(height: 2),
//                                             Text(
//                                               '₹${item.medicineId.mrp}',
//                                               style: const TextStyle(
//                                                 fontSize: 14,
//                                                 color: Colors.grey,
//                                               ),
//                                             ),
//                                             const SizedBox(height: 2),
//                                             Text(
//                                               'Qty: ${item.quantity}',
//                                               style: TextStyle(
//                                                 fontSize: 12,
//                                                 color: Colors.grey[600],
//                                               ),
//                                             ),
//                                             Text(
//                                               'Pharmacy: ${item.medicineId.pharmacyId.name}',
//                                               style: TextStyle(
//                                                 fontSize: 12,
//                                                 color: Colors.grey[600],
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),

//                           // Notes section
//                           if (order.order.notes.isNotEmpty) ...[
//                             Container(
//                               margin: const EdgeInsets.only(bottom: 16),
//                               padding: const EdgeInsets.all(12),
//                               decoration: BoxDecoration(
//                                 color: Colors.grey[50],
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Icon(
//                                         Icons.edit_note,
//                                         color: Colors.grey[600],
//                                         size: 16,
//                                       ),
//                                       const SizedBox(width: 8),
//                                       Expanded(
//                                         child: Text(
//                                           order.order.notes,
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             color: Colors.grey[600],
//                                             height: 1.4,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],

//                           // Voice note section (if available)
//                           if (order.order.voiceNoteUrl.isNotEmpty) ...[
//                             Container(
//                               margin: const EdgeInsets.only(bottom: 16),
//                               padding: const EdgeInsets.all(12),
//                               decoration: BoxDecoration(
//                                 color: Colors.grey[50],
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: 24,
//                                     height: 24,
//                                     decoration: BoxDecoration(
//                                       color: Colors.purple,
//                                       borderRadius: BorderRadius.circular(4),
//                                     ),
//                                     child: const Icon(
//                                       Icons.play_arrow,
//                                       color: Colors.white,
//                                       size: 14,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 8),
//                                   const Expanded(
//                                     child: Text(
//                                       'Voice note available',
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         color: Colors.grey,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ],
//                       ),
//                     ),
//                   ),

//                   // Image upload section with location icon
//                   Container(
//                     width: double.infinity,
//                     margin: const EdgeInsets.only(
//                       left: 16,
//                       right: 16,
//                       bottom: 12,
//                     ),
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.grey[50],
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(
//                         color: _imageUploadedSuccessfully
//                             ? Colors.green.shade200
//                             : Colors.grey[300]!,
//                         width: 1.5,
//                       ),
//                     ),
//                     child: Row(
//                       children: [
//                         // Image upload button
//                         Expanded(
//                           child: GestureDetector(
//                             onTap:
//                                 _isUploadingImage || _imageUploadedSuccessfully
//                                 ? null
//                                 : _pickImage,
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 12,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: _imageUploadedSuccessfully
//                                     ? Colors.green.shade50
//                                     : Colors.white,
//                                 borderRadius: BorderRadius.circular(8),
//                                 border: Border.all(
//                                   color: _imageUploadedSuccessfully
//                                       ? Colors.green
//                                       : const Color(0xFF5931DD),
//                                   width: 1,
//                                 ),
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   if (_isUploadingImage)
//                                     const SizedBox(
//                                       width: 20,
//                                       height: 20,
//                                       child: CircularProgressIndicator(
//                                         strokeWidth: 2,
//                                         color: Color(0xFF5931DD),
//                                       ),
//                                     )
//                                   else
//                                     Icon(
//                                       _imageUploadedSuccessfully
//                                           ? Icons.check_circle
//                                           : Icons.camera_alt,
//                                       color: _imageUploadedSuccessfully
//                                           ? Colors.green
//                                           : const Color(0xFF5931DD),
//                                       size: 20,
//                                     ),
//                                   const SizedBox(width: 8),
//                                   Text(
//                                     _isUploadingImage
//                                         ? 'Uploading...'
//                                         : _imageUploadedSuccessfully
//                                         ? 'Image Uploaded'
//                                         : 'Upload Pickup Image',
//                                     style: TextStyle(
//                                       color: _imageUploadedSuccessfully
//                                           ? Colors.green
//                                           : const Color(0xFF5931DD),
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(width: 12),

//                         // Location icon (static for now)
//                         GestureDetector(
//                           onTap: () async {
//                             final result = await Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => LocationSearchScreen(
//                                   userId: order.order.userId.id.toString(),
//                                 ),
//                               ),
//                             );
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.all(12),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(8),
//                               border: Border.all(
//                                 color: Colors.grey[300]!,
//                                 width: 1,
//                               ),
//                             ),
//                             child: Icon(
//                               Icons.location_on,
//                               color: Colors.grey[600],
//                               size: 24,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // Order Pickup button (only visible after successful image upload)
//                   if (_imageUploadedSuccessfully)
//                     Container(
//                       width: double.infinity,
//                       margin: const EdgeInsets.only(
//                         left: 16,
//                         right: 16,
//                         bottom: 30,
//                       ),
//                       child: Stack(
//                         children: [
//                           // Fixed background button
//                           Container(
//                             padding: const EdgeInsets.all(4),
//                             height: 60,
//                             decoration: BoxDecoration(
//                               color: isUpdatingStatus
//                                   ? Colors.grey
//                                   : const Color(0xFF5931DD),
//                               borderRadius: BorderRadius.circular(35),
//                             ),
//                             child: Center(
//                               child: Text(
//                                 isUpdatingStatus
//                                     ? 'Updating...'
//                                     : 'Order Pickup',
//                                 style: const TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           // Dismissible white container only
//                           Dismissible(
//                             key: const ValueKey("orderPickupSwipe"),
//                             direction: DismissDirection.startToEnd,
//                             dismissThresholds: const {
//                               DismissDirection.startToEnd: 0.9,
//                             },
//                             confirmDismiss: (_) async {
//                               if (!isUpdatingStatus) {
//                                 _handleOrderPickup();
//                               }
//                               return false;
//                             },
//                             child: Align(
//                               alignment: Alignment.centerLeft,
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 20,
//                                   vertical: 16,
//                                 ),
//                                 margin: const EdgeInsets.all(4),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   borderRadius: BorderRadius.circular(30),
//                                 ),
//                                 child: isUpdatingStatus
//                                     ? const SizedBox(
//                                         width: 20,
//                                         height: 20,
//                                         child: CircularProgressIndicator(
//                                           strokeWidth: 2,
//                                           color: Colors.deepPurple,
//                                         ),
//                                       )
//                                     : const Icon(
//                                         Icons.keyboard_double_arrow_right,
//                                         color: Colors.deepPurple,
//                                         size: 20,
//                                       ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   // Container(
//                   //   width: double.infinity,
//                   //   margin: const EdgeInsets.only(
//                   //     left: 16,
//                   //     right: 16,
//                   //     bottom: 30,
//                   //   ),
//                   //   child: Dismissible(
//                   //     key: const ValueKey("orderPickupSwipe"),
//                   //     direction: DismissDirection.startToEnd,
//                   //     confirmDismiss: (_) async {
//                   //       if (!isUpdatingStatus) {
//                   //         _handleOrderPickup();
//                   //       }
//                   //       return false;
//                   //     },
//                   //     background: Container(
//                   //       decoration: BoxDecoration(
//                   //         color: const Color(0xFF5931DD),
//                   //         borderRadius: BorderRadius.circular(35),
//                   //       ),
//                   //       alignment: Alignment.centerLeft,
//                   //       padding: const EdgeInsets.only(left: 20),
//                   //       child: const Icon(
//                   //         Icons.keyboard_double_arrow_right,
//                   //         color: Colors.white,
//                   //         size: 28,
//                   //       ),
//                   //     ),
//                   //     child: Container(
//                   //       padding: const EdgeInsets.all(4),
//                   //       decoration: BoxDecoration(
//                   //         color: isUpdatingStatus
//                   //             ? Colors.grey
//                   //             : const Color(0xFF5931DD),
//                   //         borderRadius: BorderRadius.circular(35),
//                   //       ),
//                   //       child: Row(
//                   //         children: [
//                   //           Container(
//                   //             padding: const EdgeInsets.symmetric(
//                   //               horizontal: 20,
//                   //               vertical: 16,
//                   //             ),
//                   //             decoration: BoxDecoration(
//                   //               color: Colors.white,
//                   //               borderRadius: BorderRadius.circular(30),
//                   //             ),
//                   //             child: isUpdatingStatus
//                   //                 ? const SizedBox(
//                   //                     width: 20,
//                   //                     height: 20,
//                   //                     child: CircularProgressIndicator(
//                   //                       strokeWidth: 2,
//                   //                       color: Colors.deepPurple,
//                   //                     ),
//                   //                   )
//                   //                 : const Icon(
//                   //                     Icons.keyboard_double_arrow_right,
//                   //                     color: Colors.deepPurple,
//                   //                     size: 20,
//                   //                   ),
//                   //           ),
//                   //           Expanded(
//                   //             child: Center(
//                   //               child: Text(
//                   //                 isUpdatingStatus
//                   //                     ? 'Updating...'
//                   //                     : 'Order Pickup',
//                   //                 style: const TextStyle(
//                   //                   color: Colors.white,
//                   //                   fontSize: 16,
//                   //                   fontWeight: FontWeight.w600,
//                   //                 ),
//                   //               ),
//                   //             ),
//                   //           ),
//                   //         ],
//                   //       ),
//                   //     ),
//                   //   ),
//                   // ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildErrorImage() {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       child: const Center(
//         child: Icon(Icons.local_pharmacy, color: Colors.white, size: 25),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:medical_delivery_app/models/accepted_order_model.dart';
import 'package:medical_delivery_app/providers/new_order_provider.dart';
import 'package:medical_delivery_app/utils/helper_function.dart';
import 'package:medical_delivery_app/view/home/navbar_screen.dart';
import 'package:medical_delivery_app/view/locationsearch/location_search_screen.dart';
import 'package:provider/provider.dart';
import 'package:medical_delivery_app/widget/order_delivered_modal.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ConfirmOrderModal extends StatefulWidget {
  final String orderId;

  const ConfirmOrderModal({super.key, required this.orderId});

  @override
  State<ConfirmOrderModal> createState() => _ConfirmOrderModalState();
}

class _ConfirmOrderModalState extends State<ConfirmOrderModal> {
  AcceptedOrder? currentOrder;
  bool isUpdatingStatus = false;
  bool _isLoading = true;
  String? errorMessage;

  // Image upload related
  File? _pickupImage;
  bool _isUploadingImage = false;
  bool _imageUploadedSuccessfully = false;
  final ImagePicker _picker = ImagePicker();

  String riderid = '';
  static const String baseUrl = "http://31.97.206.144:7021/api/rider";

  @override
  void initState() {
    super.initState();
    _resetState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadRiderData();
      await _loadOrderDetails();
    });
  }

  Future<void> _loadRiderData() async {
    final rider = await SharedPreferenceService.getRiderData();
    if (rider != null) {
      setState(() {
        riderid = rider.id;
      });
      print('Loaded rider data: ${rider.name}, Status: ${rider.status}');
    }
  }

  void _resetState() {
    currentOrder = null;
    _isLoading = true;
    isUpdatingStatus = false;
    errorMessage = null;
    _pickupImage = null;
    _isUploadingImage = false;
    _imageUploadedSuccessfully = false;
  }

  @override
  void didUpdateWidget(ConfirmOrderModal oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.orderId != widget.orderId) {
      _resetState();
      _loadOrderDetails();
    }
  }

  Future<void> _loadOrderDetails() async {
    setState(() {
      _isLoading = true;
      errorMessage = null;
    });

    try {
      print('API URL: $baseUrl/acceptedorders/$riderid');
      final response = await http.get(
        Uri.parse('$baseUrl/acceptedorders/$riderid'),
        headers: {'Content-Type': 'application/json'},
      );

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        if (responseData.containsKey('acceptedOrders')) {
          final List<dynamic> acceptedOrdersList =
              responseData['acceptedOrders'];

          final orderData = acceptedOrdersList.firstWhere(
            (order) => order['order']['_id'] == widget.orderId,
            orElse: () => null,
          );

          if (orderData != null) {
            currentOrder = AcceptedOrder.fromJson(orderData);
          } else {
            errorMessage = 'Order not found';
          }
        } else if (responseData.containsKey('acceptedOrder')) {
          final orderData = responseData['acceptedOrder'];
          if (orderData['order']['_id'] == widget.orderId) {
            currentOrder = AcceptedOrder.fromJson(orderData);
          } else {
            errorMessage = 'Order not found';
          }
        } else {
          errorMessage = 'Invalid response format';
        }
      } else {
        errorMessage = 'Failed to load order: ${response.statusCode}';
      }
    } catch (e) {
      print('Error loading order details: $e');
      errorMessage = 'Network error: $e';
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _refreshOrderDetails() async {
    await _loadOrderDetails();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        setState(() {
          _pickupImage = File(pickedFile.path);
        });
        await _uploadPickupImage();
      }
    } catch (e) {
      print('Error picking image: $e');
      _showErrorSnackbar('Failed to pick image: $e');
    }
  }

  Future<void> _uploadPickupImage() async {
    if (_pickupImage == null) return;

    setState(() {
      _isUploadingImage = true;
    });
     
    
    try {

      final url = Uri.parse(
        'http://31.97.206.144:7021/api/rider/upload-medicine-proof/$riderid/${widget.orderId}',
      );
      var request = http.MultipartRequest('POST', url);

      request.fields['orderId'] = widget.orderId;
      request.fields['riderId'] = riderid;

      request.files.add(
        await http.MultipartFile.fromPath('image', _pickupImage!.path),
      );

      print('--- Upload Request ---');
      print('URL: $url');
      print('Fields: ${request.fields}');
      print('----------------------');

      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      print('--- Upload Response ---');
      print('Status: ${response.statusCode}');
      print('Body: $responseBody');
      print('------------------------');

      if (response.statusCode == 200) {
        setState(() {
          _imageUploadedSuccessfully = true;
        });
        _showSuccessSnackbar('Pickup image uploaded successfully!');
      } else {
        throw Exception(
          'Upload failed: ${response.statusCode} - $responseBody',
        );
      }
    } catch (e) {
      print('Error uploading image: $e');
      _showErrorSnackbar('Failed to upload image: $e');
      setState(() {
        _pickupImage = null;
      });
    } finally {
      if (mounted) {
        setState(() {
          _isUploadingImage = false;
        });
      }
    }
  }

  void _showSuccessSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: EdgeInsets.all(16),
      ),
    );
  }

  // Future<void> _openGoogleMaps(dynamic location) async {
  //   try {
  //     print('=== LOCATION DEBUG INFO ===');
  //     print('Location type: ${location.runtimeType}');
  //     print('Location: $location');

  //     // Try to get coordinates - handle both 'coordinates' and 'cordinates'
  //     List<dynamic>? coords;

  //     if (location != null) {
  //       if (location.coordinates != null) {
  //         coords = location.coordinates;
  //       } else if (location.cordinates != null) {
  //         coords = location.cordinates;
  //       }
  //     }

  //     print('Coordinates: $coords');
  //     print('===========================');

  //     if (coords != null && coords.length >= 2) {
  //       final double latitude = coords[1].toDouble();
  //       final double longitude = coords[0].toDouble();

  //       print('Lat: $latitude, Lng: $longitude');

  //       final String googleMapsUrl =
  //           'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';

  //       final String googleMapsAppUrl = 'google.navigation:q=$latitude,$longitude';

  //       bool launched = false;

  //       try {
  //         if (await canLaunchUrl(Uri.parse(googleMapsAppUrl))) {
  //           launched = await launchUrl(
  //             Uri.parse(googleMapsAppUrl),
  //             mode: LaunchMode.externalApplication,
  //           );
  //         }
  //       } catch (e) {
  //         print('Could not launch Google Maps app: $e');
  //       }

  //       if (!launched) {
  //         try {
  //           if (await canLaunchUrl(Uri.parse(googleMapsUrl))) {
  //             launched = await launchUrl(
  //               Uri.parse(googleMapsUrl),
  //               mode: LaunchMode.externalApplication,
  //             );
  //           }
  //         } catch (e) {
  //           print('Could not launch Google Maps web: $e');
  //         }
  //       }

  //       if (!launched) {
  //         _showErrorSnackbar(
  //           'Could not open Google Maps. Please check if you have Google Maps installed.',
  //         );
  //       }
  //     } else {
  //       print('Invalid coordinates: $coords');
  //       _showErrorSnackbar('Location coordinates are not available.');
  //     }
  //   } catch (e) {
  //     print('Failed to open Google Maps: $e');
  //     _showErrorSnackbar('Failed to open Google Maps: $e');
  //   }
  // }

  Future<void> _openGoogleMaps(double latitude, double longitude) async {
    try {
      print('=== OPENING GOOGLE MAPS ===');
      print('Latitude: $latitude');
      print('Longitude: $longitude');
      print('===========================');

      final String googleMapsUrl =
          'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';

      final String googleMapsAppUrl =
          'google.navigation:q=$latitude,$longitude';

      bool launched = false;

      // Try to launch Google Maps app first
      try {
        if (await canLaunchUrl(Uri.parse(googleMapsAppUrl))) {
          launched = await launchUrl(
            Uri.parse(googleMapsAppUrl),
            mode: LaunchMode.externalApplication,
          );
        }
      } catch (e) {
        print('Could not launch Google Maps app: $e');
      }

      // If app launch failed, try web URL
      if (!launched) {
        try {
          if (await canLaunchUrl(Uri.parse(googleMapsUrl))) {
            launched = await launchUrl(
              Uri.parse(googleMapsUrl),
              mode: LaunchMode.externalApplication,
            );
          }
        } catch (e) {
          print('Could not launch Google Maps web: $e');
        }
      }

      if (!launched) {
        _showErrorSnackbar(
          'Could not open Google Maps. Please check if you have Google Maps installed.',
        );
      }
    } catch (e) {
      print('Failed to open Google Maps: $e');
      _showErrorSnackbar('Failed to open Google Maps: $e');
    }
  }

  Map<String, double>? _getPharmacyCoordinates() {
    if (currentOrder == null || currentOrder!.order.orderItems.isEmpty) {
      return null;
    }

    // Get the first item with a valid medicineId and pharmacy
    for (var item in currentOrder!.order.orderItems) {
      if (item.medicineId != null && item.medicineId!.pharmacyId != null) {
        final pharmacy = item.medicineId!.pharmacyId;

        return {'latitude': pharmacy.latitude, 'longitude': pharmacy.longitude};
      }
    }

    return null;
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

  // Future<void> _handleOrderPickup() async {
  //   if (currentOrder == null) return;

  //   setState(() {
  //     isUpdatingStatus = true;
  //   });

  //   final provider = Provider.of<NewOrderProvider>(context, listen: false);

  //   try {
  //     final success = await provider.updateOrderStatus(
  //       currentOrder!.order.id,
  //       'PickedUp',
       
        

  //     );

  //     if (success) {
  //       if (mounted) {
  //         Navigator.pushReplacement(
  //           context,
  //           MaterialPageRoute(
  //             builder: (context) =>
  //                 OrderDeliveredModal(orderId: currentOrder!.order.id),
  //           ),
  //         );
  //       }
  //     } else {
  //       if (mounted) {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           SnackBar(
  //             content: Text(
  //               'Failed to update order status: ${provider.errorMessage}',
  //             ),
  //             backgroundColor: Colors.red,
  //           ),
  //         );
  //       }
  //     }
  //   } catch (e) {
  //     if (mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
  //       );
  //     }
  //   } finally {
  //     if (mounted) {
  //       setState(() {
  //         isUpdatingStatus = false;
  //       });
  //     }
  //   }
  // }



  Future<void> _handleOrderPickup() async {
  if (currentOrder == null) return;

  setState(() {
    isUpdatingStatus = true;
  });

  final provider = Provider.of<NewOrderProvider>(context, listen: false);

  try {
    // Extract pharmacy ID from the first order item's medicine
    // Filter out coupon items (where medicineId is null)
    final orderItemsWithMedicine = currentOrder!.order.orderItems
        .where((item) => item.medicineId != null)
        .toList();

    if (orderItemsWithMedicine.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No valid pharmacy found for this order'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    // Get pharmacy ID from the first medicine item
    final pharmacyId = orderItemsWithMedicine.first.medicineId!.pharmacyId;

    final success = await provider.updateOrderStatus(
      currentOrder!.order.id,
      'PickedUp',
      pharmacyId.toString(),
    );

    if (success) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                OrderDeliveredModal(orderId: currentOrder!.order.id),
          ),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to update order status: ${provider.errorMessage}',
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

  double _calculateTotalFromItems() {
    if (currentOrder == null) return 0.0;

    double total = 0.0;
    for (var item in currentOrder!.order.orderItems) {
      // ✅ FIX: Check if medicineId exists (not a coupon item)
      if (item.medicineId != null) {
        total += (item.medicineId!.mrp * item.quantity);
      }
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: Container(
          color: Colors.white,
          child: const Center(
            child: CircularProgressIndicator(color: Color(0xFF5931DD)),
          ),
        ),
      );
    }

    if (errorMessage != null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon(Icons.error_outline, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              // Text(
              //   errorMessage!,
              //   style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              //   textAlign: TextAlign.center,
              // ),
               Text(
                'No order found for this rider',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              // ElevatedButton(
              //   onPressed: _refreshOrderDetails,
              //   child: Text('Retry'),
              // ),
            ],
          ),
        ),
      );
    }

    if (currentOrder == null) {
      return Scaffold(body: const Center(child: CircularProgressIndicator()));
    }

    final order = currentOrder!;

    String _getPharmacyName() {
      if (currentOrder == null || currentOrder!.order.orderItems.isEmpty) {
        return 'Not Available';
      }

      // Get the first item with a valid medicineId and pharmacy
      for (var item in currentOrder!.order.orderItems) {
        if (item.medicineId != null && item.medicineId!.pharmacyId != null) {
          return item.medicineId!.pharmacyId.name;
        }
      }

      return 'Not Available';
    }

    String _getPharmacyAddress() {
      if (currentOrder == null || currentOrder!.order.orderItems.isEmpty) {
        return 'Not Available';
      }

      // Get the first item with a valid medicineId and pharmacy
      for (var item in currentOrder!.order.orderItems) {
        if (item.medicineId != null && item.medicineId!.pharmacyId != null) {
          final pharmacy = item.medicineId!.pharmacyId;
          return '${pharmacy.address}';
        }
      }

      return 'Not Available';
    }

    String _getPharmacyDescription() {
      if (currentOrder == null || currentOrder!.order.orderItems.isEmpty) {
        return 'Not Available';
      }

      // Get the first item with a valid medicineId and pharmacy
      for (var item in currentOrder!.order.orderItems) {
        if (item.medicineId != null && item.medicineId!.pharmacyId != null) {
          final pharmacy = item.medicineId!;
          return '${pharmacy.description}';
        }
      }

      return 'Not Available';
    }

    String _getPharmacyContact() {
      if (currentOrder == null || currentOrder!.order.orderItems.isEmpty) {
        return 'Not Available';
      }

      // Get the first item with a valid medicineId and pharmacy
      for (var item in currentOrder!.order.orderItems) {
        if (item.medicineId != null && item.medicineId!.pharmacyId != null) {
          final pharmacy = item.medicineId!.pharmacyId;
          return '${pharmacy.vendorPhone}';
        }
      }

      return 'Not Available';
    }

    return Scaffold(
      body: Stack(
        children: [
          GestureDetector(
            onTap: () {
              final pharmacyCoords = _getPharmacyCoordinates();
              if (pharmacyCoords != null) {
                // Navigate to pharmacy location
                _openGoogleMaps(
                  pharmacyCoords['latitude']!,
                  pharmacyCoords['longitude']!,
                );
              } else {
                // Fallback to user location if pharmacy not available
                final userLocation = currentOrder?.order.userId.location;
                if (userLocation != null &&
                    userLocation.coordinates.length >= 2) {
                  _openGoogleMaps(
                    userLocation.coordinates[1], // latitude
                    userLocation.coordinates[0], // longitude
                  );
                } else {
                  _showErrorSnackbar('Location not available');
                }
              }
            },
            // onTap: () {
            //   _openGoogleMaps(currentOrder?.order.userId.location);
            // },
            child: Container(
              width: double.infinity,
              height: double.infinity,
              child: Image.asset(
                'assets/mapimage.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[100],
                    child: const Center(
                      child: Icon(Icons.map, size: 50, color: Colors.grey),
                    ),
                  );
                },
              ),
            ),
          ),

          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).padding.top + 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.9),
                    Colors.white.withOpacity(0.7),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: MediaQuery.of(context).padding.top + 60,
            left: 16,
            child: GestureDetector(
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const NavbarScreen()),
                  (Route<dynamic> route) => false,
                );
              },
              child: Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.black,
                  size: 18,
                ),
              ),
            ),
          ),

          Positioned(
            bottom: MediaQuery.of(context).size.height * 0.55,
            left: MediaQuery.of(context).size.width / 2 - 60,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Text(
                'Order #${order.order.id.substring(order.order.id.length - 6)}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.55,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Pharmacy Name: ${_getPharmacyName()}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'address: ${_getPharmacyAddress()}',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: const Color.fromARGB(255, 27, 27, 27),
                                ),
                              ),
                              Text(
                                'Description: ${_getPharmacyDescription()}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color.fromARGB(255, 27, 27, 28),
                                ),
                              ),

                              Text(
                                'Contact: ${_getPharmacyContact().isNotEmpty ? _getPharmacyContact() : 'N/A'}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color.fromARGB(255, 27, 27, 28),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: order.order.status == 'Pending'
                                ? Colors.orange.shade100
                                : Colors.green.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            order.order.status,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: order.order.status == 'Pending'
                                  ? Colors.orange.shade700
                                  : Colors.green.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Order Items',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),

                          Expanded(
                            child: ListView.builder(
                              itemCount: order.order.orderItems.length,
                              itemBuilder: (context, index) {
                                final item = order.order.orderItems[index];

                                // ✅ FIX: Skip coupon items (items without medicineId)
                                if (item.medicineId == null) {
                                  return const SizedBox.shrink();
                                }

                                return Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.grey[200]!,
                                      width: 1,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 50,
                                        height: 50,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child:
                                              item.medicineId!.images.isNotEmpty
                                              ? Image.network(
                                                  item.medicineId!.images.first,
                                                  fit: BoxFit.cover,
                                                  errorBuilder:
                                                      (
                                                        context,
                                                        error,
                                                        stackTrace,
                                                      ) {
                                                        return _buildErrorImage();
                                                      },
                                                )
                                              : _buildErrorImage(),
                                        ),
                                      ),
                                      const SizedBox(width: 12),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.medicineId!.name,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              '₹${item.medicineId!.mrp}',
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.grey,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              'Qty: ${item.quantity}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                            Text(
                                              'Pharmacy: ${item.medicineId!.pharmacyId.name}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),

                          if (order.order.notes.isNotEmpty) ...[
                            Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.edit_note,
                                    color: Colors.grey[600],
                                    size: 16,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      order.order.notes,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                      bottom: 12,
                    ),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _imageUploadedSuccessfully
                            ? Colors.green.shade200
                            : Colors.grey[300]!,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap:
                                _isUploadingImage || _imageUploadedSuccessfully
                                ? null
                                : _pickImage,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: _imageUploadedSuccessfully
                                    ? Colors.green.shade50
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: _imageUploadedSuccessfully
                                      ? Colors.green
                                      : const Color(0xFF5931DD),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (_isUploadingImage)
                                    const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Color(0xFF5931DD),
                                      ),
                                    )
                                  else
                                    Icon(
                                      _imageUploadedSuccessfully
                                          ? Icons.check_circle
                                          : Icons.camera_alt,
                                      color: _imageUploadedSuccessfully
                                          ? Colors.green
                                          : const Color(0xFF5931DD),
                                      size: 20,
                                    ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _isUploadingImage
                                        ? 'Uploading...'
                                        : _imageUploadedSuccessfully
                                        ? 'Image Uploaded'
                                        : 'Upload Pickup Image',
                                    style: TextStyle(
                                      color: _imageUploadedSuccessfully
                                          ? Colors.green
                                          : const Color(0xFF5931DD),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        GestureDetector(
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LocationSearchScreen(
                                  userId: order.order.userId.id.toString(),
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.grey[300]!,
                                width: 1,
                              ),
                            ),
                            child: Icon(
                              Icons.location_on,
                              color: Colors.grey[600],
                              size: 24,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (_imageUploadedSuccessfully)
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(
                        left: 16,
                        right: 16,
                        bottom: 30,
                      ),
                      child: Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            height: 60,
                            decoration: BoxDecoration(
                              color: isUpdatingStatus
                                  ? Colors.grey
                                  : const Color(0xFF5931DD),
                              borderRadius: BorderRadius.circular(35),
                            ),
                            child: Center(
                              child: Text(
                                isUpdatingStatus
                                    ? 'Updating...'
                                    : 'Order Pickup',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          Dismissible(
                            key: const ValueKey("orderPickupSwipe"),
                            direction: DismissDirection.startToEnd,
                            dismissThresholds: const {
                              DismissDirection.startToEnd: 0.9,
                            },
                            confirmDismiss: (_) async {
                              if (!isUpdatingStatus) {
                                _handleOrderPickup();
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
                                child: isUpdatingStatus
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.deepPurple,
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorImage() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Icon(Icons.local_pharmacy, color: Colors.white, size: 25),
      ),
    );
  }
}
