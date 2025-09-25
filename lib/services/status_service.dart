// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:medical_delivery_app/constants/api_constant.dart';
// import 'package:medical_delivery_app/utils/helper_function.dart';

// class StatusService {
//   // Get orders by status
//   static Future<Map<String, dynamic>> getOrdersByStatus({
//     required String status,
//   }) async {
//     try {
//       final riderData = await SharedPreferenceService.getRiderData();
//       if (riderData == null) {
//         return {
//           'success': false,
//           'message': 'No rider data found',
//           'orders': []
//         };
//       }

//       final url = '${ApiConstant.baseUrl}${ApiConstant.singlestatusApi}'
//           .replaceAll(':riderId', riderData.id!)
//           .replaceAll('status=Pending', 'status=$status');

//       final response = await http.get(
//         Uri.parse(url),
//         headers: {
//           'Content-Type': 'application/json',
//         },
//       );

//       if (response.statusCode == 200) {
//         final responseData = json.decode(response.body);
//         return {
//           'success': true,
//           'message': responseData['message'] ?? 'Orders fetched successfully',
//           'orders': responseData['orders'] ?? []
//         };
//       } else {
//         return {
//           'success': false,
//           'message': 'Failed to fetch orders',
//           'orders': []
//         };
//       }
//     } catch (e) {
//       return {
//         'success': false,
//         'message': 'Network error: ${e.toString()}',
//         'orders': []
//       };
//     }
//   }

//   // Update order status
//   static Future<Map<String, dynamic>> updateOrderStatus({
//     required String orderId,
//     required String newStatus,
//     String? notes,
//   }) async {
//     try {
//       final riderData = await SharedPreferenceService.getRiderData();
//       if (riderData == null) {
//         return {
//           'success': false,
//           'message': 'No rider data found'
//         };
//       }

//       final url = ApiConstant.updateOrderstatus(riderData.id!);
      
//       final requestBody = {
//         'orderId': orderId,
//         'status': newStatus,
//         if (notes != null && notes.isNotEmpty) 'notes': notes,
//       };

//       final response = await http.put(
//         Uri.parse(url),
//         headers: {
//           'Content-Type': 'application/json',
//         },
//         body: json.encode(requestBody),
//       );

//       final responseData = json.decode(response.body);

//       if (response.statusCode == 200) {
//         return {
//           'success': true,
//           'message': responseData['message'] ?? 'Order status updated successfully',
//           'data': responseData
//         };
//       } else {
//         return {
//           'success': false,
//           'message': responseData['message'] ?? 'Failed to update order status'
//         };
//       }
//     } catch (e) {
//       return {
//         'success': false,
//         'message': 'Network error: ${e.toString()}'
//       };
//     }
//   }

//   // Get all pending orders
//   static Future<Map<String, dynamic>> getPendingOrders() async {
//     return await getOrdersByStatus(status: 'Pending');
//   }

//   // Get all accepted orders
//   static Future<Map<String, dynamic>> getAcceptedOrders() async {
//     return await getOrdersByStatus(status: 'Accepted');
//   }

//   // Get all picked up orders
//   static Future<Map<String, dynamic>> getPickedUpOrders() async {
//     return await getOrdersByStatus(status: 'Picked Up');
//   }

//   // Get all delivered orders
//   static Future<Map<String, dynamic>> getDeliveredOrders() async {
//     return await getOrdersByStatus(status: 'Delivered');
//   }

//   // Accept an order
//   static Future<Map<String, dynamic>> acceptOrder(String orderId) async {
//     return await updateOrderStatus(
//       orderId: orderId,
//       newStatus: 'Accepted',
//     );
//   }

//   // Mark order as picked up
//   static Future<Map<String, dynamic>> pickupOrder(String orderId) async {
//     return await updateOrderStatus(
//       orderId: orderId,
//       newStatus: 'Picked Up',
//     );
//   }

//   // Mark order as delivered
//   static Future<Map<String, dynamic>> deliverOrder(String orderId, {String? notes}) async {
//     return await updateOrderStatus(
//       orderId: orderId,
//       newStatus: 'Delivered',
//       notes: notes,
//     );
//   }

//   // Get order details by ID
//   static Future<Map<String, dynamic>> getOrderDetails(String orderId) async {
//     try {
//       final riderData = await SharedPreferenceService.getRiderData();
//       if (riderData == null) {
//         return {
//           'success': false,
//           'message': 'No rider data found'
//         };
//       }

//       // Since there's no specific endpoint for single order, we'll fetch all orders
//       // and filter by orderId (you might want to add a specific endpoint for this)
//       final pendingOrders = await getPendingOrders();
//       final acceptedOrders = await getAcceptedOrders();
//       final pickedUpOrders = await getPickedUpOrders();
//       final deliveredOrders = await getDeliveredOrders();

//       List<dynamic> allOrders = [
//         ...pendingOrders['orders'],
//         ...acceptedOrders['orders'],
//         ...pickedUpOrders['orders'],
//         ...deliveredOrders['orders'],
//       ];

//       final order = allOrders.firstWhere(
//         (order) => order['_id'] == orderId,
//         orElse: () => null,
//       );

//       if (order != null) {
//         return {
//           'success': true,
//           'message': 'Order found',
//           'order': order
//         };
//       } else {
//         return {
//           'success': false,
//           'message': 'Order not found'
//         };
//       }
//     } catch (e) {
//       return {
//         'success': false,
//         'message': 'Error fetching order details: ${e.toString()}'
//       };
//     }
//   }
// }














// services/status_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:medical_delivery_app/utils/helper_function.dart';
import '../constants/api_constant.dart';
import '../models/details_model.dart';


class StatusService {
  
  // Get orders by status for a specific rider
  Future<OrderResponse?> getOrdersByStatus({
    required String riderId,
    required String status,
  }) async {
    try {
      // Get auth token from shared preferences
      final token = await SharedPreferenceService.getToken();
      
      // Build the URL with query parameters
      final url = Uri.parse(
        '${ApiConstant.baseUrl}api/rider/orders/$riderId?status=$status'
      );
      
      // Prepare headers
      final headers = {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };
      
      print('Making API call to: $url');
      print('Headers: $headers');
      
      // Make the API call
      final response = await http.get(url, headers: headers);
      
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');
      
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return OrderResponse.fromJson(jsonData);
      } else {
        print('API Error: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error in getOrdersByStatus: $e');
      return null;
    }
  }

  // Get pending orders
  Future<OrderResponse?> getPendingOrders(String riderId) async {
    return await getOrdersByStatus(riderId: riderId, status: 'Pending');
  }

  // Get accepted orders
  Future<OrderResponse?> getAcceptedOrders(String riderId) async {
    return await getOrdersByStatus(riderId: riderId, status: 'Accepted');
  }

  // Get picked up orders
  Future<OrderResponse?> getPickedUpOrders(String riderId) async {
    return await getOrdersByStatus(riderId: riderId, status: 'Picked Up');
  }

  // Get delivered orders
  Future<OrderResponse?> getDeliveredOrders(String riderId) async {
    return await getOrdersByStatus(riderId: riderId, status: 'Delivered');
  }

  // Get cancelled orders
  Future<OrderResponse?> getCancelledOrders(String riderId) async {
    return await getOrdersByStatus(riderId: riderId, status: 'Cancelled');
  }

  // Get all orders (no status filter)
  Future<OrderResponse?> getAllOrders(String riderId) async {
    try {
      final token = await SharedPreferenceService.getToken();
      
      final url = Uri.parse('${ApiConstant.baseUrl}api/rider/orders/$riderId');
      
      final headers = {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };
      
      final response = await http.get(url, headers: headers);
      
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return OrderResponse.fromJson(jsonData);
      } else {
        print('API Error: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error in getAllOrders: $e');
      return null;
    }
  }

  // Update order status (if needed)
  Future<bool> updateOrderStatus({
    required String riderId,
    required String orderId,
    required String newStatus,
  }) async {
    try {
      final token = await SharedPreferenceService.getToken();
      
      final url = Uri.parse(ApiConstant.updateOrderstatus(riderId));
      
      final headers = {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };
      
      final body = json.encode({
        'orderId': orderId,
        'status': newStatus,
      });
      
      final response = await http.put(url, headers: headers, body: body);
      
      if (response.statusCode == 200) {
        return true;
      } else {
        print('Update Status Error: ${response.statusCode} - ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error in updateOrderStatus: $e');
      return false;
    }
  }
}