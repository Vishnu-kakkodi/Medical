// // providers/new_order_provider.dart
// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/models/order_model.dart';
// import 'package:medical_delivery_app/services/new_order_service.dart';
// import 'package:medical_delivery_app/utils/helper_function.dart';

// enum NewOrderState {
//   initial,
//   loading,
//   loaded,
//   error,
//   empty,
// }

// enum UpdateOrderState {
//   initial,
//   loading,
//   success,
//   error,
// }

// class NewOrderProvider extends ChangeNotifier {
//   // State management
//   NewOrderState _newOrderState = NewOrderState.initial;
//   UpdateOrderState _updateOrderState = UpdateOrderState.initial;

//   // Data
//   List<Order> _newOrders = [];
//   String _errorMessage = '';
//   String _updateMessage = '';

//   // Getters
//   NewOrderState get newOrderState => _newOrderState;
//   UpdateOrderState get updateOrderState => _updateOrderState;
//   List<Order> get newOrders => _newOrders;
//   String get errorMessage => _errorMessage;
//   String get updateMessage => _updateMessage;
//   bool get hasOrders => _newOrders.isNotEmpty;
//   int get orderCount => _newOrders.length;

//   // Get orders by status
//   List<Order> getOrdersByStatus(String status) {
//     return _newOrders.where((order) => order.status == status).toList();
//   }

//   // Get pending orders
//   // List<Order> get pendingOrders => getOrdersByStatus('Pending');
// // Get pending orders with multiple possible status values
// List<Order> get pendingOrders {
//   const pendingStatuses = ['Pending', 'pending', 'PENDING', 'Assigned', 'New'];
//   return _newOrders.where((order) =>
//     pendingStatuses.contains(order.status)
//   ).toList();
// }
//   // Get picked up orders
//   List<Order> get pickedUpOrders => getOrdersByStatus('PickedUp');

//   // Set states
//   void _setNewOrderState(NewOrderState state) {
//     _newOrderState = state;
//     notifyListeners();
//   }

//   void _setUpdateOrderState(UpdateOrderState state) {
//     _updateOrderState = state;
//     notifyListeners();
//   }

//   // Fetch new orders
//   Future<void> fetchNewOrders() async {
//     try {
//       _setNewOrderState(NewOrderState.loading);
//       _errorMessage = '';

//       // Get rider data from shared preferences
//       final rider = await SharedPreferenceService.getRiderData();
//       if (rider == null) {
//         _errorMessage = 'Rider data not found. Please login again.';
//         _setNewOrderState(NewOrderState.error);
//         return;
//       }

//       // Fetch new orders
//       final response = await NewOrderService.getNewOrders(rider.id);

//       if (response != null) {
//         _newOrders = response.newOrders;

//         if (_newOrders.isEmpty) {
//           _setNewOrderState(NewOrderState.empty);
//         } else {
//           // Sort orders by creation date (newest first)
//           _newOrders = NewOrderService.sortOrdersByDate(_newOrders);
//           _setNewOrderState(NewOrderState.loaded);
//         }
//       } else {
//         _errorMessage = 'Failed to fetch new orders. Please try again.';
//         _setNewOrderState(NewOrderState.error);
//       }
//     } catch (e) {
//       _errorMessage = 'An unexpected error occurred: $e';
//       _setNewOrderState(NewOrderState.error);
//     }
//   }

//   // Update order status
//   Future<bool> updateOrderStatus(String orderId, String newStatus) async {
//     try {
//       _setUpdateOrderState(UpdateOrderState.loading);
//       _updateMessage = '';

//       // Get rider data from shared preferences
//       final rider = await SharedPreferenceService.getRiderData();
//       if (rider == null) {
//         _updateMessage = 'Rider data not found. Please login again.';
//         _setUpdateOrderState(UpdateOrderState.error);
//         return false;
//       }

//       // Update order status
//       final response = await NewOrderService.updateOrderStatus(
//         rider.id,
//         orderId,
//         newStatus,
//       );

//       if (response != null) {
//         _updateMessage = response.message;

//         // Update local order status
//         final orderIndex = _newOrders.indexWhere((order) => order.id == orderId);
//         if (orderIndex != -1) {
//           // Create a new order object with updated status
//           final updatedOrder = Order(
//             id: _newOrders[orderIndex].id,
//             userId: _newOrders[orderIndex].userId,
//             deliveryAddress: _newOrders[orderIndex].deliveryAddress,
//             orderItems: _newOrders[orderIndex].orderItems,
//             statusTimeline: _newOrders[orderIndex].statusTimeline,
//             totalAmount: _newOrders[orderIndex].totalAmount,
//             notes: _newOrders[orderIndex].notes,
//             voiceNoteUrl: _newOrders[orderIndex].voiceNoteUrl,
//             paymentMethod: _newOrders[orderIndex].paymentMethod,
//             status: newStatus, // Updated status
//             assignedRider: _newOrders[orderIndex].assignedRider,
//             assignedRiderStatus: _newOrders[orderIndex].assignedRiderStatus,
//             createdAt: _newOrders[orderIndex].createdAt,
//             updatedAt: DateTime.now(), // Updated timestamp
//             formattedPickupDistance: _newOrders[orderIndex].formattedPickupDistance,
//             formattedDropDistance: _newOrders[orderIndex].formattedDropDistance,
//             pickupTime: _newOrders[orderIndex].pickupTime,
//             dropTime: _newOrders[orderIndex].dropTime,
//           );

//           _newOrders[orderIndex] = updatedOrder;
//         }

//         _setUpdateOrderState(UpdateOrderState.success);
//         notifyListeners(); // Notify to update UI
//         return true;
//       } else {
//         _updateMessage = 'Failed to update order status. Please try again.';
//         _setUpdateOrderState(UpdateOrderState.error);
//         return false;
//       }
//     } catch (e) {
//       _updateMessage = 'An unexpected error occurred: $e';
//       _setUpdateOrderState(UpdateOrderState.error);
//       return false;
//     }
//   }

//   // Refresh orders
//   Future<void> refreshOrders() async {
//     await fetchNewOrders();
//   }

//   // Clear error messages
//   void clearErrorMessage() {
//     _errorMessage = '';
//     notifyListeners();
//   }

//   void clearUpdateMessage() {
//     _updateMessage = '';
//     notifyListeners();
//   }

//   Order? getOrderById(String orderId) {
//     try {
//       return _newOrders.firstWhere((order) => order.id == orderId);
//     } catch (e) {
//       return null;
//     }
//   }

//   // Remove order from list (useful when order is completed)
//   // void removeOrder(String orderId) {
//   //   _newOrders.removeWhere((order) => order.id == orderId);

//   //   if (_newOrders.isEmpty) {
//   //     _setNewOrderState(NewOrderState.empty);
//   //   } else {
//   //     notifyListeners();
//   //   }
//   // }

//   // Reset provider state
//   void reset() {
//     _newOrderState = NewOrderState.initial;
//     _updateOrderState = UpdateOrderState.initial;
//     _newOrders.clear();
//     _errorMessage = '';
//     _updateMessage = '';
//     notifyListeners();
//   }

//   // Check for new orders periodically
//   Future<void> checkForNewOrders() async {
//     try {
//       final rider = await SharedPreferenceService.getRiderData();
//       if (rider == null) return;

//       final response = await NewOrderService.getNewOrders(rider.id);
//       if (response != null && response.newOrders.length != _newOrders.length) {
//         // New orders available, refresh the list
//         await fetchNewOrders();
//       }
//     } catch (e) {
//       // Silently handle errors in background check
//       print('Error checking for new orders: $e');
//     }
//   }

//   // Get orders summary
//   Map<String, int> getOrdersSummary() {
//     Map<String, int> summary = {};
//     for (final order in _newOrders) {
//       summary[order.status] = (summary[order.status] ?? 0) + 1;
//     }
//     return summary;
//   }
// }

// providers/new_order_provider.dart
import 'package:flutter/material.dart';
import 'package:medical_delivery_app/models/order_model.dart';
import 'package:medical_delivery_app/services/new_order_service.dart';
import 'package:medical_delivery_app/utils/helper_function.dart';

enum NewOrderState { initial, loading, loaded, error, empty }

enum UpdateOrderState { initial, loading, success, error }

class NewOrderProvider extends ChangeNotifier {
  // State management
  NewOrderState _newOrderState = NewOrderState.initial;
  UpdateOrderState _updateOrderState = UpdateOrderState.initial;

  // Data
  List<NewOrderItem> _newOrders = [];
  String _errorMessage = '';
  String _updateMessage = '';

  // Getters
  NewOrderState get newOrderState => _newOrderState;
  UpdateOrderState get updateOrderState => _updateOrderState;
  List<NewOrderItem> get newOrders => _newOrders;
  String get errorMessage => _errorMessage;
  String get updateMessage => _updateMessage;
  bool get hasOrders => _newOrders.isNotEmpty;
  int get orderCount => _newOrders.length;

  // Get orders by status
  List<NewOrderItem> getOrdersByStatus(String status) {
    return _newOrders
        .where((orderItem) => orderItem.order.status == status)
        .toList();
  }

  // Get pending orders with multiple possible status values
  List<NewOrderItem> get pendingOrders {
    const pendingStatuses = [
      'Pending',
      'pending',
      'PENDING',
      'Assigned',
      'New',
      'Accepted',
    ];
    return _newOrders
        .where((orderItem) => pendingStatuses.contains(orderItem.order.status))
        .toList();
  }

  // Get picked up orders
  List<NewOrderItem> get pickedUpOrders => getOrdersByStatus('Accepted');

  // Set states
  void _setNewOrderState(NewOrderState state) {
    _newOrderState = state;
    notifyListeners();
  }

  void _setUpdateOrderState(UpdateOrderState state) {
    _updateOrderState = state;
    notifyListeners();
  }

  // Fetch new orders
  Future<void> fetchNewOrders() async {
    try {
      _setNewOrderState(NewOrderState.loading);
      _errorMessage = '';

      // Get rider data from shared preferences
      final rider = await SharedPreferenceService.getRiderData();
      if (rider == null) {
        _errorMessage = 'Rider data not found. Please login again.';
        _setNewOrderState(NewOrderState.error);
        return;
      }

      // Fetch new orders
      final response = await NewOrderService.getNewOrders(rider.id);

      if (response != null) {
        _newOrders = response.newOrders;

        if (_newOrders.isEmpty) {
          _setNewOrderState(NewOrderState.empty);
        } else {
          // Sort orders by creation date (newest first)
          _newOrders = NewOrderService.sortOrdersByDate(_newOrders);
          _setNewOrderState(NewOrderState.loaded);
        }
      } else {
        _errorMessage = 'Failed to fetch new orders. Please try again.';
        _setNewOrderState(NewOrderState.error);
      }
    } catch (e) {
      _errorMessage = 'An unexpected error occurred: $e';
      _setNewOrderState(NewOrderState.error);
    }
  }

  // Update order status
  Future<bool> updateOrderStatus(
    String orderId,
    String newStatus,
    String pharmacyId,
  ) async {
    try {
      _setUpdateOrderState(UpdateOrderState.loading);
      _updateMessage = '';

      // Get rider data from shared preferences
      final rider = await SharedPreferenceService.getRiderData();
      if (rider == null) {
        _updateMessage = 'Rider data not found. Please login again.';
        _setUpdateOrderState(UpdateOrderState.error);
        return false;
      }

      // Update order status
      final response = await NewOrderService.updateOrderStatus(
        rider.id,
        orderId,
        newStatus,
        pharmacyId,
      );
      print("444444444444444444444444444444444");

      if (response != null) {
        print("333333333333333333333333333");

        _updateMessage = response.message;

        // Update local order status
        final orderIndex = _newOrders.indexWhere(
          (orderItem) => orderItem.order.id == orderId,
        );
        if (orderIndex != -1) {
          // Create a new order object with updated status
          final currentOrderItem = _newOrders[orderIndex];
          final updatedOrder = Order(
            id: currentOrderItem.order.id,
            userId: currentOrderItem.order.userId,
            deliveryAddress: currentOrderItem.order.deliveryAddress,
            orderItems: currentOrderItem.order.orderItems,
            statusTimeline: currentOrderItem.order.statusTimeline,
            totalAmount: currentOrderItem.order.totalAmount,
            notes: currentOrderItem.order.notes,
            voiceNoteUrl: currentOrderItem.order.voiceNoteUrl,
            paymentMethod: currentOrderItem.order.paymentMethod,
            status: newStatus, // Updated status
            assignedRider: currentOrderItem.order.assignedRider,
            assignedRiderStatus: currentOrderItem.order.assignedRiderStatus,
            createdAt: currentOrderItem.order.createdAt,
            updatedAt: DateTime.now(),
            orderId: currentOrderItem.order.orderId,
            pharmacyResponses: [], // Updated timestamp
          );

          // Create updated NewOrderItem
          final updatedOrderItem = NewOrderItem(
            order: updatedOrder,
            pickupDistance: currentOrderItem.pickupDistance,
            dropDistance: currentOrderItem.dropDistance,
            pickupTime: currentOrderItem.pickupTime,
            dropTime: currentOrderItem.dropTime,
            estimatedEarning: currentOrderItem.estimatedEarning,
            billingDetails: currentOrderItem.billingDetails,
          );

          _newOrders[orderIndex] = updatedOrderItem;
        }

        _setUpdateOrderState(UpdateOrderState.success);
        print("222222222222222222222222222222222222");

        notifyListeners(); // Notify to update UI
        print("1111111111111111111111111");

        return true;
      } else {
        _updateMessage = 'Failed to update order status. Please try again.';
        _setUpdateOrderState(UpdateOrderState.error);
        return false;
      }
    } catch (e) {
      _updateMessage = 'An unexpected error occurred: $e';
      _setUpdateOrderState(UpdateOrderState.error);
      return false;
    }
  }

  // Refresh orders
  Future<void> refreshOrders() async {
    await fetchNewOrders();
  }

  // Clear error messages
  void clearErrorMessage() {
    _errorMessage = '';
    notifyListeners();
  }

  void clearUpdateMessage() {
    _updateMessage = '';
    notifyListeners();
  }

  // Get order by ID - returns the NewOrderItem
  NewOrderItem? getOrderItemById(String orderId) {
    try {
      return _newOrders.firstWhere(
        (orderItem) => orderItem.order.id == orderId,
      );
    } catch (e) {
      return null;
    }
  }

  // Get order by ID - returns just the Order
  Order? getOrderById(String orderId) {
    try {
      final orderItem = _newOrders.firstWhere(
        (orderItem) => orderItem.order.id == orderId,
      );
      return orderItem.order;
    } catch (e) {
      return null;
    }
  }

  // Remove order from list (useful when order is completed)
  // void removeOrder(String orderId) {
  //   _newOrders.removeWhere((orderItem) => orderItem.order.id == orderId);

  //   if (_newOrders.isEmpty) {
  //     _setNewOrderState(NewOrderState.empty);
  //   } else {
  //     notifyListeners();
  //   }
  // }

  // Reset provider state
  void reset() {
    _newOrderState = NewOrderState.initial;
    _updateOrderState = UpdateOrderState.initial;
    _newOrders.clear();
    _errorMessage = '';
    _updateMessage = '';
    notifyListeners();
  }

  // Check for new orders periodically
  Future<void> checkForNewOrders() async {
    try {
      final rider = await SharedPreferenceService.getRiderData();
      if (rider == null) return;

      final response = await NewOrderService.getNewOrders(rider.id);
      if (response != null && response.newOrders.length != _newOrders.length) {
        // New orders available, refresh the list
        await fetchNewOrders();
      }
    } catch (e) {
      // Silently handle errors in background check
      print('Error checking for new orders: $e');
    }
  }

  // Get orders summary
  Map<String, int> getOrdersSummary() {
    Map<String, int> summary = {};
    for (final orderItem in _newOrders) {
      final status = orderItem.order.status;
      summary[status] = (summary[status] ?? 0) + 1;
    }
    return summary;
  }

  // Helper method to get total earnings
  double get totalEstimatedEarnings {
    return _newOrders.fold(0.0, (total, orderItem) {
      // Extract numeric value from earning string (e.g., "₹50.00" -> 50.0)
      final earningStr = orderItem.estimatedEarning.replaceAll(
        RegExp(r'[^\d.]'),
        '',
      );
      final earning = double.tryParse(earningStr) ?? 0.0;
      return total + earning;
    });
  }

  // Helper method to get distance information
  Map<String, String> getOrderDistances(String orderId) {
    final orderItem = getOrderItemById(orderId);
    if (orderItem != null) {
      return {
        'pickup': orderItem.pickupDistance,
        'drop': orderItem.dropDistance,
      };
    }
    return {'pickup': '0 km', 'drop': '0 km'};
  }

  // Helper method to get time information
  Map<String, String> getOrderTimes(String orderId) {
    final orderItem = getOrderItemById(orderId);
    if (orderItem != null) {
      return {'pickup': orderItem.pickupTime, 'drop': orderItem.dropTime};
    }
    return {'pickup': '', 'drop': ''};
  }
}
