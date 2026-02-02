// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/providers/status_provider.dart';
// import 'package:medical_delivery_app/utils/helper_function.dart';
// import 'package:medical_delivery_app/widget/confirm_order_modal.dart';
// import 'package:medical_delivery_app/widget/image_upload_widget.dart';
// import 'package:medical_delivery_app/widget/order_delivered_modal.dart';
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
//     String riderid = '';

//   final List<OrderStatusType> _statusTabs = [
//     OrderStatusType.all,
//     OrderStatusType.pending,
//     // OrderStatusType.accepted,
//     // OrderStatusType.pickedUp,
//     OrderStatusType.delivered,
//     OrderStatusType.cancelled,
//   ];

//   // @override
//   // void initState() {
//   //   super.initState();
//   //       _loadRiderData();

//   //   _tabController = TabController(length: _statusTabs.length, vsync: this);

//   //   // Set initial tab if provided
//   //   if (widget.initialFilter != null) {
//   //     final index = _statusTabs.indexOf(widget.initialFilter!);
//   //     if (index != -1) {
//   //       _currentTabIndex = index;
//   //       _tabController.index = index;
//   //     }
//   //   }

//   //   _tabController.addListener(_onTabChanged);

//   //   // Initialize provider and fetch data
//   //   WidgetsBinding.instance.addPostFrameCallback((_) {
//   //     _initializeData();
//   //   });
//   // }

// @override
// void initState() {
//   super.initState();

//   _tabController = TabController(length: _statusTabs.length, vsync: this);

//   // Set initial tab if provided
//   if (widget.initialFilter != null) {
//     final index = _statusTabs.indexOf(widget.initialFilter!);
//     if (index != -1) {
//       _currentTabIndex = index;
//       _tabController.index = index;
//     }
//   }

//   _tabController.addListener(_onTabChanged);

//   // Ensure _loadRiderData is called first, then _initializeData
//   WidgetsBinding.instance.addPostFrameCallback((_) async {
//     await _loadRiderData();   // first
//     _initializeData();        // only after rider data is loaded
//   });
// }

//       Future<void> _loadRiderData() async {
//     final rider = await SharedPreferenceService.getRiderData();
//     if (rider != null) {
//       setState(() {
//         riderid = rider.id;
//       });
//       print('Loaded rider data: ${rider.name}, Status: ${rider.status}');
//     }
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
//                     const SizedBox(height: 16),
//                     Text(
//                       'No orders found',
//                       style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                             color: Colors.black,
//                             fontWeight: FontWeight.bold,
//                           ),
//                     ),
//                     const SizedBox(height: 8),
//                     const SizedBox(height: 24),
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
//     return GestureDetector(
//       onTap:() {
//         print("kkkkkkkkkkkkkkkkkkkkkkkkkkkkk${order.status}");
//   if (order.status == "Accepted") {
//     // Show confirm order modal
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       isScrollControlled: true,
//       builder: (context) => ConfirmOrderModal(orderId: order.id),
//     );
//   } else if (order.status == "Picked") {
//     // Navigate to confirmed order screen
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => OrderDeliveredModal(orderId: order.id),
//       ),
//     );
//   } else if (order.status == "Delivered") {
//     // Navigate to delivery details
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => ImageUploadWidget(userId: riderid, orderId: order.id),
//       ),
//     );
//   }
//    else {
//     // Default / unknown status
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Unknown order status")),
//     );
//   }
// },

//       child: Card(
//         margin: const EdgeInsets.only(bottom: 16),
//         elevation: 2,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Order #${order.id.length > 6 ? order.id.substring(order.id.length - 6) : order.id}',
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF2E7D32),
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                     decoration: BoxDecoration(
//                       color: provider.getStatusColor(order.status).withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(
//                         color: provider.getStatusColor(order.status),
//                         width: 1,
//                       ),
//                     ),
//                     child: Text(
//                       order.status,
//                       style: TextStyle(
//                         color: provider.getStatusColor(order.status),
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),

//               // Customer Info - Handle nullable userId
//               if (order.userId != null) ...[
//                 Row(
//                   children: [
//                     const Icon(Icons.person, color: Colors.grey, size: 20),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             order.userId!.name,
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           Text(
//                             order.userId!.mobile,
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: Colors.grey[600],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//               ],

//               // Delivery Address - Handle nullable deliveryAddress
//               if (order.deliveryAddress != null) ...[
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Icon(Icons.location_on, color: Colors.grey, size: 20),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             'Delivery Address',
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           Text(
//                             '${order.deliveryAddress!.house}, ${order.deliveryAddress!.street}',
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: Colors.grey[600],
//                             ),
//                           ),
//                           Text(
//                             '${order.deliveryAddress!.city}, ${order.deliveryAddress!.state} - ${order.deliveryAddress!.pincode}',
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: Colors.grey[600],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//               ],

//               // Order Items
//               Container(
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   color: Colors.grey[50],
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Order Items',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     ...order.orderItems.map((item) => Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 4),
//                           child: Row(
//                             children: [
//                               Expanded(
//                                 child: Text(
//                                   '${item.name} x${item.quantity}',
//                                   style: const TextStyle(fontSize: 14),
//                                 ),
//                               ),
//                               Text(
//                                 '₹${item.medicineId?.mrp.toStringAsFixed(0) ?? '0'}',
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         )),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 12),

//               // Payment Info
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'Payment Method',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey,
//                         ),
//                       ),
//                       Text(
//                         order.paymentMethod.isEmpty ? 'Not specified' : order.paymentMethod,
//                         style: const TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       const Text(
//                         'Total Amount',
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey,
//                         ),
//                       ),
//                       Text(
//                         '₹${(order.totalAmount / 100).toStringAsFixed(2)}',
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF2E7D32),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),

//               // Order Timeline
//               if (order.statusTimeline.isNotEmpty) ...[
//                 const Text(
//                   'Order Timeline',
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 ...order.statusTimeline.map((timeline) => Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 4),
//                       child: Row(
//                         children: [
//                           Container(
//                             width: 8,
//                             height: 8,
//                             decoration: BoxDecoration(
//                               color: provider.getStatusColor(timeline.status),
//                               shape: BoxShape.circle,
//                             ),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   timeline.message,
//                                   style: const TextStyle(
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                                 Text(
//                                   _formatTimestamp(timeline.timestamp),
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey[600],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     )),
//                 const SizedBox(height: 16),
//               ],
//             ],
//           ),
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




import 'package:flutter/material.dart';
import 'package:medical_delivery_app/models/order_model.dart';
import 'package:medical_delivery_app/providers/new_order_provider.dart';
import 'package:medical_delivery_app/providers/status_provider.dart';
import 'package:medical_delivery_app/utils/helper_function.dart';
import 'package:medical_delivery_app/view/home/navbar_screen.dart';
import 'package:medical_delivery_app/widget/confirm_order_modal.dart';
import 'package:medical_delivery_app/widget/image_upload_widget.dart';
import 'package:medical_delivery_app/widget/order_delivered_modal.dart';
import 'package:medical_delivery_app/widget/order_modal.dart';
import 'package:provider/provider.dart';
import '../../models/details_model.dart';

class DetailScreen extends StatefulWidget {
  final OrderStatusType? initialFilter;
  final String? orderId;

  const DetailScreen({super.key, this.initialFilter, this.orderId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _currentTabIndex = 0;
  String _riderId = '';
  bool _isRejecting = false;

  // Define available status tabs based on your business logic
  final List<OrderStatusType> _statusTabs = [
    OrderStatusType.all,
        OrderStatusType.assigned,

    OrderStatusType.pending,
    OrderStatusType.accepted,
    OrderStatusType.pickedUp,
    OrderStatusType.completed,
    OrderStatusType.cancelled,
  ];

  @override
  void initState() {
    super.initState();
    _initializeScreen();
  }

  Future<void> _initializeScreen() async {
    // Initialize tab controller
    _tabController = TabController(length: _statusTabs.length, vsync: this);
    _tabController.addListener(_onTabChanged);

    // Set initial tab if provided
    if (widget.initialFilter != null) {
      final index = _statusTabs.indexOf(widget.initialFilter!);
      if (index != -1) {
        _currentTabIndex = index;
        _tabController.index = index;
      }
    }

    // Load rider data first, then initialize provider
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadRiderData();
      await _initializeData();
    });
  }

  Future<void> _loadRiderData() async {
    try {
      final rider = await SharedPreferenceService.getRiderData();
      if (rider != null) {
        setState(() {
          _riderId = rider.id;
        });
        print('Loaded rider: ${rider.name} (${rider.id})');
      } else {
        _showError('Rider data not found. Please login again.');
      }
    } catch (e) {
      print('Error loading rider data: $e');
      _showError('Failed to load rider data.');
    }
  }

  Future<void> _initializeData() async {
    try {
      final provider = context.read<StatusProvider>();
      await provider.initialize();
      await _fetchDataForCurrentTab();
    } catch (e) {
      print('Error initializing data: $e');
      _showError('Failed to initialize data.');
    }
  }

  void _onTabChanged() {
    if (_tabController.index != _currentTabIndex) {
      setState(() {
        _currentTabIndex = _tabController.index;
      });
      _fetchDataForCurrentTab();
    }
  }

  Future<void> _fetchDataForCurrentTab() async {
    final provider = context.read<StatusProvider>();
    final currentStatus = _statusTabs[_currentTabIndex];
    await provider.fetchOrdersByStatus(currentStatus);
  }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _handleOrderTap(OrderModel order) {
    print('Order tapped: ${order.id}, Status: ${order.status}');

    switch (order.assignedRiderStatus.toLowerCase()) {
      case 'assigned':
        // _navigateToOrderModal(order.id);
        break;
      case 'picked':
      case 'pickedup':
        _showOrderDeliveredModal(order.id);
        break;
      case 'delivered':
        _navigateToImageUpload(order.id, order.deliveryProof.length);
        break;
      case 'accepted':
        _showConfirmOrderModal(order.id);
        break;
      default:
        _showError('No action available for ${order.status} status');
        break;
    }
  }

  void _showConfirmOrderModal(String orderId) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => ConfirmOrderModal(orderId: orderId),
    );
  }

  void _showOrderDeliveredModal(String orderId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OrderDeliveredModal(orderId: orderId),
      ),
    );
  }

  void _navigateToImageUpload(String orderId, int length) {
    if (length != 0) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ImageUploadWidget(userId: _riderId, orderId: orderId),
        ),
      );
    } else {
      print("Order Delivered");
    }
  }

void _navigateToOrderModal(NewOrderItem orderItem) {
  showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    isDismissible: false,
    enableDrag: false,
    builder: (context) => OrderModal(
      orderItem: orderItem, // ✅ PASS FULL OBJECT
    ),
  );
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
      appBar: _buildAppBar(),
      body: Consumer<StatusProvider>(
        builder: (context, provider, child) {
          return _buildBody(provider);
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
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
        labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        tabs: _statusTabs.map((status) {
          return Consumer<StatusProvider>(
            builder: (context, provider, child) {
              final displayName = provider.getStatusDisplayName(status);
              final count = status == OrderStatusType.all
                  ? provider.orders.length
                  : provider.getOrdersCountByStatus(displayName);

              return Tab(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(displayName),
                    if (count > 0) ...[
                      // const SizedBox(width: 4),
                      // Container(
                      //   padding: const EdgeInsets.symmetric(
                      //     horizontal: 6,
                      //     vertical: 2,
                      //   ),
                      //   decoration: BoxDecoration(
                      //     color: Colors.white,
                      //     borderRadius: BorderRadius.circular(10),
                      //   ),
                      //   child: Text(
                      //     count.toString(),
                      //     style: const TextStyle(
                      //       color: Color(0xFF2E7D32),
                      //       fontSize: 12,
                      //       fontWeight: FontWeight.bold,
                      //     ),
                      //   ),
                      // ),
                    ],
                  ],
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBody(StatusProvider provider) {
    if (provider.isLoading && provider.orders.isEmpty) {
      return _buildLoadingState();
    }

    if (provider.errorMessage != null) {
      return _buildErrorState(provider.errorMessage!);
    }

    if (provider.orders.isEmpty) {
      return _buildEmptyState(provider);
    }

    return _buildOrdersList(provider);
  }

  Widget _buildLoadingState() {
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
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String errorMessage) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // const Icon(
            //   Icons.error_outline,
            //   size: 64,
            //   color: Colors.red,
            // ),
            // const SizedBox(height: 16),
            // Text(
            //   'Error',
            //   style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            //         color: Colors.red,
            //         fontWeight: FontWeight.bold,
            //       ),
            // ),
            // const SizedBox(height: 8),
            Text(
              "No Orders",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 22),
            ),
            const SizedBox(height: 24),
            // ElevatedButton(
            //   onPressed: _fetchDataForCurrentTab,
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: const Color(0xFF2E7D32),
            //     foregroundColor: Colors.white,
            //   ),
            //   child: const Text('Retry'),
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(StatusProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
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
            style: const TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildOrdersList(StatusProvider provider) {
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
  }

  Widget _buildOrderCard(OrderModel order, StatusProvider provider) {
    return GestureDetector(
      onTap: () => _handleOrderTap(order),
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildOrderHeader(order, provider),
              const SizedBox(height: 16),
              if (order.userId != null) _buildCustomerInfo(order),
              if (order.deliveryAddress != null) _buildDeliveryAddress(order),
              _buildOrderItems(order),
              const SizedBox(height: 12),
              _buildPaymentInfo(order),
              if (order.statusTimeline.isNotEmpty) ...[
                const SizedBox(height: 16),
                _buildOrderTimeline(order, provider),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // Widget _buildOrderHeader(OrderModel order, StatusProvider provider) {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: [
  //       Column(
  //         children: [
  //           Consumer<NewOrderProvider>(
  //             builder: (context, provider, child) {
  //               final order = provider.getOrderById(widget.orderId.toString());

  //               return Padding(
  //                 padding: const EdgeInsets.all(16.0),
  //                 child: Row(
  //                   mainAxisAlignment: MainAxisAlignment.start,
  //                   children: [
  //                     GestureDetector(
  //                       onTap: _isRejecting
  //                           ? null
  //                           : () => _handleRejectOrder(
  //                               context,
  //                               provider,
  //                               order!.id,
  //                             ),
  //                       child: Container(
  //                         padding: const EdgeInsets.symmetric(
  //                           horizontal: 16,
  //                           vertical: 8,
  //                         ),
  //                         decoration: BoxDecoration(
  //                           border: Border.all(
  //                             color: _isRejecting ? Colors.grey : Colors.red,
  //                           ),
  //                           borderRadius: BorderRadius.circular(10),
  //                         ),
  //                         child: _isRejecting
  //                             ? const SizedBox(
  //                                 width: 16,
  //                                 height: 16,
  //                                 child: CircularProgressIndicator(
  //                                   strokeWidth: 2,
  //                                   valueColor: AlwaysStoppedAnimation<Color>(
  //                                     Colors.red,
  //                                   ),
  //                                 ),
  //                               )
  //                             : const Text(
  //                                 'Reject',
  //                                 style: TextStyle(
  //                                   color: Colors.red,
  //                                   fontWeight: FontWeight.bold,
  //                                 ),
  //                               ),
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               );
  //             },
  //           ),

  //           Row(
  //             // mainAxisAlignment: MainAxisAlignment.spaceAround,
  //             children: [
              
  //               Text(
  //                 'Order #${order.id.length > 6 ? order.id.substring(order.id.length - 6) : order.id}',
  //                 style: const TextStyle(
  //                   fontSize: 18,
  //                   fontWeight: FontWeight.bold,
  //                   color: Color(0xFF2E7D32),
  //                 ),
  //               ),
  //               SizedBox(width: 20,),
  //               Container(
  //             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  //             decoration: BoxDecoration(
  //               color: provider.getStatusColor(order.status).withOpacity(0.1),
  //               borderRadius: BorderRadius.circular(20),
  //               border: Border.all(
  //                 color: provider.getStatusColor(order.status),
  //                 width: 1,
  //               ),
  //             ),
  //             child: Text(
  //               order.status,
  //               style: TextStyle(
  //                 color: provider.getStatusColor(order.status),
  //                 fontSize: 12,
  //                 fontWeight: FontWeight.w600,
  //               ),
  //             ),
  //           ),
  //             ],
  //           ),
            
  //         ],
  //       ),
  //     ],
  //   );
  // }



  Widget _buildOrderHeader(OrderModel order, StatusProvider provider) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start, // ✅ Align left properly
        children: [
          if(order.assignedRiderStatus=='Assigned')
          Consumer<NewOrderProvider>(
            builder: (context, provider, child) {
              final order =
                  provider.getOrderById(widget.orderId.toString());

              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: GestureDetector(
                  onTap: _isRejecting
                      ? null
                      : () => _handleRejectOrder(
                            context,
                            provider,
                            order!.id,
                            order!.pharmacyResponses.first.id
                            

                            
                          ),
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
              );
            },
          ),

          // ✅ Order details aligned neatly
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Text(
                  'Order #${order.id.length > 6 ? order.id.substring(order.id.length - 6) : order.id}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32),
                  ),
                ),
                const SizedBox(width: 40),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color:
                        provider.getStatusColor(order.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: provider.getStatusColor(order.status),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    order.assignedRiderStatus,
                    style: TextStyle(
                      color: provider.getStatusColor(order.status),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ],
  );
}


  Future<void> _handleRejectOrder(
    BuildContext context,
    NewOrderProvider provider,
    String orderId,
    String pharmacyId,
  ) async {
    setState(() {
      _isRejecting = true;
    });

    try {
      final success = await provider.updateOrderStatus(orderId, 'Rejected',pharmacyId);

      if (success) {
        if (mounted) {
          // Close the modal
          Navigator.of(context).pop();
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
        }
      } else {
        if (mounted) {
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
      }
    } finally {
      if (mounted) {
        setState(() {
          _isRejecting = false;
        });
      }
    }
  }

  Widget _buildCustomerInfo(OrderModel order) {
    return Column(
      children: [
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
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildDeliveryAddress(OrderModel order) {
    return Column(
      children: [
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
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    '${order.deliveryAddress!.house}, ${order.deliveryAddress!.street}',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  Text(
                    '${order.deliveryAddress!.city}, ${order.deliveryAddress!.state} - ${order.deliveryAddress!.pincode}',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildOrderItems(OrderModel order) {
    return Container(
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
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          ...order.orderItems.map(
            (item) => Padding(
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
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentInfo(OrderModel order) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Payment Method',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            Text(
              order.paymentMethod.isEmpty
                  ? 'Not specified'
                  : order.paymentMethod,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              'Total Amount',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            Text(
              '₹${(order.totalAmount).toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOrderTimeline(OrderModel order, StatusProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Order Timeline',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        ...order.statusTimeline.map(
          (timeline) => Padding(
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
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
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
