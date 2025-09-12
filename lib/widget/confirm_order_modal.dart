// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/widget/order_delivered_modal.dart';

// class ConfirmOrderModal extends StatelessWidget {
//   const ConfirmOrderModal({super.key});

//   @override
//   Widget build(BuildContext context) {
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
//               onTap: () => Navigator.pop(context),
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
//               child: const Text(
//                 'Order Details!',
//                 style: TextStyle(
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

//                   // Order items section
//                   Expanded(
//                     child: Container(
//                       margin: const EdgeInsets.all(16),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Order items list
//                           Expanded(
//                             child: ListView.builder(
//                               itemCount: 3,
//                               itemBuilder: (context, index) {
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
//                                           child: Image.asset(
//                                             'assets/medicineimage.png',
//                                             fit: BoxFit.cover,
//                                             errorBuilder:
//                                                 (context, error, stackTrace) {
//                                                   return Container(
//                                                     decoration:
//                                                         const BoxDecoration(
//                                                           gradient:
//                                                               LinearGradient(
//                                                                 colors: [
//                                                                   Color(
//                                                                     0xFF4A90E2,
//                                                                   ),
//                                                                   Color(
//                                                                     0xFF357ABD,
//                                                                   ),
//                                                                 ],
//                                                                 begin: Alignment
//                                                                     .topLeft,
//                                                                 end: Alignment
//                                                                     .bottomRight,
//                                                               ),
//                                                         ),
//                                                     child: const Center(
//                                                       child: Icon(
//                                                         Icons.local_drink,
//                                                         color: Colors.white,
//                                                         size: 25,
//                                                       ),
//                                                     ),
//                                                   );
//                                                 },
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 12),

//                                       // Product details
//                                       Expanded(
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             const Text(
//                                               'POLO',
//                                               style: TextStyle(
//                                                 fontSize: 16,
//                                                 fontWeight: FontWeight.w600,
//                                                 color: Colors.black,
//                                               ),
//                                             ),
//                                             const SizedBox(height: 2),
//                                             const Text(
//                                               '500',
//                                               style: TextStyle(
//                                                 fontSize: 14,
//                                                 color: Colors.grey,
//                                               ),
//                                             ),
//                                             const SizedBox(height: 2),
//                                             Text(
//                                               'Qty: 1 Strip',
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

//                           // Voice note section
//                           Container(
//                             padding: const EdgeInsets.all(12),
//                             decoration: BoxDecoration(
//                               color: Colors.grey[50],
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Icon(
//                                       Icons.edit_note,
//                                       color: Colors.grey[600],
//                                       size: 16,
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Expanded(
//                                       child: Text(
//                                         'Lorem Ipsum is simply dummy text of the printing and typesetting',
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           color: Colors.grey[600],
//                                           height: 1.4,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 12),
//                                 Row(
//                                   children: [
//                                     Container(
//                                       width: 24,
//                                       height: 24,
//                                       decoration: BoxDecoration(
//                                         color: Colors.purple,
//                                         borderRadius: BorderRadius.circular(4),
//                                       ),
//                                       child: const Icon(
//                                         Icons.pause,
//                                         color: Colors.white,
//                                         size: 14,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Expanded(
//                                       child: Container(
//                                         height: 4,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(
//                                             2,
//                                           ),
//                                         ),
//                                         child: LinearProgressIndicator(
//                                           value: 0.6,
//                                           backgroundColor: Colors.grey[300],
//                                           valueColor:
//                                               AlwaysStoppedAnimation<Color>(
//                                                 Colors.blue.shade400,
//                                               ),
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Text(
//                                       '00:13',
//                                       style: TextStyle(
//                                         fontSize: 11,
//                                         color: Colors.grey[600],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   // Order Pickup button
//                   Container(
//                     width: double.infinity,
//                     margin: const EdgeInsets.only(
//                       left: 16,
//                       right: 16,
//                       bottom: 30,
//                     ),
//                     child: GestureDetector(
//                       onTap: () {
//                          Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => const OrderDeliveredModal(),
//         ),
//       );
//                         // Navigator.pop(context);
//                         // ScaffoldMessenger.of(context).showSnackBar(
//                         //   const SnackBar(
//                         //     content: Text('Order Accepted!'),
//                         //     backgroundColor: Color(0xFF5931DD),
//                         //   ),
//                         // );
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.all(4),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFF5931DD),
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
//                               child: const Icon(
//                                 Icons.keyboard_double_arrow_right,
//                                 color: Colors.deepPurple,
//                                 size: 20,
//                               ),
//                             ),
//                             const Expanded(
//                               child: Center(
//                                 child: Text(
//                                   'Order Pickup',
//                                   style: TextStyle(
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
// }


















import 'package:flutter/material.dart';
import 'package:medical_delivery_app/models/accepted_order_model.dart';
import 'package:medical_delivery_app/providers/new_order_provider.dart';
import 'package:provider/provider.dart';
import 'package:medical_delivery_app/widget/order_delivered_modal.dart';
import 'package:medical_delivery_app/providers/accept_pickup_provider.dart';
// import 'package:medical_delivery_app/models/accept_pickup_model.dart';

class ConfirmOrderModal extends StatefulWidget {
  final String orderId;
  
  const ConfirmOrderModal({
    super.key, 
    required this.orderId,
  });

  @override
  State<ConfirmOrderModal> createState() => _ConfirmOrderModalState();
}

class _ConfirmOrderModalState extends State<ConfirmOrderModal> {
  AcceptedOrder? currentOrder;
  bool isUpdatingStatus = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadOrderDetails();
    });
  }

  void _loadOrderDetails() {
    final provider = Provider.of<AcceptPickupProvider>(context, listen: false);
    currentOrder = provider.getOrderById(widget.orderId);
    
    if (currentOrder == null) {
      // If order not found locally, refresh data
      provider.refreshData();
    }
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
        'PickedUp'
      );

      if (success) {
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OrderDeliveredModal(
                orderId: currentOrder!.order.id,
              ),
            ),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to update order status: ${provider.errorMessage}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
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

    print('orderr idddddddddddddddddddddddddddd${widget.orderId}');
    return Consumer<AcceptPickupProvider>(
      builder: (context, provider, child) {
        // Get the latest order data
        final order = provider.getOrderById(widget.orderId);
        
        if (provider.isLoading && order == null) {
          return Scaffold(
            body: Container(
              color: Colors.white,
              child: const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF5931DD),
                ),
              ),
            ),
          );
        }

        if (order == null) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Order Not Found'),
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              elevation: 0,
            ),
            body: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Order not found',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        currentOrder = order;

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
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(8),
                                              child: item.medicineId.images.isNotEmpty
                                                  ? Image.network(
                                                      item.medicineId.images.first,
                                                      fit: BoxFit.cover,
                                                      errorBuilder: (context, error, stackTrace) {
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
                                              crossAxisAlignment: CrossAxisAlignment.start,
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
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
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

                      // Order Pickup button
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          bottom: 30,
                        ),
                        child: GestureDetector(
                          onTap: isUpdatingStatus ? null : _handleOrderPickup,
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
      },
    );
  }

  Widget _buildErrorImage() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF4A90E2),
            Color(0xFF357ABD),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.local_pharmacy,
          color: Colors.white,
          size: 25,
        ),
      ),
    );
  }
}