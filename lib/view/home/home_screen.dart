// // // ignore_for_file: deprecated_member_use

// // import 'package:flutter/material.dart';
// // import 'package:medical_delivery_app/widget/home_chart_widget.dart';
// // import 'package:medical_delivery_app/widget/order_modal.dart';

// // class HomeScreen extends StatelessWidget {
// //   const HomeScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.grey[50],
// //       appBar: AppBar(
// //         backgroundColor: Colors.white,
// //         elevation: 0,
// //         leading: Container(
// //           margin: const EdgeInsets.all(8),
// //           decoration: const BoxDecoration(
// //             color: Colors.orange,
// //             shape: BoxShape.circle,
// //           ),
// //           child: const Center(
// //             child: Image(image: AssetImage('assets/homeprofile.png')),
// //           ),
// //         ),
// //         title: const Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text(
// //               'Hello',
// //               style: TextStyle(
// //                 color: Colors.grey,
// //                 fontSize: 14,
// //                 fontWeight: FontWeight.normal,
// //               ),
// //             ),
// //             Text(
// //               'Manoj Kumar',
// //               style: TextStyle(
// //                 color: Colors.black,
// //                 fontSize: 16,
// //                 fontWeight: FontWeight.w600,
// //               ),
// //             ),
// //           ],
// //         ),
// //         actions: [
// //           Container(
// //             margin: const EdgeInsets.only(right: 16),
// //             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
// //             decoration: BoxDecoration(
// //               border: Border.all(
// //                 color: Colors.grey
// //               ),
// //               color: const Color.fromARGB(255, 179, 178, 178),
// //               borderRadius: BorderRadius.circular(20),
// //             ),
// //             child: const Row(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Icon(Icons.circle, color: Colors.white, size: 28),
// //                 SizedBox(width: 4),
// //                 Text(
// //                   'Offline',
// //                   style: TextStyle(
// //                     color: Colors.white,
// //                     fontSize: 13,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           Stack(
// //             children: [
// //               Container(
// //                 width: 40,
// //                 height: 40,
// //                 decoration: BoxDecoration(
// //                   borderRadius: BorderRadius.circular(11),
// //                   border: Border.all(
// //                     color: const Color.fromARGB(255, 194, 193, 193),
// //                   ),
// //                 ),
// //                 child: const Icon(
// //                   Icons.notifications_outlined,
// //                   color: Colors.black,
// //                 ),
// //               ),
// //               Positioned(
// //                 right: 10,
// //                 top: 10,
// //                 child: Container(
// //                   width: 8,
// //                   height: 8,
// //                   decoration: const BoxDecoration(
// //                     color: Colors.red,
// //                     shape: BoxShape.circle,
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),

// //           const SizedBox(width: 16),
// //         ],
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           children: [
// //             // Order Statistics Grid
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: Container(
// //                     padding: const EdgeInsets.all(16),
// //                     decoration: BoxDecoration(
// //                       color: Colors.white,
// //                       border: Border.all(),
// //                       borderRadius: BorderRadius.circular(12),
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: Colors.grey.withOpacity(0.1),
// //                           spreadRadius: 1,
// //                           blurRadius: 3,
// //                           offset: const Offset(0, 1),
// //                         ),
// //                       ],
// //                     ),
// //                     child: Column(
// //                       children: const [
// //                         Text(
// //                           'Today Orders',
// //                           style: TextStyle(
// //                             color: Colors.black,
// //                             fontSize: 15,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                         SizedBox(height: 8),
// //                         Text(
// //                           '15',
// //                           style: TextStyle(
// //                             color: Colors.black,
// //                             fontSize: 24,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 Expanded(
// //                   child: Container(
// //                     padding: const EdgeInsets.all(16),
// //                     decoration: BoxDecoration(
// //                       color: Colors.orange[50],
// //                       border: Border.all(),

// //                       borderRadius: BorderRadius.circular(12),
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: Colors.grey.withOpacity(0.1),
// //                           spreadRadius: 1,
// //                           blurRadius: 3,
// //                           offset: const Offset(0, 1),
// //                         ),
// //                       ],
// //                     ),
// //                     child: Column(
// //                       children: const [
// //                         Text(
// //                           'Pending',
// //                           style: TextStyle(
// //                             color: Colors.black,
// //                             fontSize: 15,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                         SizedBox(height: 8),
// //                         Text(
// //                           '15',
// //                           style: TextStyle(
// //                             color: Colors.orange,
// //                             fontSize: 24,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             const SizedBox(height: 12),
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: Container(
// //                     padding: const EdgeInsets.all(16),
// //                     decoration: BoxDecoration(
// //                       color: Colors.red[50],
// //                       border: Border.all(),

// //                       borderRadius: BorderRadius.circular(12),
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: Colors.grey.withOpacity(0.1),
// //                           spreadRadius: 1,
// //                           blurRadius: 3,
// //                           offset: const Offset(0, 1),
// //                         ),
// //                       ],
// //                     ),
// //                     child: Column(
// //                       children: const [
// //                         Text(
// //                           'Cancelled',
// //                           style: TextStyle(
// //                             color: Colors.black,
// //                             fontSize: 15,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                         SizedBox(height: 8),
// //                         Text(
// //                           '15',
// //                           style: TextStyle(
// //                             color: Colors.red,
// //                             fontSize: 24,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 Expanded(
// //                   child: Container(
// //                     padding: const EdgeInsets.all(16),
// //                     decoration: BoxDecoration(
// //                       color: Colors.green[50],
// //                       border: Border.all(),

// //                       borderRadius: BorderRadius.circular(12),
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: Colors.grey.withOpacity(0.1),
// //                           spreadRadius: 1,
// //                           blurRadius: 3,
// //                           offset: const Offset(0, 1),
// //                         ),
// //                       ],
// //                     ),
// //                     child: Column(
// //                       children: const [
// //                         Text(
// //                           'Completed',
// //                           style: TextStyle(
// //                             color: Colors.black,
// //                             fontSize: 15,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                         SizedBox(height: 8),
// //                         Text(
// //                           '15',
// //                           style: TextStyle(
// //                             color: Colors.green,
// //                             fontSize: 24,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             const SizedBox(height: 20),
// //             Container(
// //               width: double.infinity,
// //               padding: const EdgeInsets.all(16),
// //               decoration: BoxDecoration(
// //                 border: Border.all(),
// //                 color: const Color(0xFFF6FAFD),
// //                 borderRadius: BorderRadius.circular(12),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: Colors.grey.withOpacity(0.1),
// //                     spreadRadius: 1,
// //                     blurRadius: 3,
// //                     offset: const Offset(0, 1),
// //                   ),
// //                 ],
// //               ),
// //               child: Row(
// //                 children: [
// //                   Expanded(
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: const [
// //                         Text(
// //                           'Update Order Details!',
// //                           style: TextStyle(
// //                             color: Colors.black,
// //                             fontSize: 16,
// //                             fontWeight: FontWeight.w700,
// //                           ),
// //                         ),
// //                         SizedBox(height: 4),
// //                         Text(
// //                           'Manoj Kumar',
// //                           style: TextStyle(
// //                             color: Colors.black,
// //                             fontSize: 14,
// //                             fontWeight: FontWeight.w500,
// //                           ),
// //                         ),
// //                         SizedBox(height: 2),
// //                         Text(
// //                           'Order: 123456789',
// //                           style: TextStyle(color: Colors.grey, fontSize: 13),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                   GestureDetector(
// //                     onTap: () {
// //                       showModalBottomSheet(
// //                         context: context,
// //                         isScrollControlled: true,
// //                         backgroundColor: Colors.transparent,
// //                         builder: (context) => const OrderModal(),
// //                       );
// //                     },
// //                     child: Container(
// //                       padding: const EdgeInsets.all(16),
// //                       decoration: const BoxDecoration(
// //                         color: Color(0xFF5A35EB),
// //                         shape: BoxShape.circle,
// //                       ),
// //                       child: const Icon(
// //                         Icons.double_arrow_rounded,
// //                         color: Colors.white,
// //                         size: 22,
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             const SizedBox(height: 20),

// //             // Earnings Chart
// //             Expanded(
// //               child: Container(
// //                 width: double.infinity,
// //                 padding: const EdgeInsets.all(16),
// //                 decoration: BoxDecoration(
// //                   color: Colors.white,
// //                   borderRadius: BorderRadius.circular(12),
// //                   boxShadow: [
// //                     BoxShadow(
// //                       color: Colors.grey.withOpacity(0.1),
// //                       spreadRadius: 1,
// //                       blurRadius: 3,
// //                       offset: const Offset(0, 1),
// //                     ),
// //                   ],
// //                 ),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Row(
// //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                       children:  [
// //                         Text(
// //                           'Your Earnings',
// //                           style: TextStyle(
// //                             color: Colors.black,
// //                             fontSize: 17,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                         Container(
// //                           width: 94,
// //                           height: 30,
// //                           decoration: BoxDecoration(
// //                             border: Border.all(),
// //                             borderRadius: BorderRadius.circular(16)
// //                           ),
// //                           child: Row(
// //                             children: [
// //                               Padding(
// //                                 padding: const EdgeInsets.all(5.0),
// //                                 child: Text(
// //                                   'This Week',
// //                                   style: TextStyle(
// //                                     color: Colors.black,
// //                                     fontSize: 12,
// //                                   ),
// //                                 ),
// //                               ),
// //                               Icon(
// //                                 Icons.keyboard_arrow_down,
// //                                 color: Colors.black,
// //                                 size: 16,
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                     const SizedBox(height: 20),
// //                     const Expanded(child: CustomLineChart()),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ignore_for_file: deprecated_member_use

// // import 'package:flutter/material.dart';
// // import 'package:medical_delivery_app/utils/helper_function.dart';
// // import 'package:provider/provider.dart';
// // import 'package:medical_delivery_app/providers/dashboard_provider.dart';
// // import 'package:medical_delivery_app/widget/home_chart_widget.dart';
// // import 'package:medical_delivery_app/widget/order_modal.dart';

// // class HomeScreen extends StatefulWidget {
// //   const HomeScreen({super.key});

// //   @override
// //   State<HomeScreen> createState() => _HomeScreenState();
// // }

// // class _HomeScreenState extends State<HomeScreen> {
// //   String riderName = 'Rider';

// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadRiderData();
// //     _fetchDashboardData();
// //   }

// //   Future<void> _loadRiderData() async {
// //     final rider = await SharedPreferenceService.getRiderData();
// //     if (rider != null) {
// //       setState(() {
// //         riderName = rider.name;
// //       });
// //     }
// //   }

// //   Future<void> _fetchDashboardData() async {
// //     final dashboardProvider = Provider.of<DashboardProvider>(context, listen: false);
// //     await dashboardProvider.fetchDashboardData();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.grey[50],
// //       appBar: AppBar(
// //         backgroundColor: Colors.white,
// //         elevation: 0,
// //         leading: Container(
// //           margin: const EdgeInsets.all(8),
// //           decoration: const BoxDecoration(
// //             color: Colors.orange,
// //             shape: BoxShape.circle,
// //           ),
// //           child: const Center(
// //             child: Image(image: AssetImage('assets/homeprofile.png')),
// //           ),
// //         ),
// //         title: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const Text(
// //               'Hello',
// //               style: TextStyle(
// //                 color: Colors.grey,
// //                 fontSize: 14,
// //                 fontWeight: FontWeight.normal,
// //               ),
// //             ),
// //             Text(
// //               riderName,
// //               style: const TextStyle(
// //                 color: Colors.black,
// //                 fontSize: 16,
// //                 fontWeight: FontWeight.w600,
// //               ),
// //             ),
// //           ],
// //         ),
// //         actions: [
// //           Container(
// //             margin: const EdgeInsets.only(right: 16),
// //             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
// //             decoration: BoxDecoration(
// //               border: Border.all(color: Colors.grey),
// //               color: const Color.fromARGB(255, 179, 178, 178),
// //               borderRadius: BorderRadius.circular(20),
// //             ),
// //             child: const Row(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Icon(Icons.circle, color: Colors.white, size: 28),
// //                 SizedBox(width: 4),
// //                 Text(
// //                   'Offline',
// //                   style: TextStyle(
// //                     color: Colors.white,
// //                     fontSize: 13,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           Stack(
// //             children: [
// //               Container(
// //                 width: 40,
// //                 height: 40,
// //                 decoration: BoxDecoration(
// //                   borderRadius: BorderRadius.circular(11),
// //                   border: Border.all(
// //                     color: const Color.fromARGB(255, 194, 193, 193),
// //                   ),
// //                 ),
// //                 child: const Icon(
// //                   Icons.notifications_outlined,
// //                   color: Colors.black,
// //                 ),
// //               ),
// //               Positioned(
// //                 right: 10,
// //                 top: 10,
// //                 child: Container(
// //                   width: 8,
// //                   height: 8,
// //                   decoration: const BoxDecoration(
// //                     color: Colors.red,
// //                     shape: BoxShape.circle,
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(width: 16),
// //         ],
// //       ),
// //       body: Consumer<DashboardProvider>(
// //         builder: (context, dashboardProvider, child) {
// //           if (dashboardProvider.isLoading && !dashboardProvider.hasData) {
// //             return const Center(
// //               child: CircularProgressIndicator(),
// //             );
// //           }

// //           return RefreshIndicator(
// //             onRefresh: () async {
// //               await dashboardProvider.refreshDashboard();
// //             },
// //             child: SingleChildScrollView(
// //               physics: const AlwaysScrollableScrollPhysics(),
// //               padding: const EdgeInsets.all(16),
// //               child: Column(
// //                 children: [
// //                   // Error message if any
// //                   if (dashboardProvider.errorMessage != null)
// //                     Container(
// //                       width: double.infinity,
// //                       padding: const EdgeInsets.all(12),
// //                       margin: const EdgeInsets.only(bottom: 16),
// //                       decoration: BoxDecoration(
// //                         color: Colors.red[50],
// //                         borderRadius: BorderRadius.circular(8),
// //                         border: Border.all(color: Colors.red[200]!),
// //                       ),
// //                       child: Text(
// //                         dashboardProvider.errorMessage!,
// //                         style: TextStyle(color: Colors.red[700]),
// //                       ),
// //                     ),

// //                   // Order Statistics Grid
// //                   Row(
// //                     children: [
// //                       Expanded(
// //                         child: _buildStatCard(
// //                           title: 'Today Orders',
// //                           value: dashboardProvider.todayOrders.toString(),
// //                           color: Colors.white,
// //                           textColor: Colors.black,
// //                         ),
// //                       ),
// //                       const SizedBox(width: 12),
// //                       Expanded(
// //                         child: _buildStatCard(
// //                           title: 'Pending',
// //                           value: dashboardProvider.pendingOrders.toString(),
// //                           color: Colors.orange[50]!,
// //                           textColor: Colors.orange,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   const SizedBox(height: 12),
// //                   Row(
// //                     children: [
// //                       Expanded(
// //                         child: _buildStatCard(
// //                           title: 'Cancelled',
// //                           value: dashboardProvider.cancelledOrders.toString(),
// //                           color: Colors.red[50]!,
// //                           textColor: Colors.red,
// //                         ),
// //                       ),
// //                       const SizedBox(width: 12),
// //                       Expanded(
// //                         child: _buildStatCard(
// //                           title: 'Completed',
// //                           value: dashboardProvider.completedOrders.toString(),
// //                           color: Colors.green[50]!,
// //                           textColor: Colors.green,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   const SizedBox(height: 20),

// //                   // Order Update Section
// //                   Container(
// //                     width: double.infinity,
// //                     padding: const EdgeInsets.all(16),
// //                     decoration: BoxDecoration(
// //                       border: Border.all(),
// //                       color: const Color(0xFFF6FAFD),
// //                       borderRadius: BorderRadius.circular(12),
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: Colors.grey.withOpacity(0.1),
// //                           spreadRadius: 1,
// //                           blurRadius: 3,
// //                           offset: const Offset(0, 1),
// //                         ),
// //                       ],
// //                     ),
// //                     child: Row(
// //                       children: [
// //                         Expanded(
// //                           child: Column(
// //                             crossAxisAlignment: CrossAxisAlignment.start,
// //                             children: [
// //                               const Text(
// //                                 'Update Order Details!',
// //                                 style: TextStyle(
// //                                   color: Colors.black,
// //                                   fontSize: 16,
// //                                   fontWeight: FontWeight.w700,
// //                                 ),
// //                               ),
// //                               const SizedBox(height: 4),
// //                               Text(
// //                                 riderName,
// //                                 style: const TextStyle(
// //                                   color: Colors.black,
// //                                   fontSize: 14,
// //                                   fontWeight: FontWeight.w500,
// //                                 ),
// //                               ),
// //                               const SizedBox(height: 2),
// //                               const Text(
// //                                 'Order: 123456789',
// //                                 style: TextStyle(color: Colors.grey, fontSize: 13),
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //                         GestureDetector(
// //                           onTap: () {
// //                             showModalBottomSheet(
// //                               context: context,
// //                               isScrollControlled: true,
// //                               backgroundColor: Colors.transparent,
// //                               builder: (context) => const OrderModal(orderId: ,),
// //                             );
// //                           },
// //                           child: Container(
// //                             padding: const EdgeInsets.all(16),
// //                             decoration: const BoxDecoration(
// //                               color: Color(0xFF5A35EB),
// //                               shape: BoxShape.circle,
// //                             ),
// //                             child: const Icon(
// //                               Icons.double_arrow_rounded,
// //                               color: Colors.white,
// //                               size: 22,
// //                             ),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   const SizedBox(height: 20),

// //                   // Earnings Chart
// //                   Container(
// //                     width: double.infinity,
// //                     height: 400, // Fixed height for proper scrolling
// //                     padding: const EdgeInsets.all(16),
// //                     decoration: BoxDecoration(
// //                       color: Colors.white,
// //                       borderRadius: BorderRadius.circular(12),
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: Colors.grey.withOpacity(0.1),
// //                           spreadRadius: 1,
// //                           blurRadius: 3,
// //                           offset: const Offset(0, 1),
// //                         ),
// //                       ],
// //                     ),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Row(
// //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                           children: [
// //                             Column(
// //                               crossAxisAlignment: CrossAxisAlignment.start,
// //                               children: [
// //                                 const Text(
// //                                   'Your Earnings',
// //                                   style: TextStyle(
// //                                     color: Colors.black,
// //                                     fontSize: 17,
// //                                     fontWeight: FontWeight.bold,
// //                                   ),
// //                                 ),
// //                                 // Text(
// //                                 //   '₹${dashboardProvider.totalEarnings.toStringAsFixed(2)}',
// //                                 //   style: const TextStyle(
// //                                 //     color: Colors.green,
// //                                 //     fontSize: 14,
// //                                 //     fontWeight: FontWeight.w600,
// //                                 //   ),
// //                                 // ),
// //                               ],
// //                             ),
// //                             Container(
// //                               width: 94,
// //                               height: 30,
// //                               decoration: BoxDecoration(
// //                                 border: Border.all(),
// //                                 borderRadius: BorderRadius.circular(16),
// //                               ),
// //                               child: Row(
// //                                 children: [
// //                                   Padding(
// //                                     padding: const EdgeInsets.all(5.0),
// //                                     child: Text(
// //                                       dashboardProvider.filterUsed.isNotEmpty
// //                                           ? _formatFilterText(dashboardProvider.filterUsed)
// //                                           : 'This Week',
// //                                       style: const TextStyle(
// //                                         color: Colors.black,
// //                                         fontSize: 12,
// //                                       ),
// //                                     ),
// //                                   ),
// //                                   const Icon(
// //                                     Icons.keyboard_arrow_down,
// //                                     color: Colors.black,
// //                                     size: 16,
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                         const SizedBox(height: 20),
// //                         Expanded(
// //                           child: CustomLineChart(
// //                             // earningsData: dashboardProvider.earningsPerDay,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                   const SizedBox(height: 20), // Extra space for better scrolling
// //                 ],
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }

// //   Widget _buildStatCard({
// //     required String title,
// //     required String value,
// //     required Color color,
// //     required Color textColor,
// //   }) {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: color,
// //         border: Border.all(),
// //         borderRadius: BorderRadius.circular(12),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.grey.withOpacity(0.1),
// //             spreadRadius: 1,
// //             blurRadius: 3,
// //             offset: const Offset(0, 1),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         children: [
// //           Text(
// //             title,
// //             style: const TextStyle(
// //               color: Colors.black,
// //               fontSize: 15,
// //               fontWeight: FontWeight.bold,
// //             ),
// //           ),
// //           const SizedBox(height: 8),
// //           Text(
// //             value,
// //             style: TextStyle(
// //               color: textColor,
// //               fontSize: 24,
// //               fontWeight: FontWeight.bold,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   String _formatFilterText(String filter) {
// //     switch (filter.toLowerCase()) {
// //       case 'thisweek':
// //         return 'This Week';
// //       case 'thismonth':
// //         return 'This Month';
// //       case 'today':
// //         return 'Today';
// //       default:
// //         return filter;
// //     }
// //   }
// // }

// // ignore_for_file: deprecated_member_use

// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/providers/profile_provider.dart';
// import 'package:medical_delivery_app/utils/helper_function.dart';
// import 'package:medical_delivery_app/view/notifications/notification_screen.dart';
// import 'package:provider/provider.dart';
// import 'package:medical_delivery_app/providers/dashboard_provider.dart';
// import 'package:medical_delivery_app/providers/new_order_provider.dart';
// import 'package:medical_delivery_app/widget/home_chart_widget.dart';
// import 'package:medical_delivery_app/widget/order_modal.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   String riderName = 'Rider';
//   String status='';

//   @override
//   void initState() {
//     super.initState();
//     _loadRiderData();
//     _fetchDashboardData();
//     _fetchNewOrders();
//   }

//   Future<void> _loadRiderData() async {
//     final rider = await SharedPreferenceService.getRiderData();
//     if (rider != null) {
//       setState(() {
//         riderName = rider.name;
//       });
//     }
//   }

//   Future<void> _fetchDashboardData() async {
//     final dashboardProvider = Provider.of<DashboardProvider>(
//       context,
//       listen: false,
//     );
//     await dashboardProvider.fetchDashboardData();
//   }

//   Future<void> _fetchNewOrders() async {
//     final newOrderProvider = Provider.of<NewOrderProvider>(
//       context,
//       listen: false,
//     );
//     await newOrderProvider.fetchNewOrders();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: Container(
//           margin: const EdgeInsets.all(8),
//           decoration: const BoxDecoration(
//             color: Colors.orange,
//             shape: BoxShape.circle,
//           ),
//           child: const Center(
//             child: Image(image: AssetImage('assets/homeprofile.png')),
//           ),
//         ),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Hello',
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 14,
//                 fontWeight: FontWeight.normal,
//               ),
//             ),
//             Text(
//               riderName,
//               style: const TextStyle(
//                 color: Colors.black,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           Container(
//             margin: const EdgeInsets.only(right: 16),
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.grey),
//               color: const Color.fromARGB(255, 179, 178, 178),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(Icons.circle, color: Colors.white, size: 28),
//                 SizedBox(width: 4),
//                 Text(
//                   'Offline',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 13,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Stack(
//             children: [
//               GestureDetector(
//                 onTap: () {
//                   Navigator.push(context, MaterialPageRoute(builder: (context)=>NotificationScreen()));
//                 },
//                 child: Container(
//                   width: 40,
//                   height: 40,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(11),
//                     border: Border.all(
//                       color: const Color.fromARGB(255, 194, 193, 193),
//                     ),
//                   ),
//                   child: const Icon(
//                     Icons.notifications_outlined,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//               // Show notification badge if there are pending orders
//               Consumer<NewOrderProvider>(
//                 builder: (context, orderProvider, child) {
//                   if (orderProvider.pendingOrders.isNotEmpty) {
//                     return Positioned(
//                       right: 10,
//                       top: 10,
//                       child: Container(
//                         width: 8,
//                         height: 8,
//                         decoration: const BoxDecoration(
//                           color: Colors.red,
//                           shape: BoxShape.circle,
//                         ),
//                       ),
//                     );
//                   }
//                   return const SizedBox.shrink();
//                 },
//               ),
//             ],
//           ),
//           const SizedBox(width: 16),
//         ],
//       ),
//       body: Consumer2<DashboardProvider, NewOrderProvider>(
//         builder: (context, dashboardProvider, orderProvider, child) {
//           if (dashboardProvider.isLoading && !dashboardProvider.hasData) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           return RefreshIndicator(
//             onRefresh: () async {
//               await Future.wait([
//                 dashboardProvider.refreshDashboard(),
//                 orderProvider.refreshOrders(),
//               ]);
//             },
//             child: SingleChildScrollView(
//               physics: const AlwaysScrollableScrollPhysics(),
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   // Error message if any
//                   if (dashboardProvider.errorMessage != null)
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(12),
//                       margin: const EdgeInsets.only(bottom: 16),
//                       decoration: BoxDecoration(
//                         color: Colors.red[50],
//                         borderRadius: BorderRadius.circular(8),
//                         border: Border.all(color: Colors.red[200]!),
//                       ),
//                       child: Text(
//                         dashboardProvider.errorMessage!,
//                         style: TextStyle(color: Colors.red[700]),
//                       ),
//                     ),

//                   // New Orders Alert (if any pending orders)
//                   // if (orderProvider.pendingOrders.isNotEmpty)
//                   // Container(
//                   //   width: double.infinity,
//                   //   padding: const EdgeInsets.all(12),
//                   //   margin: const EdgeInsets.only(bottom: 16),
//                   //   decoration: BoxDecoration(
//                   //     color: Colors.orange[50],
//                   //     borderRadius: BorderRadius.circular(8),
//                   //     border: Border.all(color: Colors.orange[200]!),
//                   //   ),
//                   //   child: Row(
//                   //     children: [
//                   //       Icon(Icons.new_releases, color: Colors.orange[700]),
//                   //       const SizedBox(width: 8),
//                   //       Expanded(
//                   //         child: Text(
//                   //           'You have ${orderProvider.pendingOrders.length} new order${orderProvider.pendingOrders.length > 1 ? 's' : ''} waiting!',
//                   //           style: TextStyle(
//                   //             color: Colors.orange[700],
//                   //             fontWeight: FontWeight.w600,
//                   //           ),
//                   //         ),
//                   //       ),
//                   //       TextButton(
//                   //         onPressed: () => _showLatestOrder(context, orderProvider),
//                   //         child: const Text('View'),
//                   //       ),
//                   //     ],
//                   //   ),
//                   // ),

//                   // Order Statistics Grid
//                   Row(
//                     children: [
//                       Expanded(
//                         child: _buildStatCard(
//                           title: 'Today Orders',
//                           value: dashboardProvider.todayOrders.toString(),
//                           color: Colors.white,
//                           textColor: Colors.black,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: _buildStatCard(
//                           title: 'Pending',
//                           value: orderProvider.pendingOrders.length.toString(),
//                           color: Colors.orange[50]!,
//                           textColor: Colors.orange,
//                         ),
//                       ),
//                       // Expanded(
//                       //   child: _buildStatCard(
//                       //     title: 'Pending',
//                       //     value: dashboardProvider.pendingOrders
//                       //         .toString(), // ✅ This uses DashboardProvider
//                       //     color: Colors.orange[50]!,
//                       //     textColor: Colors.orange,
//                       //   ),
//                       // ),
//                     ],
//                   ),
//                   const SizedBox(height: 12),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: _buildStatCard(
//                           title: 'Cancelled',
//                           value: dashboardProvider.cancelledOrders.toString(),
//                           color: Colors.red[50]!,
//                           textColor: Colors.red,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: _buildStatCard(
//                           title: 'Completed',
//                           value: dashboardProvider.completedOrders.toString(),
//                           color: Colors.green[50]!,
//                           textColor: Colors.green,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),

//                   // Order Update Section
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       border: Border.all(),
//                       color: const Color(0xFFF6FAFD),
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.1),
//                           spreadRadius: 1,
//                           blurRadius: 3,
//                           offset: const Offset(0, 1),
//                         ),
//                       ],
//                     ),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 orderProvider.pendingOrders.isNotEmpty
//                                     ? 'New Order Available!'
//                                     : 'Update Order Details!',
//                                 style: const TextStyle(
//                                   color: Colors.black,
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w700,
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 riderName,
//                                 style: const TextStyle(
//                                   color: Colors.black,
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               const SizedBox(height: 2),
//                               Text(
//                                 orderProvider.pendingOrders.isNotEmpty
//                                     ? 'Order: #${orderProvider.pendingOrders.first.order.id.substring(0, 8)}'
//                                     : 'No pending orders',
//                                 style: const TextStyle(
//                                   color: Colors.grey,
//                                   fontSize: 13,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         GestureDetector(
//                           onTap: () =>
//                               _handleOrderButtonTap(context, orderProvider),
//                           child: Container(
//                             padding: const EdgeInsets.all(16),
//                             decoration: BoxDecoration(
//                               color: orderProvider.pendingOrders.isNotEmpty
//                                   ? const Color(0xFF5A35EB)
//                                   : Colors.grey,
//                               shape: BoxShape.circle,
//                             ),
//                             child: const Icon(
//                               Icons.double_arrow_rounded,
//                               color: Colors.white,
//                               size: 22,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   // Earnings Chart
//                   Container(
//                     width: double.infinity,
//                     height: 400, // Fixed height for proper scrolling
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.1),
//                           spreadRadius: 1,
//                           blurRadius: 3,
//                           offset: const Offset(0, 1),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Your Earnings',
//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 17,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 // Text(
//                                 //   '₹${dashboardProvider.totalEarnings.toStringAsFixed(2)}',
//                                 //   style: const TextStyle(
//                                 //     color: Colors.green,
//                                 //     fontSize: 14,
//                                 //     fontWeight: FontWeight.w600,
//                                 //   ),
//                                 // ),
//                               ],
//                             ),
//                             GestureDetector(
//                               onTap: () {
//                                 _formatFilterText(dashboardProvider.filterUsed);
//                               },
//                               child: Container(
//                                 width: 94,
//                                 height: 30,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(),
//                                   borderRadius: BorderRadius.circular(16),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Padding(
//                                       padding: const EdgeInsets.all(5.0),
//                                       child: Text(
//                                         dashboardProvider.filterUsed.isNotEmpty
//                                             ? _formatFilterText(
//                                                 dashboardProvider.filterUsed,
//                                               )
//                                             : 'This Week',
//                                         style: const TextStyle(
//                                           color: Colors.black,
//                                           fontSize: 12,
//                                         ),
//                                       ),
//                                     ),
//                                     const Icon(
//                                       Icons.keyboard_arrow_down,
//                                       color: Colors.black,
//                                       size: 16,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 20),
//                         const Expanded(
//                           child: CustomLineChart(
//                             // earningsData: dashboardProvider.earningsPerDay,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 20,
//                   ), // Extra space for better scrolling
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   void _handleOrderButtonTap(
//     BuildContext context,
//     NewOrderProvider orderProvider,
//   ) {
//     print('Pending orders count: ${orderProvider.pendingOrders.length}');
//     print('Pending orders: ${orderProvider.pendingOrders}');
//     if (orderProvider.pendingOrders.isNotEmpty) {
//       // Show the latest pending order
//       final latestOrder = orderProvider.pendingOrders.first;
//       showModalBottomSheet(
//         context: context,
//         isScrollControlled: true,
//         backgroundColor: Colors.transparent,
//         builder: (context) => OrderModal(orderId: latestOrder.order.id),
//       );
//     } else {
//       // Show a message that no orders are available
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('No pending orders available'),
//           backgroundColor: Colors.orange,
//         ),
//       );
//     }
//   }


//   ImageProvider _getProfileImage(ProfileProvider profileProvider) {
//   if (profileProvider.rider?.profileImage != null &&
//       profileProvider.rider!.profileImage.isNotEmpty) {
//     return NetworkImage(profileProvider.rider!.profileImage);
//   } else {
//     // Fallback to asset image or default avatar
//     return const AssetImage('assets/homeprofile.png');
//   }
// }

//   Widget _buildStatCard({
//     required String title,
//     required String value,
//     required Color color,
//     required Color textColor,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: color,
//         border: Border.all(),
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             spreadRadius: 1,
//             blurRadius: 3,
//             offset: const Offset(0, 1),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               color: Colors.black,
//               fontSize: 15,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             style: TextStyle(
//               color: textColor,
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatFilterText(String filter) {
//     switch (filter.toLowerCase()) {
//       case 'thisweek':
//         return 'This Week';
//       case 'thismonth':
//         return 'This Month';
//       case 'today':
//         return 'Today';
//       default:
//         return filter;
//     }
//   }
// }














import 'package:flutter/material.dart';
import 'package:medical_delivery_app/providers/profile_provider.dart';
import 'package:medical_delivery_app/utils/helper_function.dart';
import 'package:medical_delivery_app/view/notifications/notification_screen.dart';
import 'package:provider/provider.dart';
import 'package:medical_delivery_app/providers/dashboard_provider.dart';
import 'package:medical_delivery_app/providers/new_order_provider.dart';
import 'package:medical_delivery_app/widget/home_chart_widget.dart';
import 'package:medical_delivery_app/widget/order_modal.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String riderName = 'Rider';
  String status = '';

  @override
  void initState() {
    super.initState();
    _loadRiderData();
    _fetchDashboardData();
    _fetchNewOrders();
    // Initialize profile data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileProvider>().initializeProfile();
    });
  }

  Future<void> _loadRiderData() async {
    final rider = await SharedPreferenceService.getRiderData();
    if (rider != null) {
      setState(() {
        riderName = rider.name;
      });
    }
  }

  Future<void> _fetchDashboardData() async {
    final dashboardProvider = Provider.of<DashboardProvider>(
      context,
      listen: false,
    );
    await dashboardProvider.fetchDashboardData();
  }

  Future<void> _fetchNewOrders() async {
    final newOrderProvider = Provider.of<NewOrderProvider>(
      context,
      listen: false,
    );
    await newOrderProvider.fetchNewOrders();
  }

  void _showFilterDropdown(BuildContext context, DashboardProvider dashboardProvider) {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    
    showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + renderBox.size.height,
        offset.dx + renderBox.size.width,
        offset.dy + renderBox.size.height + 200,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      items: [
        const PopupMenuItem<String>(
          value: 'today',
          child: Text('Today'),
        ),
        const PopupMenuItem<String>(
          value: 'thisweek',
          child: Text('This Week'),
        ),
        const PopupMenuItem<String>(
          value: 'thismonth',
          child: Text('This Month'),
        ),
        const PopupMenuItem<String>(
          value: '6months',
          child: Text('6 Months'),
        ),
      ],
    ).then((value) {
      if (value != null) {
        setState(() {
          dashboardProvider.updateFilter(value);
        });
        
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Consumer<ProfileProvider>(
          builder: (context, profileProvider, child) {
            return Container(
              margin: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: _getProfileImage(profileProvider),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hello',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              riderName,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              color: const Color.fromARGB(255, 179, 178, 178),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.circle, color: Colors.white, size: 28),
                SizedBox(width: 4),
                Text(
                  'Offline',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Stack(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationScreen()));
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: const Color.fromARGB(255, 194, 193, 193),
                    ),
                  ),
                  child: const Icon(
                    Icons.notifications_outlined,
                    color: Colors.black,
                  ),
                ),
              ),
              // Show notification badge if there are pending orders
              Consumer<NewOrderProvider>(
                builder: (context, orderProvider, child) {
                  if (orderProvider.pendingOrders.isNotEmpty) {
                    return Positioned(
                      right: 10,
                      top: 10,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Consumer3<DashboardProvider, NewOrderProvider, ProfileProvider>(
        builder: (context, dashboardProvider, orderProvider, profileProvider, child) {
          if (dashboardProvider.isLoading && !dashboardProvider.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: () async {
              await Future.wait([
                dashboardProvider.refreshDashboard(),
                orderProvider.refreshOrders(),
              ]);
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Error message if any
                  if (dashboardProvider.errorMessage != null)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red[200]!),
                      ),
                      child: Text(
                        dashboardProvider.errorMessage!,
                        style: TextStyle(color: Colors.red[700]),
                      ),
                    ),

                  // Order Statistics Grid
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          title: 'Today Orders',
                          value: dashboardProvider.todayOrders.toString(),
                          color: Colors.white,
                          textColor: Colors.black,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          title: 'Pending',
                          value: orderProvider.pendingOrders.length.toString(),
                          color: Colors.orange[50]!,
                          textColor: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          title: 'Cancelled',
                          value: dashboardProvider.cancelledOrders.toString(),
                          color: Colors.red[50]!,
                          textColor: Colors.red,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          title: 'Completed',
                          value: dashboardProvider.completedOrders.toString(),
                          color: Colors.green[50]!,
                          textColor: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Order Update Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      color: const Color(0xFFF6FAFD),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                orderProvider.pendingOrders.isNotEmpty
                                    ? 'New Order Available!'
                                    : 'Update Order Details!',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                riderName,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                orderProvider.pendingOrders.isNotEmpty
                                    ? 'Order: #${orderProvider.pendingOrders.first.order.id.substring(0, 8)}'
                                    : 'No pending orders',
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () =>
                              _handleOrderButtonTap(context, orderProvider),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: orderProvider.pendingOrders.isNotEmpty
                                  ? const Color(0xFF5A35EB)
                                  : Colors.grey,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.double_arrow_rounded,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Earnings Chart
                  Container(
                    width: double.infinity,
                    height: 400, // Fixed height for proper scrolling
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Your Earnings',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Builder(
                              builder: (BuildContext context) {
                                return GestureDetector(
                                  onTap: () {
                                    _showFilterDropdown(context, dashboardProvider);
                                  },
                                  child: Container(
                                    width: 94,
                                    height: 30,
                                    decoration: BoxDecoration(
                                      border: Border.all(),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(5.0),
                                          child: Text(
                                            dashboardProvider.filterUsed.isNotEmpty
                                                ? _formatFilterText(
                                                    dashboardProvider.filterUsed,
                                                  )
                                                : 'This Week',
                                            style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        const Icon(
                                          Icons.keyboard_arrow_down,
                                          color: Colors.black,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        const Expanded(
                          child: CustomLineChart(
                            // earningsData: dashboardProvider.earningsPerDay,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ), // Extra space for better scrolling
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _handleOrderButtonTap(
    BuildContext context,
    NewOrderProvider orderProvider,
  ) {
    print('Pending orders count: ${orderProvider.pendingOrders.length}');
    print('Pending orders: ${orderProvider.pendingOrders}');
    if (orderProvider.pendingOrders.isNotEmpty) {
      // Show the latest pending order
      final latestOrder = orderProvider.pendingOrders.first;
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => OrderModal(orderId: latestOrder.order.id),
      );
    } else {
      // Show a message that no orders are available
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No pending orders available'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  ImageProvider _getProfileImage(ProfileProvider profileProvider) {
    if (profileProvider.rider?.profileImage != null &&
        profileProvider.rider!.profileImage.isNotEmpty) {
      return NetworkImage(profileProvider.rider!.profileImage);
    } else {
      // Fallback to asset image or default avatar
      return const AssetImage('assets/profileimage.png');
    }
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required Color color,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  String _formatFilterText(String filter) {
    switch (filter.toLowerCase()) {
      case 'today':
        return 'Today';
      case 'thisweek':
        return 'This Week';
      case 'thismonth':
        return 'This Month';
      case '6months':
        return '6 Months';
      default:
        return filter;
    }
  }
}