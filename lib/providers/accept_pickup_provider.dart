// accept_pickup_provider.dart
import 'package:flutter/material.dart';
import 'package:medical_delivery_app/models/accepted_order_model.dart';
import 'package:medical_delivery_app/services/accept_pickup_order_service.dart';
import 'package:medical_delivery_app/utils/helper_function.dart';


class AcceptPickupProvider extends ChangeNotifier {
  List<AcceptedOrder> _acceptedOrders = [];
  List<AcceptedOrder> _pickedUpOrders = [];
  bool _isLoading = false;
  String _errorMessage = '';
  String? _riderId;

  // Getters
  List<AcceptedOrder> get acceptedOrders => _acceptedOrders;
  List<AcceptedOrder> get pickedUpOrders => _pickedUpOrders;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  String? get riderId => _riderId;

  // Combined orders list
  List<AcceptedOrder> get allOrders => [..._acceptedOrders, ..._pickedUpOrders];

  // Constructor
  AcceptPickupProvider() {
    _initializeProvider();
  }

  // Initialize provider with rider data
  Future<void> _initializeProvider() async {
    try {
      final riderData = await SharedPreferenceService.getRiderData();
      if (riderData != null) {
        _riderId = riderData.id;
        notifyListeners();
      }
    } catch (e) {
      _setError('Failed to initialize rider data: $e');
    }
  }

  // Set loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Set error message
  void _setError(String error) {
    _errorMessage = error;
    _isLoading = false;
    notifyListeners();
  }

  // Clear error message
  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }

  // Fetch accepted orders
  Future<void> fetchAcceptedOrders({bool showLoading = true}) async {
    if (_riderId == null) {
      _setError('Rider ID not found. Please login again.');
      return;
    }

    try {
      if (showLoading) _setLoading(true);
      clearError();

      print('lllllllllllllllllllllllllllllllllllllllllllllllllllllll');

   
      final response = await AcceptPickupOrderService.getAcceptedOrders(_riderId!);

      print('hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh');
      
      if (response != null) {
        print('mmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmm');
        _acceptedOrders = response.acceptedOrders;
        _isLoading = false;
        notifyListeners();
      } else {
                print('kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk');

        _setError('Failed to fetch accepted orders');
      }
    } catch (e) {
              print('jjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjj');

      _setError('Error fetching accepted orders: $e');
    }
  }

  // Fetch picked up orders
  Future<void> fetchPickedUpOrders({bool showLoading = true}) async {
    if (_riderId == null) {
      _setError('Rider ID not found. Please login again.');
      return;
    }

    try {
      if (showLoading) _setLoading(true);
      clearError();

      final response = await AcceptPickupOrderService.getPickedUpOrders(_riderId!);
      
      if (response != null) {
        _pickedUpOrders = response.acceptedOrders;
        _isLoading = false;
        notifyListeners();
      } else {
        _setError('Failed to fetch picked up orders');
      }
    } catch (e) {
      _setError('Error fetching picked up orders: $e');
    }
  }

  // Fetch both accepted and picked up orders
  Future<void> fetchAllOrders({bool showLoading = true}) async {
    if (_riderId == null) {
      _setError('Rider ID not found. Please login again.');
      return;
    }

    try {
      if (showLoading) _setLoading(true);
      clearError();

      // Fetch both types of orders concurrently
      final futures = await Future.wait([
        AcceptPickupOrderService.getAcceptedOrders(_riderId!),
        AcceptPickupOrderService.getPickedUpOrders(_riderId!),
      ]);

      final acceptedResponse = futures[0];
      final pickedUpResponse = futures[1];

      if (acceptedResponse != null) {
        _acceptedOrders = acceptedResponse.acceptedOrders;
      }

      if (pickedUpResponse != null) {
        _pickedUpOrders = pickedUpResponse.acceptedOrders;
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _setError('Error fetching orders: $e');
    }
  }

  // Update order status
  Future<bool> updateOrderStatus(String orderId, String status) async {
    if (_riderId == null) {
      _setError('Rider ID not found. Please login again.');
      return false;
    }

    try {
      _setLoading(true);
      clearError();

      final success = await AcceptPickupOrderService.updateOrderStatus(
        riderId: _riderId!,
        orderId: orderId,
        status: status,
      );

      if (success) {
        // Refresh orders after successful update
        await fetchAllOrders(showLoading: false);
        return true;
      } else {
        _setError('Failed to update order status');
        return false;
      }
    } catch (e) {
      _setError('Error updating order status: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Get order by ID
  AcceptedOrder? getOrderById(String orderId) {
    try {
      return allOrders.firstWhere((order) => order.order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  // Get orders by status
  List<AcceptedOrder> getOrdersByStatus(String status) {
    return allOrders.where((order) => order.order.status == status).toList();
  }

  // Get total order count
  int get totalOrderCount => allOrders.length;

  // Get accepted orders count
  int get acceptedOrderCount => _acceptedOrders.length;

  // Get picked up orders count
  int get pickedUpOrderCount => _pickedUpOrders.length;

  // Check if orders are empty
  bool get hasOrders => allOrders.isNotEmpty;
  bool get hasAcceptedOrders => _acceptedOrders.isNotEmpty;
  bool get hasPickedUpOrders => _pickedUpOrders.isNotEmpty;

  // Refresh all data
  Future<void> refreshData() async {
    await fetchAllOrders();
  }

  // Filter orders by payment method
  List<AcceptedOrder> getOrdersByPaymentMethod(String paymentMethod) {
    return allOrders.where((order) => order.order.paymentMethod == paymentMethod).toList();
  }

  // Get total amount for all orders
  double get totalOrderAmount {
    return allOrders.fold(0.0, (sum, order) => sum + order.order.totalAmount);
  }

  // Sort orders by creation date (newest first)
  List<AcceptedOrder> get ordersNewestFirst {
    final sorted = List<AcceptedOrder>.from(allOrders);
    sorted.sort((a, b) => DateTime.parse(b.order.createdAt).compareTo(DateTime.parse(a.order.createdAt)));
    return sorted;
  }

  // Sort orders by creation date (oldest first)
  List<AcceptedOrder> get ordersOldestFirst {
    final sorted = List<AcceptedOrder>.from(allOrders);
    sorted.sort((a, b) => DateTime.parse(a.order.createdAt).compareTo(DateTime.parse(b.order.createdAt)));
    return sorted;
  }

  // Set rider ID manually (if needed)
  void setRiderId(String riderId) {
    _riderId = riderId;
    notifyListeners();
  }

  // Clear all data
  void clearData() {
    _acceptedOrders.clear();
    _pickedUpOrders.clear();
    _errorMessage = '';
    _isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    clearData();
    super.dispose();
  }
}