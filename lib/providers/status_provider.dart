// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/services/status_service.dart';

// class StatusProvider extends ChangeNotifier {
//   // Loading states
//   bool _isLoading = false;
//   bool _isUpdatingStatus = false;
  
//   // Data
//   List<dynamic> _pendingOrders = [];
//   List<dynamic> _acceptedOrders = [];
//   List<dynamic> _pickedUpOrders = [];
//   List<dynamic> _deliveredOrders = [];
//   Map<String, dynamic>? _currentOrderDetails;
  
//   // Error handling
//   String? _errorMessage;
//   String? _successMessage;

//   // Getters
//   bool get isLoading => _isLoading;
//   bool get isUpdatingStatus => _isUpdatingStatus;
//   List<dynamic> get pendingOrders => _pendingOrders;
//   List<dynamic> get acceptedOrders => _acceptedOrders;
//   List<dynamic> get pickedUpOrders => _pickedUpOrders;
//   List<dynamic> get deliveredOrders => _deliveredOrders;
//   Map<String, dynamic>? get currentOrderDetails => _currentOrderDetails;
//   String? get errorMessage => _errorMessage;
//   String? get successMessage => _successMessage;

//   // Clear messages
//   void clearMessages() {
//     _errorMessage = null;
//     _successMessage = null;
//     notifyListeners();
//   }

//   // Set loading state
//   void _setLoading(bool value) {
//     _isLoading = value;
//     notifyListeners();
//   }

//   // Set updating status state
//   void _setUpdatingStatus(bool value) {
//     _isUpdatingStatus = value;
//     notifyListeners();
//   }

//   // Set error message
//   void _setError(String message) {
//     _errorMessage = message;
//     _successMessage = null;
//     notifyListeners();
//   }

//   // Set success message
//   void _setSuccess(String message) {
//     _successMessage = message;
//     _errorMessage = null;
//     notifyListeners();
//   }

//   // Fetch orders by status
//   Future<void> fetchOrdersByStatus(String status) async {
//     _setLoading(true);
//     clearMessages();

//     try {
//       final response = await StatusService.getOrdersByStatus(status: status);
      
//       if (response['success']) {
//         switch (status.toLowerCase()) {
//           case 'pending':
//             _pendingOrders = response['orders'];
//             break;
//           case 'accepted':
//             _acceptedOrders = response['orders'];
//             break;
//           case 'picked up':
//             _pickedUpOrders = response['orders'];
//             break;
//           case 'delivered':
//             _deliveredOrders = response['orders'];
//             break;
//         }
//         _setSuccess(response['message']);
//       } else {
//         _setError(response['message']);
//       }
//     } catch (e) {
//       _setError('Failed to fetch orders: ${e.toString()}');
//     } finally {
//       _setLoading(false);
//     }
//   }

//   // Fetch all order types
//   Future<void> fetchAllOrders() async {
//     _setLoading(true);
//     clearMessages();

//     try {
//       final results = await Future.wait([
//         StatusService.getPendingOrders(),
//         StatusService.getAcceptedOrders(),
//         StatusService.getPickedUpOrders(),
//         StatusService.getDeliveredOrders(),
//       ]);

//       _pendingOrders = results[0]['success'] ? results[0]['orders'] : [];
//       _acceptedOrders = results[1]['success'] ? results[1]['orders'] : [];
//       _pickedUpOrders = results[2]['success'] ? results[2]['orders'] : [];
//       _deliveredOrders = results[3]['success'] ? results[3]['orders'] : [];

//       _setSuccess('All orders fetched successfully');
//     } catch (e) {
//       _setError('Failed to fetch all orders: ${e.toString()}');
//     } finally {
//       _setLoading(false);
//     }
//   }

//   // Update order status
//   Future<bool> updateOrderStatus({
//     required String orderId,
//     required String newStatus,
//     String? notes,
//   }) async {
//     _setUpdatingStatus(true);
//     clearMessages();

//     try {
//       final response = await StatusService.updateOrderStatus(
//         orderId: orderId,
//         newStatus: newStatus,
//         notes: notes,
//       );

//       if (response['success']) {
//         _setSuccess(response['message']);
//         // Refresh orders after successful update
//         await fetchAllOrders();
//         return true;
//       } else {
//         _setError(response['message']);
//         return false;
//       }
//     } catch (e) {
//       _setError('Failed to update order status: ${e.toString()}');
//       return false;
//     } finally {
//       _setUpdatingStatus(false);
//     }
//   }

//   // Accept order
//   Future<bool> acceptOrder(String orderId) async {
//     return await updateOrderStatus(orderId: orderId, newStatus: 'Accepted');
//   }

//   // Pickup order
//   Future<bool> pickupOrder(String orderId) async {
//     return await updateOrderStatus(orderId: orderId, newStatus: 'Picked Up');
//   }

//   // Deliver order
//   Future<bool> deliverOrder(String orderId, {String? notes}) async {
//     return await updateOrderStatus(
//       orderId: orderId,
//       newStatus: 'Delivered',
//       notes: notes,
//     );
//   }

//   // Get order details
//   Future<void> fetchOrderDetails(String orderId) async {
//     _setLoading(true);
//     clearMessages();

//     try {
//       final response = await StatusService.getOrderDetails(orderId);
      
//       if (response['success']) {
//         _currentOrderDetails = response['order'];
//         _setSuccess(response['message']);
//       } else {
//         _currentOrderDetails = null;
//         _setError(response['message']);
//       }
//     } catch (e) {
//       _currentOrderDetails = null;
//       _setError('Failed to fetch order details: ${e.toString()}');
//     } finally {
//       _setLoading(false);
//     }
//   }

//   // Get total orders count
//   int get totalOrdersCount {
//     return _pendingOrders.length + 
//            _acceptedOrders.length + 
//            _pickedUpOrders.length + 
//            _deliveredOrders.length;
//   }

//   // Get orders by status for UI
//   List<dynamic> getOrdersByStatus(String status) {
//     switch (status.toLowerCase()) {
//       case 'pending':
//         return _pendingOrders;
//       case 'accepted':
//         return _acceptedOrders;
//       case 'picked up':
//         return _pickedUpOrders;
//       case 'delivered':
//         return _deliveredOrders;
//       default:
//         return [];
//     }
//   }

//   // Check if order exists in any status
//   bool orderExists(String orderId) {
//     return [..._pendingOrders, ..._acceptedOrders, ..._pickedUpOrders, ..._deliveredOrders]
//         .any((order) => order['_id'] == orderId);
//   }

//   // Get order by ID from all orders
//   Map<String, dynamic>? getOrderById(String orderId) {
//     try {
//       return [..._pendingOrders, ..._acceptedOrders, ..._pickedUpOrders, ..._deliveredOrders]
//           .firstWhere((order) => order['_id'] == orderId);
//     } catch (e) {
//       return null;
//     }
//   }

//   // Refresh specific order status
//   Future<void> refreshOrderStatus(String currentStatus) async {
//     await fetchOrdersByStatus(currentStatus);
//   }
// }
















// providers/status_provider.dart
import 'package:flutter/material.dart';
import 'package:medical_delivery_app/utils/helper_function.dart';
import '../models/details_model.dart';
import '../services/status_service.dart';
import '../models/login_model.dart';

enum OrderStatusType {
  pending,
  accepted,
  pickedUp,
  delivered,
  cancelled,
  all,
}

class StatusProvider extends ChangeNotifier {
  final StatusService _statusService = StatusService();

  // Loading states
  bool _isLoading = false;
  bool _isUpdatingStatus = false;

  // Data
  List<OrderModel> _orders = [];
  OrderResponse? _orderResponse;
  String? _errorMessage;
  RiderModel? _currentRider;

  // Current filter
  OrderStatusType _currentFilter = OrderStatusType.all;

  // Getters
  bool get isLoading => _isLoading;
  bool get isUpdatingStatus => _isUpdatingStatus;
  List<OrderModel> get orders => _orders;
  OrderResponse? get orderResponse => _orderResponse;
  String? get errorMessage => _errorMessage;
  RiderModel? get currentRider => _currentRider;
  OrderStatusType get currentFilter => _currentFilter;

  // Initialize - load current rider data
  Future<void> initialize() async {
    _currentRider = await SharedPreferenceService.getRiderData();
    if (_currentRider != null) {
      await fetchAllOrders();
    } else {
      _errorMessage = 'Rider data not found. Please login again.';
      notifyListeners();
    }
  }

  // Fetch orders by status
  Future<void> fetchOrdersByStatus(OrderStatusType statusType) async {
    if (_currentRider?.id == null) {
      _errorMessage = 'Rider ID not found';
      notifyListeners();
      return;
    }

    _setLoading(true);
    _currentFilter = statusType;
    _clearError();

    try {
      OrderResponse? response;
      
      switch (statusType) {
        case OrderStatusType.pending:
          response = await _statusService.getPendingOrders(_currentRider!.id);
          break;
        case OrderStatusType.accepted:
          response = await _statusService.getAcceptedOrders(_currentRider!.id);
          break;
        case OrderStatusType.pickedUp:
          response = await _statusService.getPickedUpOrders(_currentRider!.id);
          break;
        case OrderStatusType.delivered:
          response = await _statusService.getDeliveredOrders(_currentRider!.id);
          break;
        case OrderStatusType.cancelled:
          response = await _statusService.getCancelledOrders(_currentRider!.id);
          break;
        case OrderStatusType.all:
          response = await _statusService.getAllOrders(_currentRider!.id);
          break;
      }

      if (response != null) {
        _orderResponse = response;
        _orders = response.orders;
        _clearError();
      } else {
        _setError('Failed to fetch orders');
        _orders = [];
      }
    } catch (e) {
      _setError('Error fetching orders: $e');
      _orders = [];
    } finally {
      _setLoading(false);
    }
  }

  // Convenience methods for specific statuses
  Future<void> fetchPendingOrders() async {
    await fetchOrdersByStatus(OrderStatusType.pending);
  }

  Future<void> fetchAcceptedOrders() async {
    await fetchOrdersByStatus(OrderStatusType.accepted);
  }

  Future<void> fetchPickedUpOrders() async {
    await fetchOrdersByStatus(OrderStatusType.pickedUp);
  }

  Future<void> fetchDeliveredOrders() async {
    await fetchOrdersByStatus(OrderStatusType.delivered);
  }

  Future<void> fetchCancelledOrders() async {
    await fetchOrdersByStatus(OrderStatusType.cancelled);
  }

  Future<void> fetchAllOrders() async {
    await fetchOrdersByStatus(OrderStatusType.all);
  }

  // Update order status
  Future<bool> updateOrderStatus(String orderId, String newStatus) async {
    if (_currentRider?.id == null) {
      _setError('Rider ID not found');
      return false;
    }

    _isUpdatingStatus = true;
    _clearError();
    notifyListeners();

    try {
      final success = await _statusService.updateOrderStatus(
        riderId: _currentRider!.id,
        orderId: orderId,
        newStatus: newStatus,
      );

      if (success) {
        // Refresh the current list after successful update
        await _refreshCurrentFilter();
        return true;
      } else {
        _setError('Failed to update order status');
        return false;
      }
    } catch (e) {
      _setError('Error updating order status: $e');
      return false;
    } finally {
      _isUpdatingStatus = false;
      notifyListeners();
    }
  }

  // Refresh current filter
  Future<void> refreshCurrentFilter() async {
    await _refreshCurrentFilter();
  }

  Future<void> _refreshCurrentFilter() async {
    await fetchOrdersByStatus(_currentFilter);
  }

  // Get orders count by status
  int getOrdersCountByStatus(String status) {
    return _orders.where((order) => order.status.toLowerCase() == status.toLowerCase()).length;
  }

  // Filter orders locally by status
  List<OrderModel> getOrdersByStatusLocal(String status) {
    return _orders.where((order) => order.status.toLowerCase() == status.toLowerCase()).toList();
  }

  // Get order by ID
  OrderModel? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  // Utility methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  // Clear all data
  void clearData() {
    _orders = [];
    _orderResponse = null;
    _errorMessage = null;
    _currentRider = null;
    _currentFilter = OrderStatusType.all;
    _isLoading = false;
    _isUpdatingStatus = false;
    notifyListeners();
  }

  // Get status display name
  String getStatusDisplayName(OrderStatusType statusType) {
    switch (statusType) {
      case OrderStatusType.pending:
        return 'Pending';
      case OrderStatusType.accepted:
        return 'Accepted';
      case OrderStatusType.pickedUp:
        return 'Picked Up';
      case OrderStatusType.delivered:
        return 'Delivered';
      case OrderStatusType.cancelled:
        return 'Cancelled';
      case OrderStatusType.all:
        return 'All Orders';
    }
  }

  // Get status color
  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'accepted':
      case 'rider assigned':
        return Colors.blue;
      case 'picked up':
        return Colors.purple;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}