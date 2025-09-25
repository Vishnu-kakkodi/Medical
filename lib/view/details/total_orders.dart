import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:medical_delivery_app/providers/dashboard_provider.dart';

class TotalOrders extends StatefulWidget {
  final String ?id;
  const TotalOrders({super.key,this.id});

  @override
  State<TotalOrders> createState() => _TotalOrdersState();
}

class _TotalOrdersState extends State<TotalOrders> {
  @override
  void initState() {
    super.initState();
    // Fetch dashboard data when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().fetchDashboardData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Total Orders',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<DashboardProvider>().refreshDashboard();
            },
          ),
        ],
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, dashboardProvider, child) {
          if (dashboardProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (dashboardProvider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Error loading orders',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    dashboardProvider.errorMessage!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      dashboardProvider.fetchDashboardData();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (!dashboardProvider.hasData) {
            return const Center(
              child: Text(
                'No order data available',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            );
          }

          // Create list of order items
          final orderItems = [
            {
              'title': 'Today\'s Orders',
              'count': dashboardProvider.todayOrders,
              'icon': Icons.today,
              'color': Colors.orange,
            },
            // {
            //   'title': 'Pending Orders',
            //   'count': dashboardProvider.pendingOrders,
            //   'icon': Icons.pending_actions,
            //   'color': Colors.amber,
            // },
            // {
            //   'title': 'Completed Orders',
            //   'count': dashboardProvider.completedOrders,
            //   'icon': Icons.check_circle,
            //   'color': Colors.green,
            // },
            // {
            //   'title': 'Cancelled Orders',
            //   'count': dashboardProvider.cancelledOrders,
            //   'icon': Icons.cancel,
            //   'color': Colors.red,
            // },
            // {
            //   'title': 'Total Orders',
            //   'count': dashboardProvider.totalOrders,
            //   'icon': Icons.receipt_long,
            //   'color': Colors.blue,
            //   'isTotal': true,
            // },
          ];

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Filter info
                // Container(
                //   padding: const EdgeInsets.symmetric(
                //     horizontal: 12,
                //     vertical: 8,
                //   ),
                //   decoration: BoxDecoration(
                //     color: Colors.blue[50],
                //     borderRadius: BorderRadius.circular(8),
                //   ),
                //   child: Row(
                //     mainAxisSize: MainAxisSize.min,
                //     children: [
                //       Icon(
                //         Icons.filter_alt,
                //         size: 16,
                //         color: Colors.blue[700],
                //       ),
                //       const SizedBox(width: 4),
                //       Text(
                //         'Filter: ${dashboardProvider.filterUsed}',
                //         style: TextStyle(
                //           fontSize: 12,
                //           color: Colors.blue[700],
                //           fontWeight: FontWeight.w500,
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                const SizedBox(height: 16),
                
                // Orders ListView
                Expanded(
                  child: ListView.separated(
                    itemCount: orderItems.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = orderItems[index];
                      final isTotal = item['isTotal'] as bool? ?? false;
                      
                      return Container(
                        decoration: BoxDecoration(
                          color: isTotal ? (item['color'] as Color).withOpacity(0.1) : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isTotal 
                                ? (item['color'] as Color) 
                                : Colors.grey[300]!,
                            width: isTotal ? 2 : 1,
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
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          leading: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: (item['color'] as Color).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              item['icon'] as IconData,
                              color: item['color'] as Color,
                              size: 24,
                            ),
                          ),
                          title: Text(
                            item['title'] as String,
                            style: TextStyle(
                              fontSize: isTotal ? 18 : 16,
                              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
                              color: Colors.grey[800],
                            ),
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: (item['color'] as Color).withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${item['count']}',
                              style: TextStyle(
                                fontSize: isTotal ? 18 : 16,
                                fontWeight: FontWeight.bold,
                                color: item['color'] as Color,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}