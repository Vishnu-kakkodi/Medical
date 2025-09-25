// // models/new_order_model.dart
// class NewOrderResponse {
//   final List<Order> newOrders;

//   NewOrderResponse({required this.newOrders});

//   factory NewOrderResponse.fromJson(Map<String, dynamic> json) {
//     return NewOrderResponse(
//       newOrders: (json['newOrders'] as List)
//           .map((order) => Order.fromJson(order))
//           .toList(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'newOrders': newOrders.map((order) => order.toJson()).toList(),
//     };
//   }
// }



// class NewOrderItem {
//   final Order order;
//   final String pickupDistance;
//   final String dropDistance;
//   final String pickupTime;
//   final String dropTime;
//   final String estimatedEarning;
//   final BillingDetails billingDetails;

//   NewOrderItem({
//     required this.order,
//     required this.pickupDistance,
//     required this.dropDistance,
//     required this.pickupTime,
//     required this.dropTime,
//     required this.estimatedEarning,
//     required this.billingDetails,
//   });

//   factory NewOrderItem.fromJson(Map<String, dynamic> json) {
//     return NewOrderItem(
//       order: Order.fromJson(json['order'] ?? {}),
//       pickupDistance: json['pickupDistance'] ?? '',
//       dropDistance: json['dropDistance'] ?? '',
//       pickupTime: json['pickupTime'] ?? '',
//       dropTime: json['dropTime'] ?? '',
//       estimatedEarning: json['estimatedEarning'] ?? '',
//       billingDetails: BillingDetails.fromJson(json['billingDetails'] ?? {}),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'order': order.toJson(),
//       'pickupDistance': pickupDistance,
//       'dropDistance': dropDistance,
//       'pickupTime': pickupTime,
//       'dropTime': dropTime,
//       'estimatedEarning': estimatedEarning,
//       'billingDetails': billingDetails.toJson(),
//     };
//   }
// }




// class Order {
//   final String id;
//   final String userId;
//   final DeliveryAddress deliveryAddress;
//   final List<OrderItem> orderItems;
//   final List<StatusTimeline> statusTimeline;
//   final double totalAmount;
//   final String notes;
//   final String voiceNoteUrl;
//   final String paymentMethod;
//   final String status;
//   final String assignedRider;
//   final String assignedRiderStatus;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//   final String formattedPickupDistance;
//   final String formattedDropDistance;
//   final String pickupTime;
//   final String dropTime;

//   Order({
//     required this.id,
//     required this.userId,
//     required this.deliveryAddress,
//     required this.orderItems,
//     required this.statusTimeline,
//     required this.totalAmount,
//     required this.notes,
//     required this.voiceNoteUrl,
//     required this.paymentMethod,
//     required this.status,
//     required this.assignedRider,
//     required this.assignedRiderStatus,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.formattedPickupDistance,
//     required this.formattedDropDistance,
//     required this.pickupTime,
//     required this.dropTime,
//   });

//   factory Order.fromJson(Map<String, dynamic> json) {
//     return Order(
//       id: json['_id'] ?? '',
//       userId: json['userId'] ?? '',
//       deliveryAddress: DeliveryAddress.fromJson(json['deliveryAddress'] ?? {}),
//       orderItems: (json['orderItems'] as List? ?? [])
//           .map((item) => OrderItem.fromJson(item))
//           .toList(),
//       statusTimeline: (json['statusTimeline'] as List? ?? [])
//           .map((status) => StatusTimeline.fromJson(status))
//           .toList(),
//       totalAmount: (json['totalAmount'] ?? 0).toDouble(),
//       notes: json['notes'] ?? '',
//       voiceNoteUrl: json['voiceNoteUrl'] ?? '',
//       paymentMethod: json['paymentMethod'] ?? '',
//       status: json['status'] ?? '',
//       assignedRider: json['assignedRider'] ?? '',
//       assignedRiderStatus: json['assignedRiderStatus'] ?? '',
//       createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
//       updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
//       formattedPickupDistance: json['formattedPickupDistance'] ?? '0',
//       formattedDropDistance: json['formattedDropDistance'] ?? '0',
//       pickupTime: json['pickupTime'] ?? '',
//       dropTime: json['dropTime'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'userId': userId,
//       'deliveryAddress': deliveryAddress.toJson(),
//       'orderItems': orderItems.map((item) => item.toJson()).toList(),
//       'statusTimeline': statusTimeline.map((status) => status.toJson()).toList(),
//       'totalAmount': totalAmount,
//       'notes': notes,
//       'voiceNoteUrl': voiceNoteUrl,
//       'paymentMethod': paymentMethod,
//       'status': status,
//       'assignedRider': assignedRider,
//       'assignedRiderStatus': assignedRiderStatus,
//       'createdAt': createdAt.toIso8601String(),
//       'updatedAt': updatedAt.toIso8601String(),
//       'formattedPickupDistance': formattedPickupDistance,
//       'formattedDropDistance': formattedDropDistance,
//       'pickupTime': pickupTime,
//       'dropTime': dropTime,
//     };
//   }
// }


// class BillingDetails {
//   final int totalItems;
//   final String subTotal;
//   final String platformFee;
//   final String deliveryCharge;
//   final String totalPaid;

//   BillingDetails({
//     required this.totalItems,
//     required this.subTotal,
//     required this.platformFee,
//     required this.deliveryCharge,
//     required this.totalPaid,
//   });

//   factory BillingDetails.fromJson(Map<String, dynamic> json) {
//     return BillingDetails(
//       totalItems: json['totalItems'] ?? 0,
//       subTotal: json['subTotal'] ?? '',
//       platformFee: json['platformFee'] ?? '',
//       deliveryCharge: json['deliveryCharge'] ?? '',
//       totalPaid: json['totalPaid'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'totalItems': totalItems,
//       'subTotal': subTotal,
//       'platformFee': platformFee,
//       'deliveryCharge': deliveryCharge,
//       'totalPaid': totalPaid,
//     };
//   }
// }

// class DeliveryAddress {
//   final String house;
//   final String street;
//   final String city;
//   final String state;
//   final String pincode;
//   final String country;

//   DeliveryAddress({
//     required this.house,
//     required this.street,
//     required this.city,
//     required this.state,
//     required this.pincode,
//     required this.country,
//   });

//   factory DeliveryAddress.fromJson(Map<String, dynamic> json) {
//     return DeliveryAddress(
//       house: json['house'] ?? '',
//       street: json['street'] ?? '',
//       city: json['city'] ?? '',
//       state: json['state'] ?? '',
//       pincode: json['pincode'] ?? '',
//       country: json['country'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'house': house,
//       'street': street,
//       'city': city,
//       'state': state,
//       'pincode': pincode,
//       'country': country,
//     };
//   }

//   String get fullAddress => '$house, $street, $city, $state - $pincode, $country';
// }

// class OrderItem {
//   final MedicineDetails medicineId;
//   final String name;
//   final int quantity;
//   final String id;

//   OrderItem({
//     required this.medicineId,
//     required this.name,
//     required this.quantity,
//     required this.id,
//   });

//   factory OrderItem.fromJson(Map<String, dynamic> json) {
//     return OrderItem(
//       medicineId: MedicineDetails.fromJson(json['medicineId'] ?? {}),
//       name: json['name'] ?? '',
//       quantity: json['quantity'] ?? 0,
//       id: json['_id'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'medicineId': medicineId.toJson(),
//       'name': name,
//       'quantity': quantity,
//       '_id': id,
//     };
//   }
// }

// // class MedicineDetails {
// //   final String id;
// //   final PharmacyDetails pharmacyId;
// //   final String name;
// //   final double mrp;

// //   MedicineDetails({
// //     required this.id,
// //     required this.pharmacyId,
// //     required this.name,
// //     required this.mrp,
// //   });

// //   factory MedicineDetails.fromJson(Map<String, dynamic> json) {
// //     return MedicineDetails(
// //       id: json['_id'] ?? '',
// //       pharmacyId: PharmacyDetails.fromJson(json['pharmacyId'] ?? {}),
// //       name: json['name'] ?? '',
// //       mrp: (json['mrp'] ?? 0).toDouble(),
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       '_id': id,
// //       'pharmacyId': pharmacyId.toJson(),
// //       'name': name,
// //       'mrp': mrp,
// //     };
// //   }
// // }


// class MedicineDetails {
//   final String id;
//   final PharmacyDetails pharmacyId;
//   final String name;
//   final List<String> images;
//   final double mrp;
//   final String description;

//   MedicineDetails({
//     required this.id,
//     required this.pharmacyId,
//     required this.name,
//     required this.images,
//     required this.mrp,
//     required this.description,
//   });

//   factory MedicineDetails.fromJson(Map<String, dynamic> json) {
//     return MedicineDetails(
//       id: json['_id'] ?? '',
//       pharmacyId: PharmacyDetails.fromJson(json['pharmacyId'] ?? {}),
//       name: json['name'] ?? '',
//       images: (json['images'] as List<dynamic>? ?? [])
//           .map((image) => image.toString())
//           .toList(),
//       mrp: (json['mrp'] ?? 0).toDouble(),
//       description: json['description'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'pharmacyId': pharmacyId.toJson(),
//       'name': name,
//       'images': images,
//       'mrp': mrp,
//       'description': description,
//     };
//   }
// }
// class PharmacyDetails {
//   final String id;
//   final String name;
//   final double latitude;
//   final double longitude;

//   PharmacyDetails({
//     required this.id,
//     required this.name,
//     required this.latitude,
//     required this.longitude,
//   });

//   factory PharmacyDetails.fromJson(Map<String, dynamic> json) {
//     return PharmacyDetails(
//       id: json['_id'] ?? '',
//       name: json['name'] ?? '',
//       latitude: (json['latitude'] ?? 0.0).toDouble(),
//       longitude: (json['longitude'] ?? 0.0).toDouble(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'name': name,
//       'latitude': latitude,
//       'longitude': longitude,
//     };
//   }
// }

// class StatusTimeline {
//   final String status;
//   final String message;
//   final DateTime timestamp;
//   final String id;

//   StatusTimeline({
//     required this.status,
//     required this.message,
//     required this.timestamp,
//     required this.id,
//   });

//   factory StatusTimeline.fromJson(Map<String, dynamic> json) {
//     return StatusTimeline(
//       status: json['status'] ?? '',
//       message: json['message'] ?? '',
//       timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
//       id: json['_id'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'status': status,
//       'message': message,
//       'timestamp': timestamp.toIso8601String(),
//       '_id': id,
//     };
//   }
// }

// // models/update_order_model.dart
// class UpdateOrderRequest {
//   final String orderId;
//   final String newStatus;

//   UpdateOrderRequest({
//     required this.orderId,
//     required this.newStatus,
//   });

//   Map<String, dynamic> toJson() {
//     return {
//       'orderId': orderId,
//       'newStatus': newStatus,
//     };
//   }
// }

// class UpdateOrderResponse {
//   final String message;

//   UpdateOrderResponse({required this.message});

//   factory UpdateOrderResponse.fromJson(Map<String, dynamic> json) {
//     return UpdateOrderResponse(
//       message: json['message'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'message': message,
//     };
//   }
// }














// models/new_order_model.dart
class NewOrderResponse {
  final List<NewOrderItem> newOrders;

  NewOrderResponse({required this.newOrders});

  // factory NewOrderResponse.fromJson(Map<String, dynamic> json) {
  //   return NewOrderResponse(
  //     newOrders: (json['newOrders'] as List)
  //         .map((order) => NewOrderItem.fromJson(order))
  //         .toList(),
  //   );
  // }


  factory NewOrderResponse.fromJson(Map<String, dynamic> json) {
  return NewOrderResponse(
    newOrders: (json['newOrders'] as List<dynamic>? ?? [])
        .map((order) => NewOrderItem.fromJson(order))
        .toList(),
  );
}


  Map<String, dynamic> toJson() {
    return {
      'newOrders': newOrders.map((order) => order.toJson()).toList(),
    };
  }
}

class NewOrderItem {
  final Order order;
  final String pickupDistance;
  final String dropDistance;
  final String pickupTime;
  final String dropTime;
  final String estimatedEarning;
  final BillingDetails billingDetails;

  NewOrderItem({
    required this.order,
    required this.pickupDistance,
    required this.dropDistance,
    required this.pickupTime,
    required this.dropTime,
    required this.estimatedEarning,
    required this.billingDetails,
  });

  factory NewOrderItem.fromJson(Map<String, dynamic> json) {
    return NewOrderItem(
      order: Order.fromJson(json['order'] ?? {}),
      pickupDistance: json['pickupDistance'] ?? '',
      dropDistance: json['dropDistance'] ?? '',
      pickupTime: json['pickupTime'] ?? '',
      dropTime: json['dropTime'] ?? '',
      estimatedEarning: json['estimatedEarning'] ?? '',
      billingDetails: BillingDetails.fromJson(json['billingDetails'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order': order.toJson(),
      'pickupDistance': pickupDistance,
      'dropDistance': dropDistance,
      'pickupTime': pickupTime,
      'dropTime': dropTime,
      'estimatedEarning': estimatedEarning,
      'billingDetails': billingDetails.toJson(),
    };
  }
}

class Order {
  final String id;
  final User userId;
  final DeliveryAddress deliveryAddress;
  final List<OrderItem> orderItems;
  final List<StatusTimeline> statusTimeline;
  final double totalAmount;
  final String notes;
  final String voiceNoteUrl;
  final String paymentMethod;
  final String status;
  final String assignedRider;
  final String assignedRiderStatus;
  final DateTime createdAt;
  final DateTime updatedAt;

  Order({
    required this.id,
    required this.userId,
    required this.deliveryAddress,
    required this.orderItems,
    required this.statusTimeline,
    required this.totalAmount,
    required this.notes,
    required this.voiceNoteUrl,
    required this.paymentMethod,
    required this.status,
    required this.assignedRider,
    required this.assignedRiderStatus,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['_id'] ?? '',
      userId: User.fromJson(json['userId'] ?? {}),
      deliveryAddress: DeliveryAddress.fromJson(json['deliveryAddress'] ?? {}),
      orderItems: (json['orderItems'] as List? ?? [])
          .map((item) => OrderItem.fromJson(item))
          .toList(),
      statusTimeline: (json['statusTimeline'] as List? ?? [])
          .map((status) => StatusTimeline.fromJson(status))
          .toList(),
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      notes: json['notes'] ?? '',
      voiceNoteUrl: json['voiceNoteUrl'] ?? '',
      paymentMethod: json['paymentMethod'] ?? '',
      status: json['status'] ?? '',
      assignedRider: json['assignedRider'] ?? '',
      assignedRiderStatus: json['assignedRiderStatus'] ?? '',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId.toJson(),
      'deliveryAddress': deliveryAddress.toJson(),
      'orderItems': orderItems.map((item) => item.toJson()).toList(),
      'statusTimeline': statusTimeline.map((status) => status.toJson()).toList(),
      'totalAmount': totalAmount,
      'notes': notes,
      'voiceNoteUrl': voiceNoteUrl,
      'paymentMethod': paymentMethod,
      'status': status,
      'assignedRider': assignedRider,
      'assignedRiderStatus': assignedRiderStatus,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

class User {
  final String id;
  final String name;
  final String mobile;
  final Location location;

  User({
    required this.id,
    required this.name,
    required this.mobile,
    required this.location,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      mobile: json['mobile'] ?? '',
      location: Location.fromJson(json['location'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'mobile': mobile,
      'location': location.toJson(),
    };
  }
}

class Location {
  final String type;
  final List<double> coordinates;

  Location({
    required this.type,
    required this.coordinates,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      type: json['type'] ?? '',
      coordinates: (json['coordinates'] as List<dynamic>? ?? [])
          .map((coord) => (coord as num).toDouble())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'coordinates': coordinates,
    };
  }
}

class BillingDetails {
  final int totalItems;
  final String subTotal;
  final String platformFee;
  final String deliveryCharge;
  final String totalPaid;

  BillingDetails({
    required this.totalItems,
    required this.subTotal,
    required this.platformFee,
    required this.deliveryCharge,
    required this.totalPaid,
  });

  factory BillingDetails.fromJson(Map<String, dynamic> json) {
    return BillingDetails(
      totalItems: json['totalItems'] ?? 0,
      subTotal: json['subTotal'] ?? '',
      platformFee: json['platformFee'] ?? '',
      deliveryCharge: json['deliveryCharge'] ?? '',
      totalPaid: json['totalPaid'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalItems': totalItems,
      'subTotal': subTotal,
      'platformFee': platformFee,
      'deliveryCharge': deliveryCharge,
      'totalPaid': totalPaid,
    };
  }
}

class DeliveryAddress {
  final String house;
  final String street;
  final String city;
  final String state;
  final String pincode;
  final String country;

  DeliveryAddress({
    required this.house,
    required this.street,
    required this.city,
    required this.state,
    required this.pincode,
    required this.country,
  });

  factory DeliveryAddress.fromJson(Map<String, dynamic> json) {
    return DeliveryAddress(
      house: json['house'] ?? '',
      street: json['street'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      pincode: json['pincode'] ?? '',
      country: json['country'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'house': house,
      'street': street,
      'city': city,
      'state': state,
      'pincode': pincode,
      'country': country,
    };
  }

  String get fullAddress => '$house, $street, $city, $state - $pincode, $country';
}

class OrderItem {
  final MedicineDetails medicineId;
  final String name;
  final int quantity;
  final String id;

  OrderItem({
    required this.medicineId,
    required this.name,
    required this.quantity,
    required this.id,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      medicineId: MedicineDetails.fromJson(json['medicineId'] ?? {}),
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? 0,
      id: json['_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'medicineId': medicineId.toJson(),
      'name': name,
      'quantity': quantity,
      '_id': id,
    };
  }
}

class MedicineDetails {
  final String id;
  final PharmacyDetails pharmacyId;
  final String name;
  final List<String> images;
  final double mrp;
  final String description;

  MedicineDetails({
    required this.id,
    required this.pharmacyId,
    required this.name,
    required this.images,
    required this.mrp,
    required this.description,
  });

  factory MedicineDetails.fromJson(Map<String, dynamic> json) {
    return MedicineDetails(
      id: json['_id'] ?? '',
      pharmacyId: PharmacyDetails.fromJson(json['pharmacyId'] ?? {}),
      name: json['name'] ?? '',
      images: (json['images'] as List<dynamic>? ?? [])
          .map((image) => image.toString())
          .toList(),
      mrp: (json['mrp'] ?? 0).toDouble(),
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'pharmacyId': pharmacyId.toJson(),
      'name': name,
      'images': images,
      'mrp': mrp,
      'description': description,
    };
  }
}

class PharmacyDetails {
  final String id;
  final String name;
  final double latitude;
  final double longitude;

  PharmacyDetails({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  factory PharmacyDetails.fromJson(Map<String, dynamic> json) {
    return PharmacyDetails(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}

class StatusTimeline {
  final String status;
  final String message;
  final DateTime timestamp;
  final String id;

  StatusTimeline({
    required this.status,
    required this.message,
    required this.timestamp,
    required this.id,
  });

  factory StatusTimeline.fromJson(Map<String, dynamic> json) {
    return StatusTimeline(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      id: json['_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'timestamp': timestamp.toIso8601String(),
      '_id': id,
    };
  }
}

// models/update_order_model.dart
class UpdateOrderRequest {
  final String orderId;
  final String newStatus;

  UpdateOrderRequest({
    required this.orderId,
    required this.newStatus,
  });

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'newStatus': newStatus,
    };
  }
}

class UpdateOrderResponse {
  final String message;

  UpdateOrderResponse({required this.message});

  factory UpdateOrderResponse.fromJson(Map<String, dynamic> json) {
    return UpdateOrderResponse(
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
    };
  }
}