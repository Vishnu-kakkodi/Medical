
// // services/new_order_service.dart
// import 'dart:convert';
// import 'dart:io';
// import 'package:http/http.dart' as http;
// import 'package:medical_delivery_app/constants/api_constant.dart';
// import 'package:medical_delivery_app/models/order_model.dart';
// import 'package:medical_delivery_app/utils/helper_function.dart';

// class NewOrderService {
//   static const Duration timeoutDuration = Duration(seconds: 30);

//   // Get new orders for a rider
//   static Future<NewOrderResponse?> getNewOrders(String riderId) async {
//     try {
//       final url = ApiConstant.getNewOrder(riderId);
//       print("Url Printing $url");
//       final token = await SharedPreferenceService.getToken();

//       final headers = {
//         'Content-Type': 'application/json',
//         'Accept': 'application/json',
//       };

//       // Add authorization header if token exists
//       if (token != null && token.isNotEmpty) {
//         headers['Authorization'] = 'Bearer $token';
//       }

//       final response = await http
//           .get(Uri.parse(url), headers: headers)
//           .timeout(timeoutDuration);

//       print('response statuss codeeeeeeeeeeeeeeeeeeeee ${response.statusCode}');
//       print('response statuss bodyyyyy ${response.body}');

//       if (response.statusCode == 200) {
//         final jsonResponse = json.decode(response.body);
//         return NewOrderResponse.fromJson(jsonResponse);
//       } else if (response.statusCode == 404) {
//         // No new orders found
//         return NewOrderResponse(newOrders: []);
//       } else {
//         print('Failed to get new orders: ${response.statusCode}');
//         print('Response body: ${response.body}');
//         return null;
//       }
//     } on SocketException {
//       print('No internet connection');
//       return null;
//     } on http.ClientException catch (e) {
//       print('Client exception: $e');
//       return null;
//     } catch (e) {
//       print('Error getting new orders: $e');
//       return null;
//     }
//   }

//   // Update order status
//   static Future<UpdateOrderResponse?> updateOrderStatus(
//     String riderId,
//     String orderId,
//     String newStatus,
    
//   ) async {
//     try {
//       final url = ApiConstant.updateOrderstatus(riderId);
//       final token = await SharedPreferenceService.getToken();

//       final headers = {
//         'Content-Type': 'application/json',
//         'Accept': 'application/json',
//       };

//       // Add authorization header if token exists
//       if (token != null && token.isNotEmpty) {
//         headers['Authorization'] = 'Bearer $token';
//       }

//       final requestBody = UpdateOrderRequest(
//         orderId: orderId,
//         newStatus: newStatus,
//       );

//       final response = await http
//           .put(
//             Uri.parse(url),
//             headers: headers,
//             body: json.encode(requestBody.toJson()),
//           )
//           .timeout(timeoutDuration);

//       print(
//         'response status codeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee ${response.statusCode}',
//       );
//       print('response bodyyyyyyyyyyyyyyyyyyyyyy ${response.body}');

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final jsonResponse = json.decode(response.body);
//         return UpdateOrderResponse.fromJson(jsonResponse);
//       } else {
//         print('Failed to update order status: ${response.statusCode}');
//         print('Response body: ${response.body}');
//         return null;
//       }
//     } on SocketException {
//       print('No internet connection');
//       return null;
//     } on http.ClientException catch (e) {
//       print('Client exception: $e');
//       return null;
//     } catch (e) {
//       print('Error updating order status: $e');
//       return null;
//     }
//   }

//   // Get order by ID from the list of new orders - returns NewOrderItem
//   static Future<NewOrderItem?> getOrderItemById(
//     String riderId,
//     String orderId,
//   ) async {
//     try {
//       final newOrderResponse = await getNewOrders(riderId);
//       if (newOrderResponse != null) {
//         for (final orderItem in newOrderResponse.newOrders) {
//           if (orderItem.order.id == orderId) {
//             return orderItem;
//           }
//         }
//       }
//       return null;
//     } catch (e) {
//       print('Error getting order item by ID: $e');
//       return null;
//     }
//   }

//   // Get order by ID from the list of new orders - returns just the Order
//   static Future<Order?> getOrderById(String riderId, String orderId) async {
//     try {
//       final orderItem = await getOrderItemById(riderId, orderId);
//       return orderItem?.order;
//     } catch (e) {
//       print('Error getting order by ID: $e');
//       return null;
//     }
//   }

//   // Check if there are any new orders
//   static Future<bool> hasNewOrders(String riderId) async {
//     try {
//       final newOrderResponse = await getNewOrders(riderId);
//       return newOrderResponse != null && newOrderResponse.newOrders.isNotEmpty;
//     } catch (e) {
//       print('Error checking for new orders: $e');
//       return false;
//     }
//   }

//   // Get orders count
//   static Future<int> getNewOrdersCount(String riderId) async {
//     try {
//       final newOrderResponse = await getNewOrders(riderId);
//       return newOrderResponse?.newOrders.length ?? 0;
//     } catch (e) {
//       print('Error getting orders count: $e');
//       return 0;
//     }
//   }

//   // Filter order items by status
//   static List<NewOrderItem> filterOrderItemsByStatus(
//     List<NewOrderItem> orderItems,
//     String status,
//   ) {
//     return orderItems
//         .where((orderItem) => orderItem.order.status == status)
//         .toList();
//   }

//   // Filter orders by status (for backward compatibility)
//   static List<Order> filterOrdersByStatus(List<Order> orders, String status) {
//     return orders.where((order) => order.status == status).toList();
//   }

//   // Sort order items by creation date (newest first)
//   static List<NewOrderItem> sortOrdersByDate(List<NewOrderItem> orderItems) {
//     orderItems.sort((a, b) => b.order.createdAt.compareTo(a.order.createdAt));
//     return orderItems;
//   }

//   // Sort orders by creation date (newest first) - for backward compatibility
//   static List<Order> sortOrdersByDateLegacy(List<Order> orders) {
//     orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
//     return orders;
//   }

//   // Get total estimated earnings from order items
//   static double getTotalEstimatedEarnings(List<NewOrderItem> orderItems) {
//     return orderItems.fold(0.0, (total, orderItem) {
//       // Extract numeric value from earning string (e.g., "₹50.00" -> 50.0)
//       final earningStr = orderItem.estimatedEarning.replaceAll(
//         RegExp(r'[^\d.]'),
//         '',
//       );
//       final earning = double.tryParse(earningStr) ?? 0.0;
//       return total + earning;
//     });
//   }

//   // Get orders by multiple statuses
//   static List<NewOrderItem> filterOrderItemsByMultipleStatuses(
//     List<NewOrderItem> orderItems,
//     List<String> statuses,
//   ) {
//     return orderItems
//         .where((orderItem) => statuses.contains(orderItem.order.status))
//         .toList();
//   }

//   // Get pending order items
//   static List<NewOrderItem> getPendingOrderItems(
//     List<NewOrderItem> orderItems,
//   ) {
//     const pendingStatuses = [
//       'Pending',
//       'pending',
//       'PENDING',
//       'Assigned',
//       'New',
//     ];
//     return filterOrderItemsByMultipleStatuses(orderItems, pendingStatuses);
//   }

//   // Get orders summary from order items
//   static Map<String, int> getOrdersSummary(List<NewOrderItem> orderItems) {
//     Map<String, int> summary = {};
//     for (final orderItem in orderItems) {
//       final status = orderItem.order.status;
//       summary[status] = (summary[status] ?? 0) + 1;
//     }
//     return summary;
//   }

//   // Get pharmacy details from order items
//   static List<String> getUniquePharmacyNames(List<NewOrderItem> orderItems) {
//     Set<String> pharmacyNames = {};
//     for (final orderItem in orderItems) {
//       for (final item in orderItem.order.orderItems) {
//         pharmacyNames.add(item.medicineId.pharmacyId.name);
//       }
//     }
//     return pharmacyNames.toList();
//   }

//   // Get total distance information
//   static Map<String, double> getTotalDistances(List<NewOrderItem> orderItems) {
//     double totalPickupDistance = 0.0;
//     double totalDropDistance = 0.0;

//     for (final orderItem in orderItems) {
//       // Extract numeric value from distance string (e.g., "97.90 km" -> 97.90)
//       final pickupStr = orderItem.pickupDistance.replaceAll(
//         RegExp(r'[^\d.]'),
//         '',
//       );
//       final dropStr = orderItem.dropDistance.replaceAll(RegExp(r'[^\d.]'), '');

//       totalPickupDistance += double.tryParse(pickupStr) ?? 0.0;
//       totalDropDistance += double.tryParse(dropStr) ?? 0.0;
//     }

//     return {
//       'totalPickup': totalPickupDistance,
//       'totalDrop': totalDropDistance,
//       'totalDistance': totalPickupDistance + totalDropDistance,
//     };
//   }
// }
















// services/new_order_service.dart
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:medical_delivery_app/constants/api_constant.dart';
import 'package:medical_delivery_app/models/order_model.dart';
import 'package:medical_delivery_app/utils/helper_function.dart';

class NewOrderService {
  static const Duration timeoutDuration = Duration(seconds: 30);

  // Get new orders for a rider
  static Future<NewOrderResponse?> getNewOrders(String riderId) async {
    try {
      final url = ApiConstant.getNewOrder(riderId);
      print("Url Printing $url");
      final token = await SharedPreferenceService.getToken();

      final headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

      // Add authorization header if token exists
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }

      final response = await http
          .get(Uri.parse(url), headers: headers)
          .timeout(timeoutDuration);

      print('response statuss codeeeeeeeeeeeeeeeeeeeee ${response.statusCode}');
      print('response statuss bodyyyyy ${response.body}');

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        return NewOrderResponse.fromJson(jsonResponse);
      } else if (response.statusCode == 404) {
        // No new orders found
        return NewOrderResponse(newOrders: []);
      } else {
        print('Failed to get new orders: ${response.statusCode}');
        print('Response body: ${response.body}');
        return null;
      }
    } on SocketException {
      print('No internet connection');
      return null;
    } on http.ClientException catch (e) {
      print('Client exception: $e');
      return null;
    } catch (e) {
      print('Error getting new orders: $e');
      return null;
    }
  }

  // Update order status with pharmacy ID
  static Future<UpdateOrderResponse?> updateOrderStatus(
    String riderId,
    String orderId,
    String newStatus,
    String pharmacyId, // Added pharmacy ID parameter
  ) async {
    try {
      final url = ApiConstant.updateOrderstatus(riderId);
      final token = await SharedPreferenceService.getToken();

      final headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

      // Add authorization header if token exists
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }

      final requestBody = UpdateOrderRequest(
        orderId: orderId,
        newStatus: newStatus,
        pharmacyId: pharmacyId, // Added pharmacy ID to request
      );

      final response = await http
          .put(
            Uri.parse(url),
            headers: headers,
            body: json.encode(requestBody.toJson()),
          )
          .timeout(timeoutDuration);

      print(
        'response status codeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee ${response.statusCode}',
      );
      print('response bodyyyyyyyyyyyyyyyyyyyyyy ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final jsonResponse = json.decode(response.body);
        return UpdateOrderResponse.fromJson(jsonResponse);
      } else {
        print('Failed to update order status: ${response.statusCode}');
        print('Response body: ${response.body}');
        return null;
      }
    } on SocketException {
      print('No internet connection');
      return null;
    } on http.ClientException catch (e) {
      print('Client exception: $e');
      return null;
    } catch (e) {
      print('Error updating order status: $e');
      return null;
    }
  }

  // Get order by ID from the list of new orders - returns NewOrderItem
  static Future<NewOrderItem?> getOrderItemById(
    String riderId,
    String orderId,
  ) async {
    try {
      final newOrderResponse = await getNewOrders(riderId);
      if (newOrderResponse != null) {
        for (final orderItem in newOrderResponse.newOrders) {
          if (orderItem.order.id == orderId) {
            return orderItem;
          }
        }
      }
      return null;
    } catch (e) {
      print('Error getting order item by ID: $e');
      return null;
    }
  }

  // Get order by ID from the list of new orders - returns just the Order
  static Future<Order?> getOrderById(String riderId, String orderId) async {
    try {
      final orderItem = await getOrderItemById(riderId, orderId);
      return orderItem?.order;
    } catch (e) {
      print('Error getting order by ID: $e');
      return null;
    }
  }

  // Check if there are any new orders
  static Future<bool> hasNewOrders(String riderId) async {
    try {
      final newOrderResponse = await getNewOrders(riderId);
      return newOrderResponse != null && newOrderResponse.newOrders.isNotEmpty;
    } catch (e) {
      print('Error checking for new orders: $e');
      return false;
    }
  }

  // Get orders count
  static Future<int> getNewOrdersCount(String riderId) async {
    try {
      final newOrderResponse = await getNewOrders(riderId);
      return newOrderResponse?.newOrders.length ?? 0;
    } catch (e) {
      print('Error getting orders count: $e');
      return 0;
    }
  }

  // Filter order items by status
  static List<NewOrderItem> filterOrderItemsByStatus(
    List<NewOrderItem> orderItems,
    String status,
  ) {
    return orderItems
        .where((orderItem) => orderItem.order.status == status)
        .toList();
  }

  // Filter orders by status (for backward compatibility)
  static List<Order> filterOrdersByStatus(List<Order> orders, String status) {
    return orders.where((order) => order.status == status).toList();
  }

  // Sort order items by creation date (newest first)
  static List<NewOrderItem> sortOrdersByDate(List<NewOrderItem> orderItems) {
    orderItems.sort((a, b) => b.order.createdAt.compareTo(a.order.createdAt));
    return orderItems;
  }

  // Sort orders by creation date (newest first) - for backward compatibility
  static List<Order> sortOrdersByDateLegacy(List<Order> orders) {
    orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return orders;
  }

  // Get total estimated earnings from order items
  static double getTotalEstimatedEarnings(List<NewOrderItem> orderItems) {
    return orderItems.fold(0.0, (total, orderItem) {
      // Extract numeric value from earning string (e.g., "₹50.00" -> 50.0)
      final earningStr = orderItem.estimatedEarning.replaceAll(
        RegExp(r'[^\d.]'),
        '',
      );
      final earning = double.tryParse(earningStr) ?? 0.0;
      return total + earning;
    });
  }

  // Get orders by multiple statuses
  static List<NewOrderItem> filterOrderItemsByMultipleStatuses(
    List<NewOrderItem> orderItems,
    List<String> statuses,
  ) {
    return orderItems
        .where((orderItem) => statuses.contains(orderItem.order.status))
        .toList();
  }

  // Get pending order items
  static List<NewOrderItem> getPendingOrderItems(
    List<NewOrderItem> orderItems,
  ) {
    const pendingStatuses = [
      'Pending',
      'pending',
      'PENDING',
      'Assigned',
      'New',
    ];
    return filterOrderItemsByMultipleStatuses(orderItems, pendingStatuses);
  }

  // Get orders summary from order items
  static Map<String, int> getOrdersSummary(List<NewOrderItem> orderItems) {
    Map<String, int> summary = {};
    for (final orderItem in orderItems) {
      final status = orderItem.order.status;
      summary[status] = (summary[status] ?? 0) + 1;
    }
    return summary;
  }

  // Get pharmacy details from order items
  static List<String> getUniquePharmacyNames(List<NewOrderItem> orderItems) {
    Set<String> pharmacyNames = {};
    for (final orderItem in orderItems) {
      for (final item in orderItem.order.orderItems) {
        pharmacyNames.add(item.medicineId.pharmacyId.name);
      }
    }
    return pharmacyNames.toList();
  }

  // Get total distance information
  static Map<String, double> getTotalDistances(List<NewOrderItem> orderItems) {
    double totalPickupDistance = 0.0;
    double totalDropDistance = 0.0;

    for (final orderItem in orderItems) {
      // Extract numeric value from distance string (e.g., "97.90 km" -> 97.90)
      final pickupStr = orderItem.pickupDistance.replaceAll(
        RegExp(r'[^\d.]'),
        '',
      );
      final dropStr = orderItem.dropDistance.replaceAll(RegExp(r'[^\d.]'), '');

      totalPickupDistance += double.tryParse(pickupStr) ?? 0.0;
      totalDropDistance += double.tryParse(dropStr) ?? 0.0;
    }

    return {
      'totalPickup': totalPickupDistance,
      'totalDrop': totalDropDistance,
      'totalDistance': totalPickupDistance + totalDropDistance,
    };
  }
}
