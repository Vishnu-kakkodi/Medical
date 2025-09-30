// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/models/accepted_order_model.dart';
// import 'package:medical_delivery_app/providers/new_order_provider.dart';
// import 'package:provider/provider.dart';
// import 'package:medical_delivery_app/widget/order_delivered_modal.dart';
// import 'package:medical_delivery_app/providers/accept_pickup_provider.dart';
// import 'package:url_launcher/url_launcher.dart';
// // import 'package:medical_delivery_app/models/accept_pickup_model.dart';

// class ConfirmOrderModal extends StatefulWidget {
//   final String orderId;
//   // final String?status;

//   const ConfirmOrderModal({super.key, required this.orderId,});

//   @override
//   State<ConfirmOrderModal> createState() => _ConfirmOrderModalState();
// }

// class _ConfirmOrderModalState extends State<ConfirmOrderModal> {
//   AcceptedOrder? currentOrder;
//   bool isUpdatingStatus = false;
//    bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _resetState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _loadOrderDetails();
//     });
//   }


//   void _resetState(){
//      currentOrder = null;
//     _isLoading = true;
//     isUpdatingStatus = false;
//   }


//    @override
//   void didUpdateWidget(ConfirmOrderModal oldWidget) {
//     super.didUpdateWidget(oldWidget);
    
//     // If the orderId changes, reset state and reload
//     if (oldWidget.orderId != widget.orderId) {
//       _resetState();
//       _loadOrderDetails();
//     }
//   }

//   void _loadOrderDetails()async {

//       setState(() {
//       _isLoading = true;
//     });
//     final provider = Provider.of<AcceptPickupProvider>(context, listen: false);
//     currentOrder = provider.getOrderById(widget.orderId);

//     if (currentOrder == null) {


//       try{
//           await provider.refreshData();
//            await Future.delayed(const Duration(milliseconds: 500));
        
//         // Check again after refresh
//         currentOrder = provider.getOrderById(widget.orderId);
//       }
//       catch (e) {
//         print('Error loading order details: $e');
//       }
//       // If order not found locally, refresh data
//       // provider.refreshData();
//     }

//     if (mounted) {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }



//   Future<void> _openGoogleMaps(location) async {
//     try {
//       // Enhanced debugging for location object
//       print('=== LOCATION DEBUG INFO ===');
//       print('Location object type: ${location.runtimeType}');
//       print('Location object: $location');
      
//       // Try to access coordinates only (since we know other properties don't exist)
//       try {
//         if (location != null) {
//           // Try both possible property names for coordinates
//           var coords = location.coordinates ?? location.cordinates;
//           print('Location coordinates: $coords');
          
//           // Try to access other potential properties safely
//           try { print('Location toString: ${location.toString()}'); } catch (_) {}
//         }
//       } catch (e) {
//         print('Error accessing location properties: $e');
//       }
//       print('===========================');

//       // Check for coordinates (handle both possible spellings)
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

//         // Try different approaches for launching maps
//         try {
//           print('hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh');
//           // First try the Google Maps app URL scheme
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

//         // If app didn't launch, try web version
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

//         // Final fallback - try platform default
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
//         _showErrorSnackbar('Location coordinates are not available or invalid.');
//       }
//     } catch (e) {
//       print('Failed to open Google Maps: $e');
//       _showErrorSnackbar('Failed to open Google Maps: $e');
//     }
//   }


//           void _showErrorSnackbar(String message) {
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
//           Navigator.push(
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
//     print('orderr idddddddddddddddddddddddddddd${widget.orderId}');
//         // print('statusssssssssssssssssssssssssssss${widget.status}');

//     return Consumer<AcceptPickupProvider>(
//       builder: (context, provider, child) {
//         // Get the latest order data
//         // final order = provider.getOrderById(widget.orderId);

//         // if (provider.isLoading && order == null) {
//         //   return Scaffold(
//         //     body: Container(
//         //       color: Colors.white,
//         //       child: const Center(
//         //         child: CircularProgressIndicator(color: Color(0xFF5931DD)),
//         //       ),
//         //     ),
//         //   );
//         // }

//           if (_isLoading) {
//           return Scaffold(
//             body: Container(
//               color: Colors.white,
//               child: const Center(
//                 child: CircularProgressIndicator(color: Color(0xFF5931DD)),
//               ),
//             ),
//           );
//         }


//          final order = provider.getOrderById(widget.orderId) ?? currentOrder;

//         if (order == null) {
//           return Scaffold(
//             // appBar: AppBar(
//             //   title: const Text('Order Not Found'),
//             //   backgroundColor: Colors.white,
//             //   foregroundColor: Colors.black,
//             //   elevation: 0,
//             // ),
//             body: const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Icon(Icons.error_outline, size: 64, color: Colors.grey),
//                   SizedBox(height: 16),
//                   CircularProgressIndicator(),
//                   // Text(
//                   //   'Order not found',
//                   //   style: TextStyle(
//                   //     fontSize: 18,
//                   //     fontWeight: FontWeight.w600,
//                   //     color: Colors.grey,
//                   //   ),
//                   // ),
//                 ],
//               ),
//             ),
//           );
//         }

//         currentOrder = order;

//         return Scaffold(
//           body: Stack(
//             children: [
//               Container(
//                 width: double.infinity,
//                 height: double.infinity,
//                 child: Image.asset(
//                   'assets/mapimage.png',
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) {
//                     return Container(
//                       color: Colors.grey[100],
//                       child: const Center(
//                         child: Icon(Icons.map, size: 50, color: Colors.grey),
//                       ),
//                     );
//                   },
//                 ),
//               ),

//               Positioned(
//                 top: 0,
//                 left: 0,
//                 right: 0,
//                 child: Container(
//                   height: MediaQuery.of(context).padding.top + 50,
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         Colors.white.withOpacity(0.9),
//                         Colors.white.withOpacity(0.7),
//                         Colors.transparent,
//                       ],
//                     ),
//                   ),
//                 ),
//               ),

//               // Back button
//               Positioned(
//                 top: MediaQuery.of(context).padding.top + 60,
//                 left: 16,
//                 child: GestureDetector(
//                   onTap: () => Navigator.pop(context),
//                   child: Container(
//                     padding: const EdgeInsets.all(9),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.9),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Icon(
//                       Icons.arrow_back_ios,
//                       color: Colors.black,
//                       size: 18,
//                     ),
//                   ),
//                 ),
//               ),

//               // Order Details button (floating on map)
//               Positioned(
//                 bottom: MediaQuery.of(context).size.height * 0.55,
//                 left: MediaQuery.of(context).size.width / 2 - 60,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 20,
//                     vertical: 10,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(20),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.1),
//                         blurRadius: 10,
//                         spreadRadius: 2,
//                       ),
//                     ],
//                   ),
//                   child: Text(
//                     'Order #${order.order.id.substring(order.order.id.length - 6)}',
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black,
//                     ),
//                   ),
//                 ),
//               ),

//               // Bottom sheet with order items
//               Positioned(
//                 bottom: 0,
//                 left: 0,
//                 right: 0,
//                 child: Container(
//                   height: MediaQuery.of(context).size.height * 0.55,
//                   decoration: const BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(20),
//                       topRight: Radius.circular(20),
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//                       // Handle bar
//                       Container(
//                         margin: const EdgeInsets.only(top: 8),
//                         width: 40,
//                         height: 4,
//                         decoration: BoxDecoration(
//                           color: Colors.grey[300],
//                           borderRadius: BorderRadius.circular(2),
//                         ),
//                       ),

//                       // Order info header
//                       Container(
//                         padding: const EdgeInsets.all(16),
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     'Customer: ${order.order.userId.name}',
//                                     style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                   Text(
//                                     'Phone: ${order.order.userId.mobile}',
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.grey[600],
//                                     ),
//                                   ),
//                                   Text(
//                                     'Total: ₹${order.order.totalAmount}',
//                                     style: const TextStyle(
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w600,
//                                       color: Color(0xFF5931DD),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 12,
//                                 vertical: 6,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: order.order.status == 'Pending'
//                                     ? Colors.orange.shade100
//                                     : Colors.green.shade100,
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: Text(
//                                 order.order.status,
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.w600,
//                                   color: order.order.status == 'Pending'
//                                       ? Colors.orange.shade700
//                                       : Colors.green.shade700,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       // Order items section
//                       Expanded(
//                         child: Container(
//                           margin: const EdgeInsets.symmetric(horizontal: 16),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 'Order Items',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                               const SizedBox(height: 12),

//                               // Order items list
//                               Expanded(
//                                 child: ListView.builder(
//                                   itemCount: order.order.orderItems.length,
//                                   itemBuilder: (context, index) {
//                                     final item = order.order.orderItems[index];
//                                     return Container(
//                                       margin: const EdgeInsets.only(bottom: 12),
//                                       padding: const EdgeInsets.all(12),
//                                       decoration: BoxDecoration(
//                                         color: Colors.white,
//                                         borderRadius: BorderRadius.circular(12),
//                                         border: Border.all(
//                                           color: Colors.grey[200]!,
//                                           width: 1,
//                                         ),
//                                       ),
//                                       child: Row(
//                                         children: [
//                                           // Product image
//                                           Container(
//                                             width: 50,
//                                             height: 50,
//                                             decoration: BoxDecoration(
//                                               borderRadius:
//                                                   BorderRadius.circular(8),
//                                             ),
//                                             child: ClipRRect(
//                                               borderRadius:
//                                                   BorderRadius.circular(8),
//                                               child:
//                                                   item
//                                                       .medicineId
//                                                       .images
//                                                       .isNotEmpty
//                                                   ? Image.network(
//                                                       item
//                                                           .medicineId
//                                                           .images
//                                                           .first,
//                                                       fit: BoxFit.cover,
//                                                       errorBuilder:
//                                                           (
//                                                             context,
//                                                             error,
//                                                             stackTrace,
//                                                           ) {
//                                                             return _buildErrorImage();
//                                                           },
//                                                     )
//                                                   : _buildErrorImage(),
//                                             ),
//                                           ),
//                                           const SizedBox(width: 12),

//                                           // Product details
//                                           Expanded(
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 Text(
//                                                   item.medicineId.name,
//                                                   style: const TextStyle(
//                                                     fontSize: 16,
//                                                     fontWeight: FontWeight.w600,
//                                                     color: Colors.black,
//                                                   ),
//                                                 ),
//                                                 const SizedBox(height: 2),
//                                                 Text(
//                                                   '₹${item.medicineId.mrp}',
//                                                   style: const TextStyle(
//                                                     fontSize: 14,
//                                                     color: Colors.grey,
//                                                   ),
//                                                 ),
//                                                 const SizedBox(height: 2),
//                                                 Text(
//                                                   'Qty: ${item.quantity}',
//                                                   style: TextStyle(
//                                                     fontSize: 12,
//                                                     color: Colors.grey[600],
//                                                   ),
//                                                 ),
//                                                 Text(
//                                                   'Pharmacy: ${item.medicineId.pharmacyId.name}',
//                                                   style: TextStyle(
//                                                     fontSize: 12,
//                                                     color: Colors.grey[600],
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ),

//                               // Notes section
//                               if (order.order.notes.isNotEmpty) ...[
//                                 Container(
//                                   margin: const EdgeInsets.only(bottom: 16),
//                                   padding: const EdgeInsets.all(12),
//                                   decoration: BoxDecoration(
//                                     color: Colors.grey[50],
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Row(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Icon(
//                                             Icons.edit_note,
//                                             color: Colors.grey[600],
//                                             size: 16,
//                                           ),
//                                           const SizedBox(width: 8),
//                                           Expanded(
//                                             child: Text(
//                                               order.order.notes,
//                                               style: TextStyle(
//                                                 fontSize: 12,
//                                                 color: Colors.grey[600],
//                                                 height: 1.4,
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],

//                               // Voice note section (if available)
//                               if (order.order.voiceNoteUrl.isNotEmpty) ...[
//                                 Container(
//                                   margin: const EdgeInsets.only(bottom: 16),
//                                   padding: const EdgeInsets.all(12),
//                                   decoration: BoxDecoration(
//                                     color: Colors.grey[50],
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       Container(
//                                         width: 24,
//                                         height: 24,
//                                         decoration: BoxDecoration(
//                                           color: Colors.purple,
//                                           borderRadius: BorderRadius.circular(
//                                             4,
//                                           ),
//                                         ),
//                                         child: const Icon(
//                                           Icons.play_arrow,
//                                           color: Colors.white,
//                                           size: 14,
//                                         ),
//                                       ),
//                                       const SizedBox(width: 8),
//                                       const Expanded(
//                                         child: Text(
//                                           'Voice note available',
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             color: Colors.grey,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ],
//                           ),
//                         ),
//                       ),

                     
//                       Container(
//                         width: double.infinity,
//                         margin: const EdgeInsets.only(
//                           left: 16,
//                           right: 16,
//                           bottom: 30,
//                         ),
//                         child: Dismissible(
//                           key: const ValueKey("orderPickupSwipe"),
//                           direction: DismissDirection
//                               .startToEnd, // swipe left to right
//                           confirmDismiss: (_) async {
//                             if (!isUpdatingStatus) {
//                               _handleOrderPickup();
//                             }
//                             return false; // ✅ keep widget in tree
//                           },
//                           background: Container(
//                             decoration: BoxDecoration(
//                               color: const Color(0xFF5931DD),
//                               borderRadius: BorderRadius.circular(35),
//                             ),
//                             alignment: Alignment.centerLeft,
//                             padding: const EdgeInsets.only(left: 20),
//                             child: const Icon(
//                               Icons.keyboard_double_arrow_right,
//                               color: Colors.white,
//                               size: 28,
//                             ),
//                           ),
//                           child: Container(
//                             padding: const EdgeInsets.all(4),
//                             decoration: BoxDecoration(
//                               color: isUpdatingStatus
//                                   ? Colors.grey
//                                   : const Color(0xFF5931DD),
//                               borderRadius: BorderRadius.circular(35),
//                             ),
//                             child: Row(
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 20,
//                                     vertical: 16,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(30),
//                                   ),
//                                   child: isUpdatingStatus
//                                       ? const SizedBox(
//                                           width: 20,
//                                           height: 20,
//                                           child: CircularProgressIndicator(
//                                             strokeWidth: 2,
//                                             color: Colors.deepPurple,
//                                           ),
//                                         )
//                                       : const Icon(
//                                           Icons.keyboard_double_arrow_right,
//                                           color: Colors.deepPurple,
//                                           size: 20,
//                                         ),
//                                 ),
//                                 Expanded(
//                                   child: Center(
//                                     child: Text(
//                                       isUpdatingStatus
//                                           ? 'Updating...'
//                                           : 'Order Pickup',
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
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
import 'package:provider/provider.dart';
import 'package:medical_delivery_app/widget/order_delivered_modal.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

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

  // Replace with your actual rider ID - you might get this from SharedPreferences or another provider
  String riderid = '';
  static const String baseUrl = "http://31.97.206.144:7021/api/rider";

@override
void initState() {
  super.initState();
  _resetState();

  // Run async tasks in sequence after the first frame
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    await _loadRiderData();     // ✅ first complete this
    await _loadOrderDetails();  // ✅ then only call order details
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

      print('bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb$baseUrl');
      print('riderrrrrrrrrrrrrrrrrrridddddddddddddddddddd$riderid');
      final response = await http.get(
        Uri.parse('$baseUrl/acceptedorders/${riderid.toString()}'),
        headers: {
          'Content-Type': 'application/json',
          // Add any authentication headers if needed
          // 'Authorization': 'Bearer $token',
        },
      );


            print('tttttttttttttttttttttttttttttttttttt${response.statusCode}');
            print('kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk${response.body}');


      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        
        // Check if the response contains accepted orders
        if (responseData.containsKey('acceptedOrders')) {
          final List<dynamic> acceptedOrdersList = responseData['acceptedOrders'];
          
          // Find the order with matching ID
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
          // Handle single order response format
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

  Future<void> _openGoogleMaps(location) async {
    try {
      print('=== LOCATION DEBUG INFO ===');
      print('Location object type: ${location.runtimeType}');
      print('Location object: $location');
      
      try {
        if (location != null) {
          var coords = location.coordinates ?? location.cordinates;
          print('Location coordinates: $coords');
          
          try { 
            print('Location toString: ${location.toString()}'); 
          } catch (_) {}
        }
      } catch (e) {
        print('Error accessing location properties: $e');
      }
      print('===========================');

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

        try {
          print('Attempting to launch Google Maps app...');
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

  Future<void> _handleOrderPickup() async {
    if (currentOrder == null) return;

    setState(() {
      isUpdatingStatus = true;
    });

    final provider = Provider.of<NewOrderProvider>(context, listen: false);

    try {
      final success = await provider.updateOrderStatus(
        currentOrder!.order.id,
        'PickedUp',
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

  @override
  Widget build(BuildContext context) {
    print('Order ID: ${widget.orderId}');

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
              Icon(Icons.error_outline, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                errorMessage!,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: _refreshOrderDetails,
                child: Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (currentOrder == null) {
      return Scaffold(
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 16),
              CircularProgressIndicator(),
            ],
          ),
        ),
      );
    }

    final order = currentOrder!;

    return Scaffold(
      body: Stack(
        children: [
          Container(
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

          // Back button
          Positioned(
            top: MediaQuery.of(context).padding.top + 60,
            left: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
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

          // Order Details button (floating on map)
          Positioned(
            bottom: MediaQuery.of(context).size.height * 0.55,
            left: MediaQuery.of(context).size.width / 2 - 60,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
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

          // Bottom sheet with order items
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

                  // Order info header
                  Container(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Customer: ${order.order.userId.name}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Phone: ${order.order.userId.mobile}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                              Text(
                                'Total: ₹${order.order.totalAmount}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF5931DD),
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

                  // Order items section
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

                          // Order items list
                          Expanded(
                            child: ListView.builder(
                              itemCount: order.order.orderItems.length,
                              itemBuilder: (context, index) {
                                final item = order.order.orderItems[index];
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
                                      // Product image
                                      Container(
                                        width: 50,
                                        height: 50,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: item
                                                  .medicineId
                                                  .images
                                                  .isNotEmpty
                                              ? Image.network(
                                                  item
                                                      .medicineId
                                                      .images
                                                      .first,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (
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

                                      // Product details
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.medicineId.name,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              '₹${item.medicineId.mrp}',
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
                                              'Pharmacy: ${item.medicineId.pharmacyId.name}',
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

                          // Notes section
                          if (order.order.notes.isNotEmpty) ...[
                            Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                ],
                              ),
                            ),
                          ],

                          // Voice note section (if available)
                          if (order.order.voiceNoteUrl.isNotEmpty) ...[
                            Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: Colors.purple,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Icon(
                                      Icons.play_arrow,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Expanded(
                                    child: Text(
                                      'Voice note available',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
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
                      bottom: 30,
                    ),
                    child: Dismissible(
                      key: const ValueKey("orderPickupSwipe"),
                      direction: DismissDirection.startToEnd,
                      confirmDismiss: (_) async {
                        if (!isUpdatingStatus) {
                          _handleOrderPickup();
                        }
                        return false;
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
                          color: isUpdatingStatus
                              ? Colors.grey
                              : const Color(0xFF5931DD),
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
                                        color: Colors.deepPurple,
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
                          ],
                        ),
                      ),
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