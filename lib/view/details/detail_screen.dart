// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import 'package:medical_delivery_app/providers/status_provider.dart';

// // class DetailScreen extends StatefulWidget {
// //   final String? orderId;
// //   final Map<String, dynamic>? orderData;

// //   const DetailScreen({
// //     super.key,
// //     this.orderId,
// //     this.orderData,
// //   });

// //   @override
// //   State<DetailScreen> createState() => _DetailScreenState();
// // }

// // class _DetailScreenState extends State<DetailScreen> {
// //   final TextEditingController _notesController = TextEditingController();

// //   @override
// //   void initState() {
// //     super.initState();
// //     // Fetch order details if orderId is provided and no orderData
// //     if (widget.orderId != null && widget.orderData == null) {
// //       WidgetsBinding.instance.addPostFrameCallback((_) {
// //         context.read<StatusProvider>().fetchOrderDetails(widget.orderId!);
// //       });
// //     }
// //   }

// //   @override
// //   void dispose() {
// //     _notesController.dispose();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Order Details'),
// //         backgroundColor: Colors.blue[600],
// //         foregroundColor: Colors.white,
// //         elevation: 0,
// //       ),
// //       body: Consumer<StatusProvider>(
// //         builder: (context, statusProvider, child) {
// //           // Show loading indicator
// //           if (statusProvider.isLoading) {
// //             return const Center(
// //               child: CircularProgressIndicator(),
// //             );
// //           }

// //           // Get order data from provider or widget parameter
// //           final orderData = widget.orderData ?? statusProvider.currentOrderDetails;

// //           // Show error if no order data
// //           if (orderData == null) {
// //             return Center(
// //               child: Column(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   Icon(
// //                     Icons.error_outline,
// //                     size: 64,
// //                     color: Colors.grey[400],
// //                   ),
// //                   const SizedBox(height: 16),
// //                   Text(
// //                     statusProvider.errorMessage ?? 'No order data available',
// //                     style: TextStyle(
// //                       fontSize: 16,
// //                       color: Colors.grey[600],
// //                     ),
// //                     textAlign: TextAlign.center,
// //                   ),
// //                   const SizedBox(height: 16),
// //                   ElevatedButton(
// //                     onPressed: () => Navigator.pop(context),
// //                     child: const Text('Go Back'),
// //                   ),
// //                 ],
// //               ),
// //             );
// //           }

// //           return RefreshIndicator(
// //             onRefresh: () async {
// //               if (widget.orderId != null) {
// //                 await statusProvider.fetchOrderDetails(widget.orderId!);
// //               }
// //             },
// //             child: SingleChildScrollView(
// //               physics: const AlwaysScrollableScrollPhysics(),
// //               padding: const EdgeInsets.all(16),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   // Show messages
// //                   _buildMessageCard(statusProvider),
                  
// //                   // Order Info Card
// //                   _buildOrderInfoCard(orderData),
                  
// //                   const SizedBox(height: 16),
                  
// //                   // Patient Info Card
// //                   _buildPatientInfoCard(orderData),
                  
// //                   const SizedBox(height: 16),
                  
// //                   // Pharmacy Info Card
// //                   _buildPharmacyInfoCard(orderData),
                  
// //                   const SizedBox(height: 16),
                  
// //                   // Medications Card
// //                   _buildMedicationsCard(orderData),
                  
// //                   const SizedBox(height: 16),
                  
// //                   // Status Actions Card
// //                   _buildStatusActionsCard(statusProvider, orderData),
                  
// //                   const SizedBox(height: 100), // Extra space for bottom actions
// //                 ],
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }

// //   Widget _buildMessageCard(StatusProvider statusProvider) {
// //     if (statusProvider.errorMessage == null && statusProvider.successMessage == null) {
// //       return const SizedBox.shrink();
// //     }

// //     return Container(
// //       margin: const EdgeInsets.only(bottom: 16),
// //       child: Card(
// //         color: statusProvider.errorMessage != null ? Colors.red[50] : Colors.green[50],
// //         child: Padding(
// //           padding: const EdgeInsets.all(12),
// //           child: Row(
// //             children: [
// //               Icon(
// //                 statusProvider.errorMessage != null ? Icons.error : Icons.check_circle,
// //                 color: statusProvider.errorMessage != null ? Colors.red : Colors.green,
// //               ),
// //               const SizedBox(width: 8),
// //               Expanded(
// //                 child: Text(
// //                   statusProvider.errorMessage ?? statusProvider.successMessage ?? '',
// //                   style: TextStyle(
// //                     color: statusProvider.errorMessage != null ? Colors.red[700] : Colors.green[700],
// //                     fontWeight: FontWeight.w500,
// //                   ),
// //                 ),
// //               ),
// //               IconButton(
// //                 icon: const Icon(Icons.close, size: 20),
// //                 onPressed: statusProvider.clearMessages,
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildOrderInfoCard(Map<String, dynamic> orderData) {
// //     return Card(
// //       child: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(
// //               'Order Information',
// //               style: Theme.of(context).textTheme.titleLarge?.copyWith(
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             const SizedBox(height: 12),
// //             _buildInfoRow('Order ID', orderData['_id'] ?? 'N/A'),
// //             _buildInfoRow('Status', orderData['status'] ?? 'N/A'),
// //             _buildInfoRow('Priority', orderData['priority'] ?? 'Normal'),
// //             _buildInfoRow('Created', _formatDate(orderData['createdAt'])),
// //             if (orderData['updatedAt'] != null)
// //               _buildInfoRow('Last Updated', _formatDate(orderData['updatedAt'])),
// //             if (orderData['notes'] != null && orderData['notes'].isNotEmpty)
// //               _buildInfoRow('Notes', orderData['notes']),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildPatientInfoCard(Map<String, dynamic> orderData) {
// //     final patient = orderData['patient'] as Map<String, dynamic>?;
// //     if (patient == null) return const SizedBox.shrink();

// //     return Card(
// //       child: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(
// //               'Patient Information',
// //               style: Theme.of(context).textTheme.titleLarge?.copyWith(
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             const SizedBox(height: 12),
// //             _buildInfoRow('Name', patient['name'] ?? 'N/A'),
// //             _buildInfoRow('Phone', patient['phone'] ?? 'N/A'),
// //             _buildInfoRow('Email', patient['email'] ?? 'N/A'),
// //             if (patient['address'] != null)
// //               _buildInfoRow('Address', patient['address']),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildPharmacyInfoCard(Map<String, dynamic> orderData) {
// //     final pharmacy = orderData['pharmacy'] as Map<String, dynamic>?;
// //     if (pharmacy == null) return const SizedBox.shrink();

// //     return Card(
// //       child: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(
// //               'Pharmacy Information',
// //               style: Theme.of(context).textTheme.titleLarge?.copyWith(
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             const SizedBox(height: 12),
// //             _buildInfoRow('Name', pharmacy['name'] ?? 'N/A'),
// //             _buildInfoRow('Phone', pharmacy['phone'] ?? 'N/A'),
// //             if (pharmacy['address'] != null)
// //               _buildInfoRow('Address', pharmacy['address']),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildMedicationsCard(Map<String, dynamic> orderData) {
// //     final medications = orderData['medications'] as List<dynamic>?;
// //     if (medications == null || medications.isEmpty) return const SizedBox.shrink();

// //     return Card(
// //       child: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(
// //               'Medications',
// //               style: Theme.of(context).textTheme.titleLarge?.copyWith(
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             const SizedBox(height: 12),
// //             ...medications.map((med) => Container(
// //               margin: const EdgeInsets.only(bottom: 8),
// //               padding: const EdgeInsets.all(12),
// //               decoration: BoxDecoration(
// //                 color: Colors.grey[50],
// //                 borderRadius: BorderRadius.circular(8),
// //                 border: Border.all(color: Colors.grey[200]!),
// //               ),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     med['name'] ?? 'Unknown Medication',
// //                     style: const TextStyle(
// //                       fontWeight: FontWeight.w600,
// //                       fontSize: 16,
// //                     ),
// //                   ),
// //                   if (med['dosage'] != null) ...[
// //                     const SizedBox(height: 4),
// //                     Text('Dosage: ${med['dosage']}'),
// //                   ],
// //                   if (med['quantity'] != null) ...[
// //                     const SizedBox(height: 4),
// //                     Text('Quantity: ${med['quantity']}'),
// //                   ],
// //                   if (med['instructions'] != null) ...[
// //                     const SizedBox(height: 4),
// //                     Text('Instructions: ${med['instructions']}'),
// //                   ],
// //                 ],
// //               ),
// //             )).toList(),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildStatusActionsCard(StatusProvider statusProvider, Map<String, dynamic> orderData) {
// //     final currentStatus = orderData['status']?.toString().toLowerCase() ?? '';
// //     final orderId = orderData['_id']?.toString() ?? '';

// //     if (orderId.isEmpty) return const SizedBox.shrink();

// //     return Card(
// //       child: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(
// //               'Order Actions',
// //               style: Theme.of(context).textTheme.titleLarge?.copyWith(
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             const SizedBox(height: 16),
            
// //             // Status-specific actions
// //             if (currentStatus == 'pending') ...[
// //               SizedBox(
// //                 width: double.infinity,
// //                 child: ElevatedButton.icon(
// //                   onPressed: statusProvider.isUpdatingStatus
// //                       ? null
// //                       : () => _acceptOrder(statusProvider, orderId),
// //                   icon: statusProvider.isUpdatingStatus
// //                       ? const SizedBox(
// //                           width: 20,
// //                           height: 20,
// //                           child: CircularProgressIndicator(strokeWidth: 2),
// //                         )
// //                       : const Icon(Icons.check),
// //                   label: Text(statusProvider.isUpdatingStatus ? 'Processing...' : 'Accept Order'),
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.green,
// //                     foregroundColor: Colors.white,
// //                     padding: const EdgeInsets.symmetric(vertical: 12),
// //                   ),
// //                 ),
// //               ),
// //             ] else if (currentStatus == 'accepted') ...[
// //               SizedBox(
// //                 width: double.infinity,
// //                 child: ElevatedButton.icon(
// //                   onPressed: statusProvider.isUpdatingStatus
// //                       ? null
// //                       : () => _pickupOrder(statusProvider, orderId),
// //                   icon: statusProvider.isUpdatingStatus
// //                       ? const SizedBox(
// //                           width: 20,
// //                           height: 20,
// //                           child: CircularProgressIndicator(strokeWidth: 2),
// //                         )
// //                       : const Icon(Icons.local_shipping),
// //                   label: Text(statusProvider.isUpdatingStatus ? 'Processing...' : 'Mark as Picked Up'),
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.orange,
// //                     foregroundColor: Colors.white,
// //                     padding: const EdgeInsets.symmetric(vertical: 12),
// //                   ),
// //                 ),
// //               ),
// //             ] else if (currentStatus == 'picked up') ...[
// //               // Notes field for delivery
// //               TextField(
// //                 controller: _notesController,
// //                 decoration: const InputDecoration(
// //                   labelText: 'Delivery Notes (Optional)',
// //                   hintText: 'Add any delivery notes here...',
// //                   border: OutlineInputBorder(),
// //                 ),
// //                 maxLines: 3,
// //               ),
// //               const SizedBox(height: 12),
// //               SizedBox(
// //                 width: double.infinity,
// //                 child: ElevatedButton.icon(
// //                   onPressed: statusProvider.isUpdatingStatus
// //                       ? null
// //                       : () => _deliverOrder(statusProvider, orderId),
// //                   icon: statusProvider.isUpdatingStatus
// //                       ? const SizedBox(
// //                           width: 20,
// //                           height: 20,
// //                           child: CircularProgressIndicator(strokeWidth: 2),
// //                         )
// //                       : const Icon(Icons.delivery_dining),
// //                   label: Text(statusProvider.isUpdatingStatus ? 'Processing...' : 'Mark as Delivered'),
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.blue,
// //                     foregroundColor: Colors.white,
// //                     padding: const EdgeInsets.symmetric(vertical: 12),
// //                   ),
// //                 ),
// //               ),
// //             ] else if (currentStatus == 'delivered') ...[
// //               Container(
// //                 width: double.infinity,
// //                 padding: const EdgeInsets.all(16),
// //                 decoration: BoxDecoration(
// //                   color: Colors.green[50],
// //                   borderRadius: BorderRadius.circular(8),
// //                   border: Border.all(color: Colors.green[200]!),
// //                 ),
// //                 child: Row(
// //                   children: [
// //                     Icon(Icons.check_circle, color: Colors.green[600]),
// //                     const SizedBox(width: 12),
// //                     Text(
// //                       'Order Completed',
// //                       style: TextStyle(
// //                         color: Colors.green[700],
// //                         fontWeight: FontWeight.w600,
// //                         fontSize: 16,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ],
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildInfoRow(String label, String value) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 4),
// //       child: Row(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           SizedBox(
// //             width: 120,
// //             child: Text(
// //               '$label:',
// //               style: const TextStyle(
// //                 fontWeight: FontWeight.w500,
// //                 color: Colors.grey,
// //               ),
// //             ),
// //           ),
// //           Expanded(
// //             child: Text(
// //               value,
// //               style: const TextStyle(fontWeight: FontWeight.w500),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   String _formatDate(dynamic dateTime) {
// //     if (dateTime == null) return 'N/A';
    
// //     try {
// //       DateTime dt;
// //       if (dateTime is String) {
// //         dt = DateTime.parse(dateTime);
// //       } else if (dateTime is DateTime) {
// //         dt = dateTime;
// //       } else {
// //         return 'N/A';
// //       }
      
// //       return '${dt.day}/${dt.month}/${dt.year} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
// //     } catch (e) {
// //       return 'N/A';
// //     }
// //   }

// //   Future<void> _acceptOrder(StatusProvider statusProvider, String orderId) async {
// //     final success = await statusProvider.acceptOrder(orderId);
// //     if (success && mounted) {
// //       // Optionally navigate back or refresh
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(
// //           content: Text('Order accepted successfully'),
// //           backgroundColor: Colors.green,
// //         ),
// //       );
// //     }
// //   }

// //   Future<void> _pickupOrder(StatusProvider statusProvider, String orderId) async {
// //     final success = await statusProvider.pickupOrder(orderId);
// //     if (success && mounted) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(
// //           content: Text('Order marked as picked up'),
// //           backgroundColor: Colors.orange,
// //         ),
// //       );
// //     }
// //   }

// //   Future<void> _deliverOrder(StatusProvider statusProvider, String orderId) async {
// //     final notes = _notesController.text.trim();
// //     final success = await statusProvider.deliverOrder(
// //       orderId,
// //       notes: notes.isNotEmpty ? notes : null,
// //     );
    
// //     if (success && mounted) {
// //       _notesController.clear();
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(
// //           content: Text('Order delivered successfully'),
// //           backgroundColor: Colors.blue,
// //         ),
// //       );
// //     }
// //   }
// // }
















// // screens/detail_screen.dart
// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/providers/status_provider.dart';
// import 'package:provider/provider.dart';
// import '../../models/details_model.dart';


// class DetailScreen extends StatefulWidget {
//   final OrderStatusType? initialFilter;
//   final String? orderId;

//   const DetailScreen({
//     super.key,
//     this.initialFilter,
//     this.orderId,
//   });

//   @override
//   State<DetailScreen> createState() => _DetailScreenState();
// }

// class _DetailScreenState extends State<DetailScreen>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   int _currentTabIndex = 0;

//   final List<OrderStatusType> _statusTabs = [
//     OrderStatusType.all,
//     OrderStatusType.pending,
//     // OrderStatusType.accepted,
//     // OrderStatusType.pickedUp,
//     OrderStatusType.delivered,
//     OrderStatusType.cancelled,
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: _statusTabs.length, vsync: this);
    
//     // Set initial tab if provided
//     if (widget.initialFilter != null) {
//       final index = _statusTabs.indexOf(widget.initialFilter!);
//       if (index != -1) {
//         _currentTabIndex = index;
//         _tabController.index = index;
//       }
//     }

//     _tabController.addListener(_onTabChanged);
    
//     // Initialize provider and fetch data
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _initializeData();
//     });
//   }

//   void _onTabChanged() {
//     if (_tabController.index != _currentTabIndex) {
//       setState(() {
//         _currentTabIndex = _tabController.index;
//       });
//       _fetchDataForCurrentTab();
//     }
//   }

//   Future<void> _initializeData() async {
//     final provider = context.read<StatusProvider>();
//     await provider.initialize();
//     _fetchDataForCurrentTab();
//   }

//   Future<void> _fetchDataForCurrentTab() async {
//     final provider = context.read<StatusProvider>();
//     final currentStatus = _statusTabs[_currentTabIndex];
//     await provider.fetchOrdersByStatus(currentStatus);
//   }

//   @override
//   void dispose() {
//     _tabController.removeListener(_onTabChanged);
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FA),
//       appBar: AppBar(
//         title: const Text(
//           'Order Details',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         backgroundColor: const Color(0xFF2E7D32),
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.white),
//         actions: [
//           Consumer<StatusProvider>(
//             builder: (context, provider, child) {
//               return IconButton(
//                 onPressed: provider.isLoading ? null : _fetchDataForCurrentTab,
//                 icon: provider.isLoading
//                     ? const SizedBox(
//                         width: 20,
//                         height: 20,
//                         child: CircularProgressIndicator(
//                           strokeWidth: 2,
//                           valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                         ),
//                       )
//                     : const Icon(Icons.refresh),
//               );
//             },
//           ),
//         ],
//         bottom: TabBar(
//           controller: _tabController,
//           isScrollable: true,
//           indicatorColor: Colors.white,
//           labelColor: Colors.white,
//           unselectedLabelColor: Colors.white70,
//           labelStyle: const TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//           ),
//           unselectedLabelStyle: const TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w400,
//           ),
//           tabs: _statusTabs.map((status) {
//             return Consumer<StatusProvider>(
//               builder: (context, provider, child) {
//                 final count = _getCountForStatus(provider, status);
//                 return Tab(
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(provider.getStatusDisplayName(status)),
//                       if (count > 0) ...[
//                         const SizedBox(width: 4),
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 6,
//                             vertical: 2,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Text(
//                             count.toString(),
//                             style: const TextStyle(
//                               color: Color(0xFF2E7D32),
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ],
//                   ),
//                 );
//               },
//             );
//           }).toList(),
//         ),
//       ),
//       body: Consumer<StatusProvider>(
//         builder: (context, provider, child) {
//           if (provider.isLoading && provider.orders.isEmpty) {
//             return const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2E7D32)),
//                   ),
//                   SizedBox(height: 16),
//                   Text(
//                     'Loading orders...',
//                     style: TextStyle(
//                       color: Colors.grey,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }

//           if (provider.errorMessage != null) {
//             return Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     // const Icon(
//                     //   Icons.error_outline,
//                     //   size: 64,
//                     //   color: Colors.red,
//                     // ),
//                     const SizedBox(height: 16),
//                     Text(
//                       'No orders found',
//                       style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                             color: Colors.black,
//                             fontWeight: FontWeight.bold,
//                           ),
//                     ),
//                     const SizedBox(height: 8),
//                     // Text(
//                     //   provider.errorMessage!,
//                     //   textAlign: TextAlign.center,
//                     //   style: const TextStyle(
//                     //     color: Colors.grey,
//                     //     fontSize: 16,
//                     //   ),
//                     // ),
//                     const SizedBox(height: 24),
//                     // ElevatedButton(
//                     //   onPressed: _fetchDataForCurrentTab,
//                     //   style: ElevatedButton.styleFrom(
//                     //     backgroundColor: const Color(0xFF2E7D32),
//                     //     foregroundColor: Colors.white,
//                     //     padding: const EdgeInsets.symmetric(
//                     //       horizontal: 24,
//                     //       vertical: 12,
//                     //     ),
//                     //     shape: RoundedRectangleBorder(
//                     //       borderRadius: BorderRadius.circular(8),
//                     //     ),
//                     //   ),
//                     //   child: const Text('Retry'),
//                     // ),
//                   ],
//                 ),
//               ),
//             );
//           }

//           if (provider.orders.isEmpty) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(
//                     Icons.inbox_outlined,
//                     size: 64,
//                     color: Colors.grey,
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     'No Orders Found',
//                     style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                           color: Colors.grey[600],
//                           fontWeight: FontWeight.bold,
//                         ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     'There are no orders with ${provider.getStatusDisplayName(_statusTabs[_currentTabIndex]).toLowerCase()} status.',
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       color: Colors.grey,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }

//           return RefreshIndicator(
//             onRefresh: _fetchDataForCurrentTab,
//             color: const Color(0xFF2E7D32),
//             child: ListView.builder(
//               padding: const EdgeInsets.all(16),
//               itemCount: provider.orders.length,
//               itemBuilder: (context, index) {
//                 final order = provider.orders[index];
//                 return _buildOrderCard(order, provider);
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildOrderCard(OrderModel order, StatusProvider provider) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 16),
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Order #${order.id.substring(order.id.length - 6)}',
//                   style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF2E7D32),
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: provider.getStatusColor(order.status).withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(20),
//                     border: Border.all(
//                       color: provider.getStatusColor(order.status),
//                       width: 1,
//                     ),
//                   ),
//                   child: Text(
//                     order.status,
//                     style: TextStyle(
//                       color: provider.getStatusColor(order.status),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),

//             // Customer Info
//             Row(
//               children: [
//                 const Icon(Icons.person, color: Colors.grey, size: 20),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         order.userId.name,
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       Text(
//                         order.userId.mobile,
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),

//             // Delivery Address
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Icon(Icons.location_on, color: Colors.grey, size: 20),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'Delivery Address',
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       Text(
//                         '${order.deliveryAddress.house}, ${order.deliveryAddress.street}',
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                       Text(
//                         '${order.deliveryAddress.city}, ${order.deliveryAddress.state} - ${order.deliveryAddress.pincode}',
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),

//             // Order Items
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.grey[50],
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Order Items',
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   ...order.orderItems.map((item) => Padding(
//                         padding: const EdgeInsets.symmetric(vertical: 4),
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: Text(
//                                 '${item.name} x${item.quantity}',
//                                 style: const TextStyle(fontSize: 14),
//                               ),
//                             ),
//                             Text(
//                               '₹${item.medicineId.mrp.toStringAsFixed(0)}',
//                               style: const TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       )),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 12),

//             // Payment Info
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Payment Method',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey,
//                       ),
//                     ),
//                     Text(
//                       order.paymentMethod,
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     const Text(
//                       'Total Amount',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey,
//                       ),
//                     ),
//                     Text(
//                       '₹${(order.totalAmount / 100).toStringAsFixed(2)}',
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF2E7D32),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),

//             // Order Timeline
//             if (order.statusTimeline.isNotEmpty) ...[
//               const Text(
//                 'Order Timeline',
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               ...order.statusTimeline.map((timeline) => Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 4),
//                     child: Row(
//                       children: [
//                         Container(
//                           width: 8,
//                           height: 8,
//                           decoration: BoxDecoration(
//                             color: provider.getStatusColor(timeline.status),
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 timeline.message,
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               Text(
//                                 _formatTimestamp(timeline.timestamp),
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: Colors.grey[600],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   )),
//               const SizedBox(height: 16),
//             ],

//             // // Action Buttons
//             // if (_canUpdateStatus(order.status)) ...[
//             //   Row(
//             //     children: [
//             //       if (order.status == 'Pending') ...[
//             //         Expanded(
//             //           child: _buildActionButton(
//             //             'Accept Order',
//             //             Colors.green,
//             //             () => _updateOrderStatus(order.id, 'Accepted', provider),
//             //             provider.isUpdatingStatus,
//             //           ),
//             //         ),
//             //         const SizedBox(width: 8),
//             //         Expanded(
//             //           child: _buildActionButton(
//             //             'Reject',
//             //             Colors.red,
//             //             () => _updateOrderStatus(order.id, 'Cancelled', provider),
//             //             provider.isUpdatingStatus,
//             //           ),
//             //         ),
//             //       ] else if (order.status == 'Accepted') ...[
//             //         Expanded(
//             //           child: _buildActionButton(
//             //             'Mark as Picked Up',
//             //             Colors.purple,
//             //             () => _updateOrderStatus(order.id, 'Picked Up', provider),
//             //             provider.isUpdatingStatus,
//             //           ),
//             //         ),
//             //       ] else if (order.status == 'Picked Up') ...[
//             //         Expanded(
//             //           child: _buildActionButton(
//             //             'Mark as Delivered',
//             //             Colors.green,
//             //             () => _updateOrderStatus(order.id, 'Delivered', provider),
//             //             provider.isUpdatingStatus,
//             //           ),
//             //         ),
//             //       ],
//             //     ],
//             //   ),
//             // ],
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildActionButton(
//     String text,
//     Color color,
//     VoidCallback onPressed,
//     bool isLoading,
//   ) {
//     return ElevatedButton(
//       onPressed: isLoading ? null : onPressed,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: color,
//         foregroundColor: Colors.white,
//         padding: const EdgeInsets.symmetric(vertical: 12),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//       child: isLoading
//           ? const SizedBox(
//               height: 20,
//               width: 20,
//               child: CircularProgressIndicator(
//                 strokeWidth: 2,
//                 valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//               ),
//             )
//           : Text(
//               text,
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//     );
//   }

//   bool _canUpdateStatus(String currentStatus) {
//     return ['Pending', 'Accepted', 'Picked Up'].contains(currentStatus);
//   }

//   Future<void> _updateOrderStatus(
//     String orderId,
//     String newStatus,
//     StatusProvider provider,
//   ) async {
//     final success = await provider.updateOrderStatus(orderId, newStatus);
//     if (success && mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Order status updated to $newStatus'),
//           backgroundColor: Colors.green,
//           duration: const Duration(seconds: 2),
//         ),
//       );
//     } else if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(provider.errorMessage ?? 'Failed to update order status'),
//           backgroundColor: Colors.red,
//           duration: const Duration(seconds: 3),
//         ),
//       );
//     }
//   }

//   int _getCountForStatus(StatusProvider provider, OrderStatusType status) {
//     if (status == OrderStatusType.all) {
//       return provider.orders.length;
//     }
    
//     final statusString = provider.getStatusDisplayName(status);
//     return provider.getOrdersCountByStatus(statusString);
//   }

//   String _formatTimestamp(String timestamp) {
//     try {
//       final dateTime = DateTime.parse(timestamp);
//       final now = DateTime.now();
//       final difference = now.difference(dateTime);

//       if (difference.inDays > 0) {
//         return '${difference.inDays} days ago';
//       } else if (difference.inHours > 0) {
//         return '${difference.inHours} hours ago';
//       } else if (difference.inMinutes > 0) {
//         return '${difference.inMinutes} minutes ago';
//       } else {
//         return 'Just now';
//       }
//     } catch (e) {
//       return timestamp;
//     }
//   }
// }
















// screens/detail_screen.dart
import 'package:flutter/material.dart';
import 'package:medical_delivery_app/providers/status_provider.dart';
import 'package:provider/provider.dart';
import '../../models/details_model.dart';

class DetailScreen extends StatefulWidget {
  final OrderStatusType? initialFilter;
  final String? orderId;

  const DetailScreen({
    super.key,
    this.initialFilter,
    this.orderId,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _currentTabIndex = 0;

  final List<OrderStatusType> _statusTabs = [
    OrderStatusType.all,
    OrderStatusType.pending,
    // OrderStatusType.accepted,
    // OrderStatusType.pickedUp,
    OrderStatusType.delivered,
    OrderStatusType.cancelled,
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _statusTabs.length, vsync: this);
    
    // Set initial tab if provided
    if (widget.initialFilter != null) {
      final index = _statusTabs.indexOf(widget.initialFilter!);
      if (index != -1) {
        _currentTabIndex = index;
        _tabController.index = index;
      }
    }

    _tabController.addListener(_onTabChanged);
    
    // Initialize provider and fetch data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeData();
    });
  }

  void _onTabChanged() {
    if (_tabController.index != _currentTabIndex) {
      setState(() {
        _currentTabIndex = _tabController.index;
      });
      _fetchDataForCurrentTab();
    }
  }

  Future<void> _initializeData() async {
    final provider = context.read<StatusProvider>();
    await provider.initialize();
    _fetchDataForCurrentTab();
  }

  Future<void> _fetchDataForCurrentTab() async {
    final provider = context.read<StatusProvider>();
    final currentStatus = _statusTabs[_currentTabIndex];
    await provider.fetchOrdersByStatus(currentStatus);
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          'Order Details',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF2E7D32),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Consumer<StatusProvider>(
            builder: (context, provider, child) {
              return IconButton(
                onPressed: provider.isLoading ? null : _fetchDataForCurrentTab,
                icon: provider.isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Icon(Icons.refresh),
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          labelStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          tabs: _statusTabs.map((status) {
            return Consumer<StatusProvider>(
              builder: (context, provider, child) {
                final count = _getCountForStatus(provider, status);
                return Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(provider.getStatusDisplayName(status)),
                      if (count > 0) ...[
                        const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            count.toString(),
                            style: const TextStyle(
                              color: Color(0xFF2E7D32),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            );
          }).toList(),
        ),
      ),
      body: Consumer<StatusProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.orders.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2E7D32)),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Loading orders...',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            );
          }

          if (provider.errorMessage != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 16),
                    Text(
                      'No orders found',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            );
          }

          if (provider.orders.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.inbox_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No Orders Found',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'There are no orders with ${provider.getStatusDisplayName(_statusTabs[_currentTabIndex]).toLowerCase()} status.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _fetchDataForCurrentTab,
            color: const Color(0xFF2E7D32),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: provider.orders.length,
              itemBuilder: (context, index) {
                final order = provider.orders[index];
                return _buildOrderCard(order, provider);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrderCard(OrderModel order, StatusProvider provider) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order #${order.id.length > 6 ? order.id.substring(order.id.length - 6) : order.id}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: provider.getStatusColor(order.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: provider.getStatusColor(order.status),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    order.status,
                    style: TextStyle(
                      color: provider.getStatusColor(order.status),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Customer Info - Handle nullable userId
            if (order.userId != null) ...[
              Row(
                children: [
                  const Icon(Icons.person, color: Colors.grey, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.userId!.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          order.userId!.mobile,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],

            // Delivery Address - Handle nullable deliveryAddress
            if (order.deliveryAddress != null) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.location_on, color: Colors.grey, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Delivery Address',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${order.deliveryAddress!.house}, ${order.deliveryAddress!.street}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          '${order.deliveryAddress!.city}, ${order.deliveryAddress!.state} - ${order.deliveryAddress!.pincode}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],

            // Order Items
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Order Items',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...order.orderItems.map((item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${item.name} x${item.quantity}',
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                            Text(
                              '₹${item.medicineId?.mrp.toStringAsFixed(0) ?? '0'}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Payment Info
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Payment Method',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      order.paymentMethod.isEmpty ? 'Not specified' : order.paymentMethod,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Total Amount',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      '₹${(order.totalAmount / 100).toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Order Timeline
            if (order.statusTimeline.isNotEmpty) ...[
              const Text(
                'Order Timeline',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              ...order.statusTimeline.map((timeline) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: provider.getStatusColor(timeline.status),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                timeline.message,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                _formatTimestamp(timeline.timestamp),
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
                  )),
              const SizedBox(height: 16),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    String text,
    Color color,
    VoidCallback onPressed,
    bool isLoading,
  ) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
          : Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
    );
  }

  bool _canUpdateStatus(String currentStatus) {
    return ['Pending', 'Accepted', 'Picked Up'].contains(currentStatus);
  }

  Future<void> _updateOrderStatus(
    String orderId,
    String newStatus,
    StatusProvider provider,
  ) async {
    final success = await provider.updateOrderStatus(orderId, newStatus);
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Order status updated to $newStatus'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage ?? 'Failed to update order status'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  int _getCountForStatus(StatusProvider provider, OrderStatusType status) {
    if (status == OrderStatusType.all) {
      return provider.orders.length;
    }
    
    final statusString = provider.getStatusDisplayName(status);
    return provider.getOrdersCountByStatus(statusString);
  }

  String _formatTimestamp(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      final now = DateTime.now();
      final difference = now.difference(dateTime);

      if (difference.inDays > 0) {
        return '${difference.inDays} days ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours} hours ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes} minutes ago';
      } else {
        return 'Just now';
      }
    } catch (e) {
      return timestamp;
    }
  }
}