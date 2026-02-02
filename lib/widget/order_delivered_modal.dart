
// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/utils/helper_function.dart';
// import 'package:medical_delivery_app/view/chat/chat_screen.dart';
// import 'package:medical_delivery_app/view/home/navbar_screen.dart';
// import 'package:medical_delivery_app/widget/image_upload_widget.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class OrderDeliveredModal extends StatefulWidget {
//   final String orderId;

//   const OrderDeliveredModal({super.key, required this.orderId});

//   @override
//   State<OrderDeliveredModal> createState() => _OrderDeliveredModalState();
// }

// class _OrderDeliveredModalState extends State<OrderDeliveredModal> {
//   Map<String, dynamic>? currentOrder;
//   bool isUpdatingStatus = false;
//   bool isLoading = true;
//   String riderid = '';
//   String? selectedPaymentOption;
//   String? qrCodeUrl;
//   String? upiId;
//   bool isLoadingUpiInfo = false;

//   @override
//   void initState() {
//     super.initState();

//     // Run async tasks in sequence after the first frame
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       await _loadRiderData(); // ✅ first complete this
//       await _loadOrderData(); // ✅ then only call order details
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

//   Future<void> _loadOrderData() async {
//     if (widget.orderId != null) {
//       try {
//         setState(() {
//           isLoading = true;
//         });

//         final response = await http.get(
//           Uri.parse(
//             'http://31.97.206.144:7021/api/rider/pickeduporders/$riderid',
//           ),
//           headers: {'Content-Type': 'application/json'},
//         );

//         if (response.statusCode == 200) {
//           final data = json.decode(response.body);
//           final List<dynamic> pickedUpOrders = data['pickedUpOrders'] ?? [];

//           // Find the order with matching orderId
//           for (var orderData in pickedUpOrders) {
//             if (orderData['order']['_id'] == widget.orderId) {
//               currentOrder = orderData;
//               break;
//             }
//           }

//           // Debug: Print billing details
//           if (currentOrder != null) {
//             print('=== DEBUG BILLING DETAILS ===');
//             print(
//               'Total Items: ${currentOrder!['billingDetails']['totalItems']}',
//             );
//             print('Sub Total: ${currentOrder!['billingDetails']['subTotal']}');
//             print(
//               'Platform Fee: ${currentOrder!['billingDetails']['platformFee']}',
//             );
//             print(
//               'Delivery Charge: ${currentOrder!['billingDetails']['deliveryCharge']}',
//             );
//             print(
//               'Total Paid: ${currentOrder!['billingDetails']['totalPaid']}',
//             );
//             print(
//               'Order Total Amount: ${currentOrder!['order']['totalAmount']}',
//             );
//             print('============================');
//           } else {
//             print(
//               'Current order is null - Order not found in picked up orders',
//             );
//           }

//           setState(() {
//             isLoading = false;
//           });
//         } else {
//           print('Failed to load orders: ${response.statusCode}');
//           setState(() {
//             isLoading = false;
//           });
//         }
//       } catch (e) {
//         print('Error loading order data: $e');
//         setState(() {
//           isLoading = false;
//         });
//       }
//     }
//   }

//   Future<void> _loadUpiInfo() async {
//     setState(() {
//       isLoadingUpiInfo = true;
//     });

//     try {
//       final response = await http.get(
//         Uri.parse('http://31.97.206.144:7021/api/rider/upi-info'),
//         headers: {'Content-Type': 'application/json'},
//       );

//       print('UPI Info Response Status: ${response.statusCode}');
//       print('UPI Info Response Body: ${response.body}');

//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         setState(() {
//           qrCodeUrl = data['qrCodeUrl'];
//           upiId = data['upiId'];
//           isLoadingUpiInfo = false;
//         });
//         print('QR Code URL loaded: $qrCodeUrl');
//         print('UPI ID loaded: $upiId');
//       } else {
//         print('Failed to load UPI info: ${response.statusCode}');
//         setState(() {
//           isLoadingUpiInfo = false;
//         });
//         _showErrorSnackbar('Failed to load UPI information');
//       }
//     } catch (e) {
//       print('Error loading UPI info: $e');
//       setState(() {
//         isLoadingUpiInfo = false;
//       });
//       _showErrorSnackbar('Error loading UPI information: $e');
//     }
//   }

//   Future<void> _makePhoneCall(String phoneNumber) async {
//     final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
//     if (await canLaunchUrl(launchUri)) {
//       await launchUrl(launchUri);
//     } else {
//       throw 'Could not launch $launchUri';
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
//           var coords = location['coordinates'] ?? location['cordinates'];
//           print('Location coordinates: $coords');

//           // Try to access other potential properties safely
//           try {
//             print('Location toString: ${location.toString()}');
//           } catch (_) {}
//         }
//       } catch (e) {
//         print('Error accessing location properties: $e');
//       }
//       print('===========================');

//       // Check for coordinates (handle both possible spellings)
//       List<dynamic>? coords =
//           location?['coordinates'] ?? location?['cordinates'];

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

//   Future<void> _handleOrderDelivered() async {
//     if (widget.orderId == null) return;

//     // Validate payment method selection for COD orders
//     if ((currentOrder?['order']['paymentMethod'] ?? 'Online')
//             .toString()
//             .toLowerCase() !=
//         'online') {
//       if (selectedPaymentOption == null) {
//         _showErrorSnackbar('Please select a payment method');
//         return;
//       }
//     }

//     setState(() {
//       isUpdatingStatus = true;
//     });

//     try {
//       print("RiderId: $riderid");
//       print("Order Id: ${widget.orderId}");

//       // Get the total amount
//       double collectedAmount =
//           currentOrder?['order']['totalAmount']?.toDouble() ?? 0.0;

//       // Determine payment method type
//       String paymentMethodType;
//       if ((currentOrder?['order']['paymentMethod'] ?? 'Online')
//               .toString()
//               .toLowerCase() ==
//           'online') {
//         paymentMethodType = 'online';
//       } else {
//         paymentMethodType = selectedPaymentOption!.toLowerCase();
//       }

//       // Prepare payload
//       final payload = {
//         'collectedAmount': collectedAmount,
//         'paymentMethodType': paymentMethodType,
//       };

//       print("Payload: ${json.encode(payload)}");

//       // Call the deliver order API endpoint
//       final response = await http.put(
//         Uri.parse(
//           'http://31.97.206.144:7021/api/rider/deliver-order/$riderid/${widget.orderId}',
//         ),
//         headers: {'Content-Type': 'application/json'},
//         body: json.encode(payload),
//       );

//       print("Response status code: ${response.statusCode}");
//       print("Response body: ${response.body}");

//       if (response.statusCode == 200) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => NavbarScreen()),
//         );
//       } else {
//         final responseData = json.decode(response.body);
//         final errorMessage =
//             responseData['message'] ?? 'Failed to update order status';

//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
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
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
//           onPressed: () {
//             Navigator.pushAndRemoveUntil(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => const NavbarScreen(),
//               ), // your first screen
//               (Route<dynamic> route) => false, // remove all previous routes
//             );
//           },
//         ),
//         title: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(20),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.1),
//                 blurRadius: 8,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: const Text(
//             'Drop Details!',
//             style: TextStyle(
//               color: Colors.black,
//               fontSize: 16,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : SingleChildScrollView(
//               child: Column(
//                 children: [
//                   // Map area
//                   GestureDetector(
//                     onTap: () {
//                       _openGoogleMaps(
//                         currentOrder?['order']['userId']['location'],
//                       );
//                     },
//                     child: Container(
//                       height: 200,
//                       width: double.infinity,
//                       child: Image.asset(
//                         'assets/mapimage.png',
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Container(
//                             color: Colors.grey[300],
//                             child: const Center(
//                               child: Icon(
//                                 Icons.map,
//                                 size: 50,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ),

//                   // Main content
//                   Container(
//                     width: double.infinity,
//                     decoration: const BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.only(
//                         topLeft: Radius.circular(20),
//                         topRight: Radius.circular(20),
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Drop section
//                         Container(
//                           padding: const EdgeInsets.all(16),
//                           child: Row(
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 12,
//                                   vertical: 8,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(
//                                     0xFF5931DD,
//                                   ).withOpacity(0.1),
//                                   borderRadius: BorderRadius.circular(6),
//                                   border: Border.all(
//                                     color: const Color(
//                                       0xFF5931DD,
//                                     ).withOpacity(0.3),
//                                     width: 1,
//                                   ),
//                                 ),
//                                 child: Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Icon(
//                                       Icons.location_on_outlined,
//                                       color: const Color(0xFF5931DD),
//                                       size: 16,
//                                     ),
//                                     const SizedBox(width: 6),
//                                     const Text(
//                                       'Drop',
//                                       style: TextStyle(
//                                         color: Color(0xFF5931DD),
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         // Customer details
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 20),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               // Text(
//                               //   '${currentOrder?['order']['userId']['name'] ?? 'Customer Name'}',
//                               //   style: const TextStyle(
//                               //     fontSize: 18,
//                               //     fontWeight: FontWeight.bold,
//                               //     color: Colors.black,
//                               //   ),
//                               // ),
//                               Text(
//                                 currentOrder != null &&
//                                         currentOrder!['order'] != null &&
//                                         currentOrder!['order']['userId'] != null
//                                     ? '${currentOrder!['order']['userId']['name'] ?? 'Customer Name'}'
//                                     : 'Loading...',
//                                 style: const TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.black,
//                                 ),
//                               ),

//                               Text(
//                                 currentOrder != null &&
//                                         currentOrder!['order'] != null &&
//                                         currentOrder!['order']['userId'] != null
//                                     ? '${currentOrder!['order']['userId']['mobile'] ?? 'Customer Name'}'
//                                     : 'Loading...',
//                                 style: const TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 _buildFullAddress(),
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey[600],
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               Text(
//                                 'Order: ${currentOrder?['order']['_id'] ?? '123456789'}',
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey[600],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         SizedBox(height: 20),
//                         Align(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               GestureDetector(
//                                 onTap: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) => ImageUploadWidget(
//                                         userId: riderid,
//                                         orderId: widget.orderId,
//                                       ),
//                                     ),
//                                   );
//                                 },
//                                 child: Container(
//                                   padding: const EdgeInsets.all(
//                                     16,
//                                   ), // space inside circle
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     color: Colors.blue,
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.black26,
//                                         blurRadius: 6,
//                                         offset: Offset(0, 3),
//                                       ),
//                                     ],
//                                   ),
//                                   child: const Icon(
//                                     Icons.upload,
//                                     color: Colors.white,
//                                     size: 28,
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               const Text(
//                                 'Upload Proof',
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         const SizedBox(height: 20),

//                         // How To Reach section
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 20),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'How To Reach:',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                   color: Colors.grey[700],
//                                 ),
//                               ),
//                               const SizedBox(height: 12),

//                               // Action buttons
//                               Row(
//                                 children: [
//                                   // Expanded(
//                                   //   child: _buildActionButton(
//                                   //     icon: Icons.call,
//                                   //     label: 'Call',
//                                   //     onTap: () {
//                                   //       // _makePhoneCall('+919876543210');
//                                   //       // _showHelpModal(context);
//                                   //     },
//                                   //   ),
//                                   // ),
//                                   const SizedBox(width: 12),
//                                   Expanded(
//                                     child: _buildActionButton(
//                                       icon: Icons.chat_bubble_outline,
//                                       label: 'Chat',
//                                       onTap: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (context) => ChatScreen(
//                                               userId:
//                                                   currentOrder!['order']['userId']['_id'],
//                                               chatPartnerName:
//                                                   currentOrder!['order']['userId']['name'],
//                                               riderId:
//                                                   currentOrder!['order']['assignedRider'],
//                                               currentUserType: 'rider',
//                                             ),
//                                           ),
//                                         );
//                                       },
//                                     ),
//                                   ),
//                                   const SizedBox(width: 12),
//                                   Expanded(
//                                     child: _buildActionButton(
//                                       icon: Icons.map_outlined,
//                                       label: 'Map',
//                                       onTap: () {
//                                         _openGoogleMaps(
//                                           currentOrder?['order']['userId']['location'],
//                                         );
//                                       },
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),

//                         const SizedBox(height: 20),

//                         if ((currentOrder?['order']['paymentMethod'] ??
//                                     'Online')
//                                 .toString()
//                                 .toLowerCase() !=
//                             'online')
//                           // Payment status
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 20),
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 12,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFFF0F9F0),
//                                 borderRadius: BorderRadius.circular(8),
//                                 border: Border.all(
//                                   color: const Color(0xFFE0F2E0),
//                                   width: 1,
//                                 ),
//                               ),
//                               child:
//                                   (currentOrder?['order']['paymentMethod'] ??
//                                               'Online')
//                                           .toString()
//                                           .toLowerCase() ==
//                                       'online'
//                                   ? Row(
//                                       children: [
//                                         Container(
//                                           width: 20,
//                                           height: 20,
//                                           decoration: const BoxDecoration(
//                                             color: Colors.green,
//                                             shape: BoxShape.circle,
//                                           ),
//                                           child: const Icon(
//                                             Icons.check,
//                                             color: Colors.white,
//                                             size: 14,
//                                           ),
//                                         ),
//                                         const SizedBox(width: 12),
//                                         const Text(
//                                           'Bill Paid Through Online',
//                                           style: TextStyle(
//                                             fontSize: 14,
//                                             fontWeight: FontWeight.w500,
//                                             color: Colors.black,
//                                           ),
//                                         ),
//                                       ],
//                                     )
//                                   : Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         const Text(
//                                           "Choose Payment Method:",
//                                           style: TextStyle(
//                                             fontSize: 14,
//                                             fontWeight: FontWeight.w600,
//                                           ),
//                                         ),
//                                         Row(
//                                           children: [
//                                             Radio<String>(
//                                               value: "Cash",
//                                               groupValue: selectedPaymentOption,
//                                               onChanged: (value) {
//                                                 setState(
//                                                   () => selectedPaymentOption =
//                                                       value,
//                                                 );
//                                               },
//                                             ),
//                                             const Text("Cash"),
//                                             Radio<String>(
//                                               value: "Online",
//                                               groupValue: selectedPaymentOption,
//                                               onChanged: (value) async {
//                                                 setState(
//                                                   () => selectedPaymentOption =
//                                                       value,
//                                                 );
//                                                 // Load UPI info when Online is selected
//                                                 if (value == "Online") {
//                                                   await _loadUpiInfo();
//                                                 }
//                                               },
//                                             ),
//                                             const Text("Online"),
//                                           ],
//                                         ),
//                                         if (selectedPaymentOption ==
//                                             "Online") ...[
//                                           const SizedBox(height: 10),
//                                           Center(
//                                             child: isLoadingUpiInfo
//                                                 ? const CircularProgressIndicator()
//                                                 : qrCodeUrl != null
//                                                 ? Column(
//                                                     children: [
//                                                       Image.network(
//                                                         qrCodeUrl!,
//                                                         width: 200,
//                                                         height: 200,
//                                                         loadingBuilder:
//                                                             (
//                                                               context,
//                                                               child,
//                                                               loadingProgress,
//                                                             ) {
//                                                               if (loadingProgress ==
//                                                                   null) {
//                                                                 return child;
//                                                               }
//                                                               return SizedBox(
//                                                                 width: 200,
//                                                                 height: 200,
//                                                                 child: Center(
//                                                                   child: CircularProgressIndicator(
//                                                                     value:
//                                                                         loadingProgress.expectedTotalBytes !=
//                                                                             null
//                                                                         ? loadingProgress.cumulativeBytesLoaded /
//                                                                               loadingProgress.expectedTotalBytes!
//                                                                         : null,
//                                                                   ),
//                                                                 ),
//                                                               );
//                                                             },
//                                                         errorBuilder:
//                                                             (
//                                                               context,
//                                                               error,
//                                                               stackTrace,
//                                                             ) {
//                                                               print(
//                                                                 'Error loading QR code: $error',
//                                                               );
//                                                               return Container(
//                                                                 width: 200,
//                                                                 height: 200,
//                                                                 color: Colors
//                                                                     .grey[300],
//                                                                 child: const Center(
//                                                                   child: Column(
//                                                                     mainAxisAlignment:
//                                                                         MainAxisAlignment
//                                                                             .center,
//                                                                     children: [
//                                                                       Icon(
//                                                                         Icons
//                                                                             .error_outline,
//                                                                         size:
//                                                                             40,
//                                                                         color: Colors
//                                                                             .red,
//                                                                       ),
//                                                                       SizedBox(
//                                                                         height:
//                                                                             8,
//                                                                       ),
//                                                                       Text(
//                                                                         'Failed to load QR',
//                                                                         style: TextStyle(
//                                                                           fontSize:
//                                                                               12,
//                                                                         ),
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                 ),
//                                                               );
//                                                             },
//                                                       ),
//                                                       if (upiId != null) ...[
//                                                         const SizedBox(
//                                                           height: 8,
//                                                         ),
//                                                         Text(
//                                                           'UPI ID: $upiId',
//                                                           style:
//                                                               const TextStyle(
//                                                                 fontSize: 12,
//                                                                 color:
//                                                                     Colors.grey,
//                                                               ),
//                                                         ),
//                                                       ],
//                                                     ],
//                                                   )
//                                                 : Container(
//                                                     width: 200,
//                                                     height: 200,
//                                                     color: Colors.grey[300],
//                                                     child: const Center(
//                                                       child: Text(
//                                                         'No QR Code Available',
//                                                         style: TextStyle(
//                                                           fontSize: 14,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                           ),
//                                           const SizedBox(height: 8),
//                                           const Center(
//                                             child: Text(
//                                               "Scan to Pay",
//                                               style: TextStyle(
//                                                 fontSize: 14,
//                                                 fontWeight: FontWeight.w500,
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ],
//                                     ),
//                             ),
//                           ),

//                         const SizedBox(height: 20),

//                         // Bill details
//                         Container(
//                           margin: const EdgeInsets.symmetric(horizontal: 20),
//                           padding: const EdgeInsets.all(16),
//                           decoration: BoxDecoration(
//                             color: Colors.grey[50],
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Column(
//                             children: [
//                               const Divider(height: 20),
//                               _buildBillRow(
//                                 'Total Paid',
//                                 currentOrder?['billingDetails']['totalPaid']
//                                             ?.isNotEmpty ==
//                                         true
//                                     ? '${currentOrder!['billingDetails']['totalPaid']}'
//                                     : '₹${currentOrder?['order']['totalAmount']?.toStringAsFixed(2) ?? '0.00'}',
//                                 isTotal: true,
//                               ),
//                             ],
//                           ),
//                         ),

//                         const SizedBox(height: 20),

//                         // Order Delivered Button with Swipe Gesture
//                         // Container(
//                         //   width: double.infinity,
//                         //   margin: const EdgeInsets.all(20),
//                         //   child: Dismissible(
//                         //     key: const ValueKey("orderDeliveredSwipe"),
//                         //     direction: DismissDirection.startToEnd,
//                         //     confirmDismiss: (_) async {
//                         //       if (!isUpdatingStatus) {
//                         //         _handleOrderDelivered();
//                         //       }
//                         //       return false; // Prevent removal from tree
//                         //     },
//                         //     background: Container(
//                         //       decoration: BoxDecoration(
//                         //         color: const Color(0xFF5931DD),
//                         //         borderRadius: BorderRadius.circular(35),
//                         //       ),
//                         //       alignment: Alignment.centerLeft,
//                         //       padding: const EdgeInsets.only(left: 20),
//                         //       child: const Icon(
//                         //         Icons.keyboard_double_arrow_right,
//                         //         color: Colors.white,
//                         //         size: 28,
//                         //       ),
//                         //     ),
//                         //     child: Container(
//                         //       padding: const EdgeInsets.all(4),
//                         //       decoration: BoxDecoration(
//                         //         color: isUpdatingStatus
//                         //             ? Colors.grey
//                         //             : const Color(0xFF5931DD),
//                         //         borderRadius: BorderRadius.circular(35),
//                         //       ),
//                         //       child: Row(
//                         //         children: [
//                         //           Container(
//                         //             padding: const EdgeInsets.symmetric(
//                         //               horizontal: 20,
//                         //               vertical: 16,
//                         //             ),
//                         //             decoration: BoxDecoration(
//                         //               color: Colors.white,
//                         //               borderRadius: BorderRadius.circular(30),
//                         //             ),
//                         //             child: isUpdatingStatus
//                         //                 ? const SizedBox(
//                         //                     width: 20,
//                         //                     height: 20,
//                         //                     child: CircularProgressIndicator(
//                         //                       strokeWidth: 2,
//                         //                       valueColor:
//                         //                           AlwaysStoppedAnimation<Color>(
//                         //                             Colors.deepPurple,
//                         //                           ),
//                         //                     ),
//                         //                   )
//                         //                 : const Icon(
//                         //                     Icons.keyboard_double_arrow_right,
//                         //                     color: Colors.deepPurple,
//                         //                     size: 20,
//                         //                   ),
//                         //           ),
//                         //           Expanded(
//                         //             child: Center(
//                         //               child: Text(
//                         //                 isUpdatingStatus
//                         //                     ? 'Updating...'
//                         //                     : 'Order Delivered',
//                         //                 style: const TextStyle(
//                         //                   color: Colors.white,
//                         //                   fontSize: 16,
//                         //                   fontWeight: FontWeight.w600,
//                         //                 ),
//                         //               ),
//                         //             ),
//                         //           ),
//                         //         ],
//                         //       ),
//                         //     ),
//                         //   ),
//                         // ),
//                         Container(
//                           width: double.infinity,
//                           margin: const EdgeInsets.all(20),
//                           child: Stack(
//                             children: [
//                               // Fixed background button
//                               Container(
//                                 padding: const EdgeInsets.all(4),
//                                 height: 60,
//                                 decoration: BoxDecoration(
//                                   color: isUpdatingStatus
//                                       ? Colors.grey
//                                       : const Color(0xFF5931DD),
//                                   borderRadius: BorderRadius.circular(35),
//                                 ),
//                                 child: Center(
//                                   child: Text(
//                                     isUpdatingStatus
//                                         ? 'Updating...'
//                                         : 'Order Delivered',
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
//                                 key: const ValueKey("orderDeliveredSwipe"),
//                                 direction: DismissDirection.startToEnd,
//                                 dismissThresholds: const {
//                                   DismissDirection.startToEnd: 0.9,
//                                 },
//                                 confirmDismiss: (_) async {
//                                   if (!isUpdatingStatus) {
//                                     _handleOrderDelivered();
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
//                                     child: isUpdatingStatus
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
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }

//   String _buildFullAddress() {
//     if (currentOrder == null) return 'Delivery Address';

//     final deliveryAddress = currentOrder!['order']['deliveryAddress'];
//     if (deliveryAddress == null) return 'Delivery Address';

//     final house = deliveryAddress['house'] ?? '';
//     final street = deliveryAddress['street'] ?? '';
//     final city = deliveryAddress['city'] ?? '';
//     final state = deliveryAddress['state'] ?? '';
//     final pincode = deliveryAddress['pincode'] ?? '';

//     return '$house, $street, $city, $state $pincode'
//         .replaceAll(RegExp(r',\s*,'), ', ')
//         .trim();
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
//             const SizedBox(width: 4),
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
import 'package:medical_delivery_app/models/order_model.dart';
import 'package:medical_delivery_app/providers/static_order_provider.dart';
import 'package:medical_delivery_app/utils/helper_function.dart';
import 'package:medical_delivery_app/utils/pharmacy_pickup_manager.dart';
import 'package:medical_delivery_app/view/chat/chat_screen.dart';
import 'package:medical_delivery_app/view/home/navbar_screen.dart';
import 'package:medical_delivery_app/widget/image_upload_widget.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class OrderDeliveredModal extends StatefulWidget {
  final String orderId;

  const OrderDeliveredModal({super.key, required this.orderId});

  @override
  State<OrderDeliveredModal> createState() => _OrderDeliveredModalState();
}

class _OrderDeliveredModalState extends State<OrderDeliveredModal> {
  Order? currentOrder;
  NewOrderItem? currentOrderItem;
  bool isUpdatingStatus = false;
  bool isLoading = true;
  bool isStaticOrder = false;
  String riderid = '';
  String? selectedPaymentOption;
  String? qrCodeUrl;
  String? upiId;
  bool isLoadingUpiInfo = false;
  final _pickupManager = PharmacyPickupManager();

  @override
  void initState() {
    super.initState();

    // Run async tasks in sequence after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadRiderData();
      await _loadOrderData();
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

  Future<void> _loadOrderData() async {
    try {
      setState(() {
        isLoading = true;
      });

      print('=== ORDER DELIVERED MODAL - LOAD ORDER ===');
      print('Looking for order ID: ${widget.orderId}');

      // First, try to get from StaticOrderProvider
      final staticProvider = Provider.of<StaticOrderProvider>(context, listen: false);
      if (staticProvider.hasOrder && staticProvider.pendingOrders.isNotEmpty) {
        final staticOrderItem = staticProvider.pendingOrders.first;
        if (staticOrderItem.order.id == widget.orderId) {
          print('Found STATIC order: ${staticOrderItem.order.id}');
          setState(() {
            currentOrder = staticOrderItem.order;
            currentOrderItem = staticOrderItem;
            isStaticOrder = true;
            isLoading = false;
          });
          print('Static order loaded successfully');
          print('==========================================');
          return;
        }
      }

      // Fallback to API call for real orders
      print('Not a static order, fetching from API...');
      final response = await http.get(
        Uri.parse(
          'http://31.97.206.144:7021/api/rider/pickeduporders/$riderid',
        ),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> pickedUpOrders = data['pickedUpOrders'] ?? [];

        // Find the order with matching orderId
        Map<String, dynamic>? foundOrder;
        for (var orderData in pickedUpOrders) {
          if (orderData['order']['_id'] == widget.orderId) {
            foundOrder = orderData;
            break;
          }
        }

        if (foundOrder != null) {
          print('Found API order: ${foundOrder['order']['_id']}');
          // Convert API response to Order model
          setState(() {
            // For API orders, we'll keep using the map structure
            // You might want to convert this to Order model properly
            isStaticOrder = false;
            isLoading = false;
          });
          print('API order loaded successfully');
        } else {
          print('Order not found in API response');
          setState(() {
            isLoading = false;
          });
        }
      } else {
        print('Failed to load orders from API: ${response.statusCode}');
        setState(() {
          isLoading = false;
        });
      }

      print('==========================================');
    } catch (e) {
      print('Error loading order data: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _loadUpiInfo() async {
    setState(() {
      isLoadingUpiInfo = true;
    });

    try {
      final response = await http.get(
        Uri.parse('http://31.97.206.144:7021/api/rider/upi-info'),
        headers: {'Content-Type': 'application/json'},
      );

      print('UPI Info Response Status: ${response.statusCode}');
      print('UPI Info Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          qrCodeUrl = data['qrCodeUrl'];
          upiId = data['upiId'];
          isLoadingUpiInfo = false;
        });
        print('QR Code URL loaded: $qrCodeUrl');
        print('UPI ID loaded: $upiId');
      } else {
        print('Failed to load UPI info: ${response.statusCode}');
        setState(() {
          isLoadingUpiInfo = false;
        });
        _showErrorSnackbar('Failed to load UPI information');
      }
    } catch (e) {
      print('Error loading UPI info: $e');
      setState(() {
        isLoadingUpiInfo = false;
      });
      _showErrorSnackbar('Error loading UPI information: $e');
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      throw 'Could not launch $launchUri';
    }
  }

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

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void _showSuccessSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  Future<void> _handleOrderDelivered() async {
    if (currentOrder == null) {
      _showErrorSnackbar('Order data not available');
      return;
    }

    // Validate payment method selection for COD orders
    if (currentOrder!.paymentMethod.toLowerCase() != 'online') {
      if (selectedPaymentOption == null) {
        _showErrorSnackbar('Please select a payment method');
        return;
      }
    }

    setState(() {
      isUpdatingStatus = true;
    });

    try {
      if (isStaticOrder) {
        // For static orders, just simulate delivery
        print('=== STATIC ORDER DELIVERY ===');
        print('Order ID: ${currentOrder!.id}');
        print('Total Amount: ${currentOrder!.totalAmount}');
        print('Payment Method: ${currentOrder!.paymentMethod}');
        print('Selected Payment: $selectedPaymentOption');
        
        // Simulate a delay
        await Future.delayed(const Duration(milliseconds: 1500));
        
        // Reset pharmacy pickup manager
        _pickupManager.reset();
        
        // Show success message
        _showSuccessSnackbar('Order delivered successfully! (Test Mode)');
        
        // Navigate to home
        await Future.delayed(const Duration(milliseconds: 500));
        if (!mounted) return;
        
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const NavbarScreen()),
          (Route<dynamic> route) => false,
        );
        
        print('=============================');
        return;
      }

      // Real API call for actual orders
      print('=== REAL ORDER DELIVERY ===');
      print("RiderId: $riderid");
      print("Order Id: ${widget.orderId}");

      double collectedAmount = currentOrder!.totalAmount.toDouble();

      String paymentMethodType;
      if (currentOrder!.paymentMethod.toLowerCase() == 'online') {
        paymentMethodType = 'online';
      } else {
        paymentMethodType = selectedPaymentOption!.toLowerCase();
      }

      final payload = {
        'collectedAmount': collectedAmount,
        'paymentMethodType': paymentMethodType,
      };

      print("Payload: ${json.encode(payload)}");

      final response = await http.put(
        Uri.parse(
          'http://31.97.206.144:7021/api/rider/deliver-order/$riderid/${widget.orderId}',
        ),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(payload),
      );

      print("Response status code: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        // Reset pharmacy pickup manager
        _pickupManager.reset();
        
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const NavbarScreen()),
          (Route<dynamic> route) => false,
        );
      } else {
        final responseData = json.decode(response.body);
        final errorMessage =
            responseData['message'] ?? 'Failed to update order status';

        if (mounted) {
          _showErrorSnackbar(errorMessage);
        }
      }
      print('===========================');
    } catch (e) {
      print('Error in _handleOrderDelivered: $e');
      if (mounted) {
        _showErrorSnackbar('Error: $e');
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
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const NavbarScreen(),
              ),
              (Route<dynamic> route) => false,
            );
          },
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
          child: Text(
            isStaticOrder ? 'Drop Details! (Test)' : 'Drop Details!',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : currentOrder == null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 64, color: Colors.grey[400]),
                      const SizedBox(height: 16),
                      Text(
                        'Order not found',
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const NavbarScreen(),
                            ),
                            (Route<dynamic> route) => false,
                          );
                        },
                        child: const Text('Go Home'),
                      ),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      // Map area
                      GestureDetector(
                        onTap: () {
                          final userLocation = currentOrder!.userId.location;
                          if (userLocation.coordinates.length >= 2) {
                            _openGoogleMaps(
                              userLocation.coordinates[1], // latitude
                              userLocation.coordinates[0], // longitude
                            );
                          } else {
                            _showErrorSnackbar('Location not available');
                          }
                        },
                        child: Container(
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
                                        const Icon(
                                          Icons.location_on_outlined,
                                          color: Color(0xFF5931DD),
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
                                  if (isStaticOrder)
                                    Container(
                                      margin: const EdgeInsets.only(left: 8),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.shade50,
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color: Colors.orange.shade300,
                                        ),
                                      ),
                                      child: Text(
                                        'TEST MODE',
                                        style: TextStyle(
                                          color: Colors.orange.shade700,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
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
                                    currentOrder!.userId.name,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Text(
                                    currentOrder!.userId.mobile,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    currentOrder!.deliveryAddress.fullAddress,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Order: ${currentOrder!.id}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Upload Proof (only for static test orders, optional)
                            if (!isStaticOrder)
                              Align(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ImageUploadWidget(
                                              userId: riderid,
                                              orderId: widget.orderId,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.blue,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black26,
                                              blurRadius: 6,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                        child: const Icon(
                                          Icons.upload,
                                          color: Colors.white,
                                          size: 28,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'Upload Proof',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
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
                                      if (!isStaticOrder)
                                        Expanded(
                                          child: _buildActionButton(
                                            icon: Icons.chat_bubble_outline,
                                            label: 'Chat',
                                            onTap: () {
                                              // Chat only for real orders
                                              _showErrorSnackbar(
                                                'Chat not available for test orders',
                                              );
                                            },
                                          ),
                                        ),
                                      if (!isStaticOrder) const SizedBox(width: 12),
                                      Expanded(
                                        child: _buildActionButton(
                                          icon: Icons.map_outlined,
                                          label: 'Map',
                                          onTap: () {
                                            final userLocation = currentOrder!.userId.location;
                                            if (userLocation.coordinates.length >= 2) {
                                              _openGoogleMaps(
                                                userLocation.coordinates[1],
                                                userLocation.coordinates[0],
                                              );
                                            }
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Payment section
                            if (currentOrder!.paymentMethod.toLowerCase() != 'online')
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
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Choose Payment Method:",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Radio<String>(
                                            value: "Cash",
                                            groupValue: selectedPaymentOption,
                                            onChanged: (value) {
                                              setState(() => selectedPaymentOption = value);
                                            },
                                          ),
                                          const Text("Cash"),
                                          Radio<String>(
                                            value: "Online",
                                            groupValue: selectedPaymentOption,
                                            onChanged: (value) async {
                                              setState(() => selectedPaymentOption = value);
                                              if (value == "Online" && !isStaticOrder) {
                                                await _loadUpiInfo();
                                              }
                                            },
                                          ),
                                          const Text("Online"),
                                        ],
                                      ),
                                      if (selectedPaymentOption == "Online" && !isStaticOrder) ...[
                                        const SizedBox(height: 10),
                                        Center(
                                          child: isLoadingUpiInfo
                                              ? const CircularProgressIndicator()
                                              : qrCodeUrl != null
                                                  ? Column(
                                                      children: [
                                                        Image.network(
                                                          qrCodeUrl!,
                                                          width: 200,
                                                          height: 200,
                                                          errorBuilder: (context, error, stackTrace) {
                                                            return Container(
                                                              width: 200,
                                                              height: 200,
                                                              color: Colors.grey[300],
                                                              child: const Center(
                                                                child: Icon(Icons.error),
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                        if (upiId != null) ...[
                                                          const SizedBox(height: 8),
                                                          Text(
                                                            'UPI ID: $upiId',
                                                            style: const TextStyle(
                                                              fontSize: 12,
                                                              color: Colors.grey,
                                                            ),
                                                          ),
                                                        ],
                                                      ],
                                                    )
                                                  : Container(
                                                      width: 200,
                                                      height: 200,
                                                      color: Colors.grey[300],
                                                      child: const Center(
                                                        child: Text('No QR Code Available'),
                                                      ),
                                                    ),
                                        ),
                                        const SizedBox(height: 8),
                                        const Center(
                                          child: Text(
                                            "Scan to Pay",
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),

                            if (currentOrder!.paymentMethod.toLowerCase() == 'online')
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
                                      const Text(
                                        'Bill Paid Through Online',
                                        style: TextStyle(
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
                                  if (currentOrderItem != null) ...[
                                    _buildBillRow(
                                      'Total Items',
                                      currentOrderItem!.billingDetails.totalItems.toString(),
                                    ),
                                    _buildBillRow(
                                      'Sub Total',
                                      currentOrderItem!.billingDetails.subTotal,
                                    ),
                                    _buildBillRow(
                                      'Platform Fee',
                                      currentOrderItem!.billingDetails.platformFee,
                                    ),
                                    _buildBillRow(
                                      'Delivery Charge',
                                      currentOrderItem!.billingDetails.deliveryCharge,
                                    ),
                                    const Divider(height: 20),
                                    _buildBillRow(
                                      'Total Paid',
                                      currentOrderItem!.billingDetails.totalPaid,
                                      isTotal: true,
                                    ),
                                  ] else
                                    _buildBillRow(
                                      'Total Amount',
                                      '₹${currentOrder!.totalAmount.toStringAsFixed(2)}',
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
                              child: Stack(
                                children: [
                                  // Fixed background button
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
                                            : 'Swipe to Deliver →',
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
                                    key: const ValueKey("orderDeliveredSwipe"),
                                    direction: DismissDirection.startToEnd,
                                    dismissThresholds: const {
                                      DismissDirection.startToEnd: 0.9,
                                    },
                                    confirmDismiss: (_) async {
                                      if (!isUpdatingStatus) {
                                        await _handleOrderDelivered();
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
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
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