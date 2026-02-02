import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:medical_delivery_app/constants/api_constant.dart';
import 'package:medical_delivery_app/models/order_model.dart';
import 'package:medical_delivery_app/utils/helper_function.dart';

class OrderDeliveredService {
  
  // Update order status to delivered
  static Future<Map<String, dynamic>> deliverOrder({
    required String orderId,
  }) async {
    try {
      // Get rider data from shared preferences
      final riderData = await SharedPreferenceService.getRiderData();
      if (riderData == null) {
        return {
          'success': false,
          'message': 'Rider data not found. Please login again.',
        };
      }

      final String riderId = riderData.id;
      final String url = ApiConstant.updatedeliverorder(riderId, orderId);

      final response = await http.put(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      final Map<String, dynamic> responseData = json.decode(response.body);

      print('response status codeeeeeeeeeeeee${response.statusCode}');
      print('response bodyyyyyyyyyyyyyyyyyyyy${response.body}');
      


      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': responseData['message'] ?? 'Order delivered successfully',
          'data': responseData,
        };
      } else {
        return {
          'success': false,
          'message': responseData['message'] ?? 'Failed to deliver order',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Error delivering order: ${e.toString()}',
      };
    }
  }

  // Update order status (generic method)
  static Future<Map<String, dynamic>> updateOrderStatus({
    required String orderId,
    required String newStatus,
    String? pharmacyId,
  }) async {
    try {
      // Get rider data from shared preferences
      final riderData = await SharedPreferenceService.getRiderData();
      if (riderData == null) {
        return {
          'success': false,
          'message': 'Rider data not found. Please login again.',
        };
      }

      final String riderId = riderData.id;
      final String url = ApiConstant.updateOrderstatus(riderId);

      final UpdateOrderRequest request = UpdateOrderRequest(
        orderId: orderId,
        newStatus: newStatus,
        pharmacyId: pharmacyId!
      );

      final response = await http.put(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(request.toJson()),
      );

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': responseData['message'] ?? 'Order status updated successfully',
          'data': responseData,
        };
      } else {
        return {
          'success': false,
          'message': responseData['message'] ?? 'Failed to update order status',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Error updating order status: ${e.toString()}',
      };
    }
  }

  // Get order details by ID (if needed for delivery confirmation)
  static Future<Map<String, dynamic>> getOrderDetails({
    required String orderId,
  }) async {
    try {
      // Get rider data from shared preferences
      final riderData = await SharedPreferenceService.getRiderData();
      if (riderData == null) {
        return {
          'success': false,
          'message': 'Rider data not found. Please login again.',
        };
      }

      final String riderId = riderData.id;
      // Note: You might need to add a specific endpoint for getting order details
      // This is a placeholder assuming you have such an endpoint
      final String url = '${ApiConstant.baseUrl}api/rider/order-details/$riderId/$orderId';

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': 'Order details retrieved successfully',
          'data': responseData,
        };
      } else {
        return {
          'success': false,
          'message': responseData['message'] ?? 'Failed to get order details',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Error getting order details: ${e.toString()}',
      };
    }
  }
}