import 'package:flutter/material.dart';
import 'package:medical_delivery_app/models/order_model.dart';
import 'package:medical_delivery_app/services/order_delivered_service.dart';

class OrderDeliveredProvider extends ChangeNotifier {
  bool _isLoading = false;
  String _message = '';
  bool _isSuccess = false;
  Order? _currentOrder;
  List<Order> _deliveredOrders = [];

  // Getters
  bool get isLoading => _isLoading;
  String get message => _message;
  bool get isSuccess => _isSuccess;
  Order? get currentOrder => _currentOrder;
  List<Order> get deliveredOrders => _deliveredOrders;

  // Set loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Set message
  void _setMessage(String message) {
    _message = message;
    notifyListeners();
  }

  // Set success state
  void _setSuccess(bool success) {
    _isSuccess = success;
    notifyListeners();
  }

  // Clear message
  void clearMessage() {
    _message = '';
    _isSuccess = false;
    notifyListeners();
  }

  // Deliver order
  Future<bool> deliverOrder({
    required String orderId,
  }) async {
    try {
      _setLoading(true);
      _setMessage('');
      _setSuccess(false);

      final result = await OrderDeliveredService.deliverOrder(
        orderId: orderId,
      );

      if (result['success'] == true) {
        _setMessage(result['message'] ?? 'Order delivered successfully!');
        _setSuccess(true);
        
        // Add to delivered orders list if current order exists
        if (_currentOrder != null && _currentOrder!.id == orderId) {
          _deliveredOrders.add(_currentOrder!);
          _currentOrder = null;
        }
        
        _setLoading(false);
        return true;
      } else {
        _setMessage(result['message'] ?? 'Failed to deliver order');
        _setSuccess(false);
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setMessage('Error: ${e.toString()}');
      _setSuccess(false);
      _setLoading(false);
      return false;
    }
  }

  // Update order status
  Future<bool> updateOrderStatus({
    required String orderId,
    required String newStatus,
  }) async {
    try {
      _setLoading(true);
      _setMessage('');
      _setSuccess(false);

      final result = await OrderDeliveredService.updateOrderStatus(
        orderId: orderId,
        newStatus: newStatus,
      );

      if (result['success'] == true) {
        _setMessage(result['message'] ?? 'Order status updated successfully!');
        _setSuccess(true);
        
        // Update current order status if it matches
        if (_currentOrder != null && _currentOrder!.id == orderId) {
          // Create a new Order object with updated status
          _currentOrder = Order(
            id: _currentOrder!.id,
            userId: _currentOrder!.userId,
            deliveryAddress: _currentOrder!.deliveryAddress,
            orderItems: _currentOrder!.orderItems,
            statusTimeline: _currentOrder!.statusTimeline,
            totalAmount: _currentOrder!.totalAmount,
            notes: _currentOrder!.notes,
            voiceNoteUrl: _currentOrder!.voiceNoteUrl,
            paymentMethod: _currentOrder!.paymentMethod,
            status: newStatus, // Updated status
            assignedRider: _currentOrder!.assignedRider,
            assignedRiderStatus: _currentOrder!.assignedRiderStatus,
            createdAt: _currentOrder!.createdAt,
            updatedAt: DateTime.now(), orderId: currentOrder!.orderId, pharmacyResponses: [], // Updated timestamp
          );
        }
        
        _setLoading(false);
        return true;
      } else {
        _setMessage(result['message'] ?? 'Failed to update order status');
        _setSuccess(false);
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setMessage('Error: ${e.toString()}');
      _setSuccess(false);
      _setLoading(false);
      return false;
    }
  }

  // Set current order
  void setCurrentOrder(Order order) {
    _currentOrder = order;
    notifyListeners();
  }

  // Get order details
  Future<bool> getOrderDetails({
    required String orderId,
  }) async {
    try {
      _setLoading(true);
      _setMessage('');

      final result = await OrderDeliveredService.getOrderDetails(
        orderId: orderId,
      );

      if (result['success'] == true) {
        // Parse the order data if available
        if (result['data'] != null && result['data']['order'] != null) {
          _currentOrder = Order.fromJson(result['data']['order']);
        }
        _setMessage('Order details loaded successfully');
        _setSuccess(true);
        _setLoading(false);
        return true;
      } else {
        _setMessage(result['message'] ?? 'Failed to load order details');
        _setSuccess(false);
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setMessage('Error: ${e.toString()}');
      _setSuccess(false);
      _setLoading(false);
      return false;
    }
  }

  // Mark order as picked up
  Future<bool> markAsPickedUp(String orderId) async {
    return await updateOrderStatus(
      orderId: orderId,
      newStatus: 'picked_up',
    );
  }

  // Mark order as on the way
  Future<bool> markAsOnTheWay(String orderId) async {
    return await updateOrderStatus(
      orderId: orderId,
      newStatus: 'on_the_way',
    );
  }

  // Mark order as delivered
  Future<bool> markAsDelivered(String orderId) async {
    return await deliverOrder(orderId: orderId);
  }

  // Clear current order
  void clearCurrentOrder() {
    _currentOrder = null;
    notifyListeners();
  }

  // Clear delivered orders
  void clearDeliveredOrders() {
    _deliveredOrders.clear();
    notifyListeners();
  }

  // Reset provider state
  void reset() {
    _isLoading = false;
    _message = '';
    _isSuccess = false;
    _currentOrder = null;
    _deliveredOrders.clear();
    notifyListeners();
  }
}