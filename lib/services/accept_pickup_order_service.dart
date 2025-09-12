// accept_pickup_service.dart
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:medical_delivery_app/constants/api_constant.dart';
import 'package:medical_delivery_app/models/accepted_order_model.dart';

class AcceptPickupOrderService {
  // Get accepted orders for a rider
  static Future<AcceptPickupResponse?> getAcceptedOrders(String riderId) async {
    try {
      final url = ApiConstant.acceptorder(riderId);
      print('Fetching accepted orders from: $url');

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 30));

      print('Response Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return AcceptPickupResponse.fromJson(jsonData);
      } else {
        print('Error: Failed to fetch accepted orders - Status: ${response.statusCode}');
        return null;
      }
    } on SocketException catch (e) {
      print('Network Error: $e');
      return null;
    } on FormatException catch (e) {
      print('JSON Format Error: $e');
      return null;
    } on http.ClientException catch (e) {
      print('HTTP Client Error: $e');
      return null;
    } catch (e) {
      print('Unexpected Error: $e');
      return null;
    }
  }

  // Get picked up orders for a rider
  static Future<AcceptPickupResponse?> getPickedUpOrders(String riderId) async {
    try {
      final url = ApiConstant.pickedorder(riderId);
      print('Fetching picked up orders from: $url');

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 30));

      print('Response Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return AcceptPickupResponse.fromJson(jsonData);
      } else {
        print('Error: Failed to fetch picked up orders - Status: ${response.statusCode}');
        return null;
      }
    } on SocketException catch (e) {
      print('Network Error: $e');
      return null;
    } on FormatException catch (e) {
      print('JSON Format Error: $e');
      return null;
    } on http.ClientException catch (e) {
      print('HTTP Client Error: $e');
      return null;
    } catch (e) {
      print('Unexpected Error: $e');
      return null;
    }
  }

  // Update order status
  static Future<bool> updateOrderStatus({
    required String riderId,
    required String orderId,
    required String status,
  }) async {
    try {
      final url = ApiConstant.updateOrderstatus(riderId);
      print('Updating order status at: $url');

      final requestBody = {
        'orderId': orderId,
        'status': status,
      };

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(requestBody),
      ).timeout(const Duration(seconds: 30));

      print('Update Status Response Code: ${response.statusCode}');
      print('Update Status Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        return responseData['success'] ?? false;
      } else {
        print('Error: Failed to update order status - Status: ${response.statusCode}');
        return false;
      }
    } on SocketException catch (e) {
      print('Network Error: $e');
      return false;
    } on FormatException catch (e) {
      print('JSON Format Error: $e');
      return false;
    } on http.ClientException catch (e) {
      print('HTTP Client Error: $e');
      return false;
    } catch (e) {
      print('Unexpected Error: $e');
      return false;
    }
  }

  // Helper method to format distance
  static String formatDistance(String distance) {
    try {
      final double distanceValue = double.parse(distance);
      if (distanceValue < 1000) {
        return '${distanceValue.toStringAsFixed(0)} m';
      } else {
        return '${(distanceValue / 1000).toStringAsFixed(2)} km';
      }
    } catch (e) {
      return distance;
    }
  }

  // Helper method to format time
  static String formatTime(String timeString) {
    try {
      final DateTime time = DateTime.parse(timeString);
      final int hour = time.hour;
      final int minute = time.minute;
      final String amPm = hour >= 12 ? 'PM' : 'AM';
      final int displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      
      return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $amPm';
    } catch (e) {
      return timeString;
    }
  }

  // Helper method to calculate estimated delivery time
  static String calculateEstimatedDeliveryTime(String pickupTime, double distance) {
    try {
      final DateTime pickup = DateTime.parse(pickupTime);
      // Assuming average speed of 30 km/h
      final double timeInHours = distance / 30;
      final int timeInMinutes = (timeInHours * 60).round();
      
      final DateTime estimatedDelivery = pickup.add(Duration(minutes: timeInMinutes));
      return formatTime(estimatedDelivery.toIso8601String());
    } catch (e) {
      return 'N/A';
    }
  }
}