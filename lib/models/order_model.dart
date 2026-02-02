// // // // models/new_order_model.dart
// // // class NewOrderResponse {
// // //   final List<Order> newOrders;

// // //   NewOrderResponse({required this.newOrders});

// // //   factory NewOrderResponse.fromJson(Map<String, dynamic> json) {
// // //     return NewOrderResponse(
// // //       newOrders: (json['newOrders'] as List)
// // //           .map((order) => Order.fromJson(order))
// // //           .toList(),
// // //     );
// // //   }

// // //   Map<String, dynamic> toJson() {
// // //     return {
// // //       'newOrders': newOrders.map((order) => order.toJson()).toList(),
// // //     };
// // //   }
// // // }



// // // class NewOrderItem {
// // //   final Order order;
// // //   final String pickupDistance;
// // //   final String dropDistance;
// // //   final String pickupTime;
// // //   final String dropTime;
// // //   final String estimatedEarning;
// // //   final BillingDetails billingDetails;

// // //   NewOrderItem({
// // //     required this.order,
// // //     required this.pickupDistance,
// // //     required this.dropDistance,
// // //     required this.pickupTime,
// // //     required this.dropTime,
// // //     required this.estimatedEarning,
// // //     required this.billingDetails,
// // //   });

// // //   factory NewOrderItem.fromJson(Map<String, dynamic> json) {
// // //     return NewOrderItem(
// // //       order: Order.fromJson(json['order'] ?? {}),
// // //       pickupDistance: json['pickupDistance'] ?? '',
// // //       dropDistance: json['dropDistance'] ?? '',
// // //       pickupTime: json['pickupTime'] ?? '',
// // //       dropTime: json['dropTime'] ?? '',
// // //       estimatedEarning: json['estimatedEarning'] ?? '',
// // //       billingDetails: BillingDetails.fromJson(json['billingDetails'] ?? {}),
// // //     );
// // //   }

// // //   Map<String, dynamic> toJson() {
// // //     return {
// // //       'order': order.toJson(),
// // //       'pickupDistance': pickupDistance,
// // //       'dropDistance': dropDistance,
// // //       'pickupTime': pickupTime,
// // //       'dropTime': dropTime,
// // //       'estimatedEarning': estimatedEarning,
// // //       'billingDetails': billingDetails.toJson(),
// // //     };
// // //   }
// // // }




// // // class Order {
// // //   final String id;
// // //   final String userId;
// // //   final DeliveryAddress deliveryAddress;
// // //   final List<OrderItem> orderItems;
// // //   final List<StatusTimeline> statusTimeline;
// // //   final double totalAmount;
// // //   final String notes;
// // //   final String voiceNoteUrl;
// // //   final String paymentMethod;
// // //   final String status;
// // //   final String assignedRider;
// // //   final String assignedRiderStatus;
// // //   final DateTime createdAt;
// // //   final DateTime updatedAt;
// // //   final String formattedPickupDistance;
// // //   final String formattedDropDistance;
// // //   final String pickupTime;
// // //   final String dropTime;

// // //   Order({
// // //     required this.id,
// // //     required this.userId,
// // //     required this.deliveryAddress,
// // //     required this.orderItems,
// // //     required this.statusTimeline,
// // //     required this.totalAmount,
// // //     required this.notes,
// // //     required this.voiceNoteUrl,
// // //     required this.paymentMethod,
// // //     required this.status,
// // //     required this.assignedRider,
// // //     required this.assignedRiderStatus,
// // //     required this.createdAt,
// // //     required this.updatedAt,
// // //     required this.formattedPickupDistance,
// // //     required this.formattedDropDistance,
// // //     required this.pickupTime,
// // //     required this.dropTime,
// // //   });

// // //   factory Order.fromJson(Map<String, dynamic> json) {
// // //     return Order(
// // //       id: json['_id'] ?? '',
// // //       userId: json['userId'] ?? '',
// // //       deliveryAddress: DeliveryAddress.fromJson(json['deliveryAddress'] ?? {}),
// // //       orderItems: (json['orderItems'] as List? ?? [])
// // //           .map((item) => OrderItem.fromJson(item))
// // //           .toList(),
// // //       statusTimeline: (json['statusTimeline'] as List? ?? [])
// // //           .map((status) => StatusTimeline.fromJson(status))
// // //           .toList(),
// // //       totalAmount: (json['totalAmount'] ?? 0).toDouble(),
// // //       notes: json['notes'] ?? '',
// // //       voiceNoteUrl: json['voiceNoteUrl'] ?? '',
// // //       paymentMethod: json['paymentMethod'] ?? '',
// // //       status: json['status'] ?? '',
// // //       assignedRider: json['assignedRider'] ?? '',
// // //       assignedRiderStatus: json['assignedRiderStatus'] ?? '',
// // //       createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
// // //       updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
// // //       formattedPickupDistance: json['formattedPickupDistance'] ?? '0',
// // //       formattedDropDistance: json['formattedDropDistance'] ?? '0',
// // //       pickupTime: json['pickupTime'] ?? '',
// // //       dropTime: json['dropTime'] ?? '',
// // //     );
// // //   }

// // //   Map<String, dynamic> toJson() {
// // //     return {
// // //       '_id': id,
// // //       'userId': userId,
// // //       'deliveryAddress': deliveryAddress.toJson(),
// // //       'orderItems': orderItems.map((item) => item.toJson()).toList(),
// // //       'statusTimeline': statusTimeline.map((status) => status.toJson()).toList(),
// // //       'totalAmount': totalAmount,
// // //       'notes': notes,
// // //       'voiceNoteUrl': voiceNoteUrl,
// // //       'paymentMethod': paymentMethod,
// // //       'status': status,
// // //       'assignedRider': assignedRider,
// // //       'assignedRiderStatus': assignedRiderStatus,
// // //       'createdAt': createdAt.toIso8601String(),
// // //       'updatedAt': updatedAt.toIso8601String(),
// // //       'formattedPickupDistance': formattedPickupDistance,
// // //       'formattedDropDistance': formattedDropDistance,
// // //       'pickupTime': pickupTime,
// // //       'dropTime': dropTime,
// // //     };
// // //   }
// // // }


// // // class BillingDetails {
// // //   final int totalItems;
// // //   final String subTotal;
// // //   final String platformFee;
// // //   final String deliveryCharge;
// // //   final String totalPaid;

// // //   BillingDetails({
// // //     required this.totalItems,
// // //     required this.subTotal,
// // //     required this.platformFee,
// // //     required this.deliveryCharge,
// // //     required this.totalPaid,
// // //   });

// // //   factory BillingDetails.fromJson(Map<String, dynamic> json) {
// // //     return BillingDetails(
// // //       totalItems: json['totalItems'] ?? 0,
// // //       subTotal: json['subTotal'] ?? '',
// // //       platformFee: json['platformFee'] ?? '',
// // //       deliveryCharge: json['deliveryCharge'] ?? '',
// // //       totalPaid: json['totalPaid'] ?? '',
// // //     );
// // //   }

// // //   Map<String, dynamic> toJson() {
// // //     return {
// // //       'totalItems': totalItems,
// // //       'subTotal': subTotal,
// // //       'platformFee': platformFee,
// // //       'deliveryCharge': deliveryCharge,
// // //       'totalPaid': totalPaid,
// // //     };
// // //   }
// // // }

// // // class DeliveryAddress {
// // //   final String house;
// // //   final String street;
// // //   final String city;
// // //   final String state;
// // //   final String pincode;
// // //   final String country;

// // //   DeliveryAddress({
// // //     required this.house,
// // //     required this.street,
// // //     required this.city,
// // //     required this.state,
// // //     required this.pincode,
// // //     required this.country,
// // //   });

// // //   factory DeliveryAddress.fromJson(Map<String, dynamic> json) {
// // //     return DeliveryAddress(
// // //       house: json['house'] ?? '',
// // //       street: json['street'] ?? '',
// // //       city: json['city'] ?? '',
// // //       state: json['state'] ?? '',
// // //       pincode: json['pincode'] ?? '',
// // //       country: json['country'] ?? '',
// // //     );
// // //   }

// // //   Map<String, dynamic> toJson() {
// // //     return {
// // //       'house': house,
// // //       'street': street,
// // //       'city': city,
// // //       'state': state,
// // //       'pincode': pincode,
// // //       'country': country,
// // //     };
// // //   }

// // //   String get fullAddress => '$house, $street, $city, $state - $pincode, $country';
// // // }

// // // class OrderItem {
// // //   final MedicineDetails medicineId;
// // //   final String name;
// // //   final int quantity;
// // //   final String id;

// // //   OrderItem({
// // //     required this.medicineId,
// // //     required this.name,
// // //     required this.quantity,
// // //     required this.id,
// // //   });

// // //   factory OrderItem.fromJson(Map<String, dynamic> json) {
// // //     return OrderItem(
// // //       medicineId: MedicineDetails.fromJson(json['medicineId'] ?? {}),
// // //       name: json['name'] ?? '',
// // //       quantity: json['quantity'] ?? 0,
// // //       id: json['_id'] ?? '',
// // //     );
// // //   }

// // //   Map<String, dynamic> toJson() {
// // //     return {
// // //       'medicineId': medicineId.toJson(),
// // //       'name': name,
// // //       'quantity': quantity,
// // //       '_id': id,
// // //     };
// // //   }
// // // }

// // // // class MedicineDetails {
// // // //   final String id;
// // // //   final PharmacyDetails pharmacyId;
// // // //   final String name;
// // // //   final double mrp;

// // // //   MedicineDetails({
// // // //     required this.id,
// // // //     required this.pharmacyId,
// // // //     required this.name,
// // // //     required this.mrp,
// // // //   });

// // // //   factory MedicineDetails.fromJson(Map<String, dynamic> json) {
// // // //     return MedicineDetails(
// // // //       id: json['_id'] ?? '',
// // // //       pharmacyId: PharmacyDetails.fromJson(json['pharmacyId'] ?? {}),
// // // //       name: json['name'] ?? '',
// // // //       mrp: (json['mrp'] ?? 0).toDouble(),
// // // //     );
// // // //   }

// // // //   Map<String, dynamic> toJson() {
// // // //     return {
// // // //       '_id': id,
// // // //       'pharmacyId': pharmacyId.toJson(),
// // // //       'name': name,
// // // //       'mrp': mrp,
// // // //     };
// // // //   }
// // // // }


// // // class MedicineDetails {
// // //   final String id;
// // //   final PharmacyDetails pharmacyId;
// // //   final String name;
// // //   final List<String> images;
// // //   final double mrp;
// // //   final String description;

// // //   MedicineDetails({
// // //     required this.id,
// // //     required this.pharmacyId,
// // //     required this.name,
// // //     required this.images,
// // //     required this.mrp,
// // //     required this.description,
// // //   });

// // //   factory MedicineDetails.fromJson(Map<String, dynamic> json) {
// // //     return MedicineDetails(
// // //       id: json['_id'] ?? '',
// // //       pharmacyId: PharmacyDetails.fromJson(json['pharmacyId'] ?? {}),
// // //       name: json['name'] ?? '',
// // //       images: (json['images'] as List<dynamic>? ?? [])
// // //           .map((image) => image.toString())
// // //           .toList(),
// // //       mrp: (json['mrp'] ?? 0).toDouble(),
// // //       description: json['description'] ?? '',
// // //     );
// // //   }

// // //   Map<String, dynamic> toJson() {
// // //     return {
// // //       '_id': id,
// // //       'pharmacyId': pharmacyId.toJson(),
// // //       'name': name,
// // //       'images': images,
// // //       'mrp': mrp,
// // //       'description': description,
// // //     };
// // //   }
// // // }
// // // class PharmacyDetails {
// // //   final String id;
// // //   final String name;
// // //   final double latitude;
// // //   final double longitude;

// // //   PharmacyDetails({
// // //     required this.id,
// // //     required this.name,
// // //     required this.latitude,
// // //     required this.longitude,
// // //   });

// // //   factory PharmacyDetails.fromJson(Map<String, dynamic> json) {
// // //     return PharmacyDetails(
// // //       id: json['_id'] ?? '',
// // //       name: json['name'] ?? '',
// // //       latitude: (json['latitude'] ?? 0.0).toDouble(),
// // //       longitude: (json['longitude'] ?? 0.0).toDouble(),
// // //     );
// // //   }

// // //   Map<String, dynamic> toJson() {
// // //     return {
// // //       '_id': id,
// // //       'name': name,
// // //       'latitude': latitude,
// // //       'longitude': longitude,
// // //     };
// // //   }
// // // }

// // // class StatusTimeline {
// // //   final String status;
// // //   final String message;
// // //   final DateTime timestamp;
// // //   final String id;

// // //   StatusTimeline({
// // //     required this.status,
// // //     required this.message,
// // //     required this.timestamp,
// // //     required this.id,
// // //   });

// // //   factory StatusTimeline.fromJson(Map<String, dynamic> json) {
// // //     return StatusTimeline(
// // //       status: json['status'] ?? '',
// // //       message: json['message'] ?? '',
// // //       timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
// // //       id: json['_id'] ?? '',
// // //     );
// // //   }

// // //   Map<String, dynamic> toJson() {
// // //     return {
// // //       'status': status,
// // //       'message': message,
// // //       'timestamp': timestamp.toIso8601String(),
// // //       '_id': id,
// // //     };
// // //   }
// // // }

// // // // models/update_order_model.dart
// // // class UpdateOrderRequest {
// // //   final String orderId;
// // //   final String newStatus;

// // //   UpdateOrderRequest({
// // //     required this.orderId,
// // //     required this.newStatus,
// // //   });

// // //   Map<String, dynamic> toJson() {
// // //     return {
// // //       'orderId': orderId,
// // //       'newStatus': newStatus,
// // //     };
// // //   }
// // // }

// // // class UpdateOrderResponse {
// // //   final String message;

// // //   UpdateOrderResponse({required this.message});

// // //   factory UpdateOrderResponse.fromJson(Map<String, dynamic> json) {
// // //     return UpdateOrderResponse(
// // //       message: json['message'] ?? '',
// // //     );
// // //   }

// // //   Map<String, dynamic> toJson() {
// // //     return {
// // //       'message': message,
// // //     };
// // //   }
// // // }














// // // models/new_order_model.dart
// // class NewOrderResponse {
// //   final List<NewOrderItem> newOrders;

// //   NewOrderResponse({required this.newOrders});

// //   // factory NewOrderResponse.fromJson(Map<String, dynamic> json) {
// //   //   return NewOrderResponse(
// //   //     newOrders: (json['newOrders'] as List)
// //   //         .map((order) => NewOrderItem.fromJson(order))
// //   //         .toList(),
// //   //   );
// //   // }


// //   factory NewOrderResponse.fromJson(Map<String, dynamic> json) {
// //   return NewOrderResponse(
// //     newOrders: (json['newOrders'] as List<dynamic>? ?? [])
// //         .map((order) => NewOrderItem.fromJson(order))
// //         .toList(),
// //   );
// // }


// //   Map<String, dynamic> toJson() {
// //     return {
// //       'newOrders': newOrders.map((order) => order.toJson()).toList(),
// //     };
// //   }
// // }

// // class NewOrderItem {
// //   final Order order;
// //   final String pickupDistance;
// //   final String dropDistance;
// //   final String pickupTime;
// //   final String dropTime;
// //   final String estimatedEarning;
// //   final BillingDetails billingDetails;

// //   NewOrderItem({
// //     required this.order,
// //     required this.pickupDistance,
// //     required this.dropDistance,
// //     required this.pickupTime,
// //     required this.dropTime,
// //     required this.estimatedEarning,
// //     required this.billingDetails,
// //   });

// //   factory NewOrderItem.fromJson(Map<String, dynamic> json) {
// //     return NewOrderItem(
// //       order: Order.fromJson(json['order'] ?? {}),
// //       pickupDistance: json['pickupDistance'] ?? '',
// //       dropDistance: json['dropDistance'] ?? '',
// //       pickupTime: json['pickupTime'] ?? '',
// //       dropTime: json['dropTime'] ?? '',
// //       estimatedEarning: json['estimatedEarning'] ?? '',
// //       billingDetails: BillingDetails.fromJson(json['billingDetails'] ?? {}),
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       'order': order.toJson(),
// //       'pickupDistance': pickupDistance,
// //       'dropDistance': dropDistance,
// //       'pickupTime': pickupTime,
// //       'dropTime': dropTime,
// //       'estimatedEarning': estimatedEarning,
// //       'billingDetails': billingDetails.toJson(),
// //     };
// //   }
// // }

// // class Order {
// //   final String id;
// //   final User userId;
// //   final DeliveryAddress deliveryAddress;
// //   final List<OrderItem> orderItems;
// //   final List<StatusTimeline> statusTimeline;
// //   final double totalAmount;
// //   final String notes;
// //   final String voiceNoteUrl;
// //   final String paymentMethod;
// //   final String status;
// //   final String assignedRider;
// //   final String assignedRiderStatus;
// //   final DateTime createdAt;
// //   final DateTime updatedAt;

// //   Order({
// //     required this.id,
// //     required this.userId,
// //     required this.deliveryAddress,
// //     required this.orderItems,
// //     required this.statusTimeline,
// //     required this.totalAmount,
// //     required this.notes,
// //     required this.voiceNoteUrl,
// //     required this.paymentMethod,
// //     required this.status,
// //     required this.assignedRider,
// //     required this.assignedRiderStatus,
// //     required this.createdAt,
// //     required this.updatedAt,
// //   });

// //   factory Order.fromJson(Map<String, dynamic> json) {
// //     return Order(
// //       id: json['_id'] ?? '',
// //       userId: User.fromJson(json['userId'] ?? {}),
// //       deliveryAddress: DeliveryAddress.fromJson(json['deliveryAddress'] ?? {}),
// //       orderItems: (json['orderItems'] as List? ?? [])
// //           .map((item) => OrderItem.fromJson(item))
// //           .toList(),
// //       statusTimeline: (json['statusTimeline'] as List? ?? [])
// //           .map((status) => StatusTimeline.fromJson(status))
// //           .toList(),
// //       totalAmount: (json['totalAmount'] ?? 0).toDouble(),
// //       notes: json['notes'] ?? '',
// //       voiceNoteUrl: json['voiceNoteUrl'] ?? '',
// //       paymentMethod: json['paymentMethod'] ?? '',
// //       status: json['status'] ?? '',
// //       assignedRider: json['assignedRider'] ?? '',
// //       assignedRiderStatus: json['assignedRiderStatus'] ?? '',
// //       createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
// //       updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       '_id': id,
// //       'userId': userId.toJson(),
// //       'deliveryAddress': deliveryAddress.toJson(),
// //       'orderItems': orderItems.map((item) => item.toJson()).toList(),
// //       'statusTimeline': statusTimeline.map((status) => status.toJson()).toList(),
// //       'totalAmount': totalAmount,
// //       'notes': notes,
// //       'voiceNoteUrl': voiceNoteUrl,
// //       'paymentMethod': paymentMethod,
// //       'status': status,
// //       'assignedRider': assignedRider,
// //       'assignedRiderStatus': assignedRiderStatus,
// //       'createdAt': createdAt.toIso8601String(),
// //       'updatedAt': updatedAt.toIso8601String(),
// //     };
// //   }
// // }

// // class User {
// //   final String id;
// //   final String name;
// //   final String mobile;
// //   final Location location;

// //   User({
// //     required this.id,
// //     required this.name,
// //     required this.mobile,
// //     required this.location,
// //   });

// //   factory User.fromJson(Map<String, dynamic> json) {
// //     return User(
// //       id: json['_id'] ?? '',
// //       name: json['name'] ?? '',
// //       mobile: json['mobile'] ?? '',
// //       location: Location.fromJson(json['location'] ?? {}),
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       '_id': id,
// //       'name': name,
// //       'mobile': mobile,
// //       'location': location.toJson(),
// //     };
// //   }
// // }

// // class Location {
// //   final String type;
// //   final List<double> coordinates;

// //   Location({
// //     required this.type,
// //     required this.coordinates,
// //   });

// //   factory Location.fromJson(Map<String, dynamic> json) {
// //     return Location(
// //       type: json['type'] ?? '',
// //       coordinates: (json['coordinates'] as List<dynamic>? ?? [])
// //           .map((coord) => (coord as num).toDouble())
// //           .toList(),
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       'type': type,
// //       'coordinates': coordinates,
// //     };
// //   }
// // }

// // class BillingDetails {
// //   final int totalItems;
// //   final String subTotal;
// //   final String platformFee;
// //   final String deliveryCharge;
// //   final String totalPaid;

// //   BillingDetails({
// //     required this.totalItems,
// //     required this.subTotal,
// //     required this.platformFee,
// //     required this.deliveryCharge,
// //     required this.totalPaid,
// //   });

// //   factory BillingDetails.fromJson(Map<String, dynamic> json) {
// //     return BillingDetails(
// //       totalItems: json['totalItems'] ?? 0,
// //       subTotal: json['subTotal'] ?? '',
// //       platformFee: json['platformFee'] ?? '',
// //       deliveryCharge: json['deliveryCharge'] ?? '',
// //       totalPaid: json['totalPaid'] ?? '',
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       'totalItems': totalItems,
// //       'subTotal': subTotal,
// //       'platformFee': platformFee,
// //       'deliveryCharge': deliveryCharge,
// //       'totalPaid': totalPaid,
// //     };
// //   }
// // }

// // class DeliveryAddress {
// //   final String house;
// //   final String street;
// //   final String city;
// //   final String state;
// //   final String pincode;
// //   final String country;

// //   DeliveryAddress({
// //     required this.house,
// //     required this.street,
// //     required this.city,
// //     required this.state,
// //     required this.pincode,
// //     required this.country,
// //   });

// //   factory DeliveryAddress.fromJson(Map<String, dynamic> json) {
// //     return DeliveryAddress(
// //       house: json['house'] ?? '',
// //       street: json['street'] ?? '',
// //       city: json['city'] ?? '',
// //       state: json['state'] ?? '',
// //       pincode: json['pincode'] ?? '',
// //       country: json['country'] ?? '',
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       'house': house,
// //       'street': street,
// //       'city': city,
// //       'state': state,
// //       'pincode': pincode,
// //       'country': country,
// //     };
// //   }

// //   String get fullAddress => '$house, $street, $city, $state - $pincode, $country';
// // }

// // class OrderItem {
// //   final MedicineDetails medicineId;
// //   final String name;
// //   final int quantity;
// //   final String id;

// //   OrderItem({
// //     required this.medicineId,
// //     required this.name,
// //     required this.quantity,
// //     required this.id,
// //   });

// //   factory OrderItem.fromJson(Map<String, dynamic> json) {
// //     return OrderItem(
// //       medicineId: MedicineDetails.fromJson(json['medicineId'] ?? {}),
// //       name: json['name'] ?? '',
// //       quantity: json['quantity'] ?? 0,
// //       id: json['_id'] ?? '',
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       'medicineId': medicineId.toJson(),
// //       'name': name,
// //       'quantity': quantity,
// //       '_id': id,
// //     };
// //   }
// // }

// // class MedicineDetails {
// //   final String id;
// //   final PharmacyDetails pharmacyId;
// //   final String name;
// //   final List<String> images;
// //   final double mrp;
// //   final String description;

// //   MedicineDetails({
// //     required this.id,
// //     required this.pharmacyId,
// //     required this.name,
// //     required this.images,
// //     required this.mrp,
// //     required this.description,
// //   });

// //   factory MedicineDetails.fromJson(Map<String, dynamic> json) {
// //     return MedicineDetails(
// //       id: json['_id'] ?? '',
// //       pharmacyId: PharmacyDetails.fromJson(json['pharmacyId'] ?? {}),
// //       name: json['name'] ?? '',
// //       images: (json['images'] as List<dynamic>? ?? [])
// //           .map((image) => image.toString())
// //           .toList(),
// //       mrp: (json['mrp'] ?? 0).toDouble(),
// //       description: json['description'] ?? '',
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       '_id': id,
// //       'pharmacyId': pharmacyId.toJson(),
// //       'name': name,
// //       'images': images,
// //       'mrp': mrp,
// //       'description': description,
// //     };
// //   }
// // }

// // class PharmacyDetails {
// //   final String id;
// //   final String name;
// //   final double latitude;
// //   final double longitude;

// //   PharmacyDetails({
// //     required this.id,
// //     required this.name,
// //     required this.latitude,
// //     required this.longitude,
// //   });

// //   factory PharmacyDetails.fromJson(Map<String, dynamic> json) {
// //     return PharmacyDetails(
// //       id: json['_id'] ?? '',
// //       name: json['name'] ?? '',
// //       latitude: (json['latitude'] ?? 0.0).toDouble(),
// //       longitude: (json['longitude'] ?? 0.0).toDouble(),
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       '_id': id,
// //       'name': name,
// //       'latitude': latitude,
// //       'longitude': longitude,
// //     };
// //   }
// // }

// // class StatusTimeline {
// //   final String status;
// //   final String message;
// //   final DateTime timestamp;
// //   final String id;

// //   StatusTimeline({
// //     required this.status,
// //     required this.message,
// //     required this.timestamp,
// //     required this.id,
// //   });

// //   factory StatusTimeline.fromJson(Map<String, dynamic> json) {
// //     return StatusTimeline(
// //       status: json['status'] ?? '',
// //       message: json['message'] ?? '',
// //       timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
// //       id: json['_id'] ?? '',
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       'status': status,
// //       'message': message,
// //       'timestamp': timestamp.toIso8601String(),
// //       '_id': id,
// //     };
// //   }
// // }

// // // models/update_order_model.dart
// // class UpdateOrderRequest {
// //   final String orderId;
// //   final String newStatus;

// //   UpdateOrderRequest({
// //     required this.orderId,
// //     required this.newStatus,
// //   });

// //   Map<String, dynamic> toJson() {
// //     return {
// //       'orderId': orderId,
// //       'newStatus': newStatus,
// //     };
// //   }
// // }

// // class UpdateOrderResponse {
// //   final String message;

// //   UpdateOrderResponse({required this.message});

// //   factory UpdateOrderResponse.fromJson(Map<String, dynamic> json) {
// //     return UpdateOrderResponse(
// //       message: json['message'] ?? '',
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       'message': message,
// //     };
// //   }
// // }












// // ==============================================================
// //                        SAFE PARSER HELPERS
// // ==============================================================

// double parseDouble(dynamic value) {
//   if (value == null) return 0.0;
//   if (value is double) return value;
//   if (value is int) return value.toDouble();
//   if (value is String) return double.tryParse(value) ?? 0.0;
//   return 0.0;
// }

// int parseInt(dynamic value) {
//   if (value == null) return 0;
//   if (value is int) return value;
//   if (value is double) return value.toInt();
//   if (value is String) return int.tryParse(value) ?? 0;
//   return 0;
// }

// String parseString(dynamic value) {
//   if (value == null) return "";
//   return value.toString();
// }

// DateTime parseDate(dynamic value) {
//   if (value == null) return DateTime.now();
//   try {
//     return DateTime.parse(value.toString());
//   } catch (_) {
//     return DateTime.now();
//   }
// }

// List<T> parseList<T>(dynamic value, T Function(dynamic) parser) {
//   if (value is List) {
//     return value.map((e) => parser(e)).toList();
//   }
//   return [];
// }

// Map<String, dynamic> parseMap(dynamic value) {
//   if (value is Map<String, dynamic>) return value;
//   return {};
// }

// // ==============================================================
// //                        NEW ORDER RESPONSE
// // ==============================================================

// class NewOrderResponse {
//   final List<NewOrderItem> newOrders;

//   NewOrderResponse({required this.newOrders});

//   factory NewOrderResponse.fromJson(Map<String, dynamic> json) {
//     return NewOrderResponse(
//       newOrders: parseList(json['newOrders'], 
//         (e) => NewOrderItem.fromJson(parseMap(e)),
//       ),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'newOrders': newOrders.map((order) => order.toJson()).toList(),
//     };
//   }
// }

// // ==============================================================
// //                        NEW ORDER ITEM
// // ==============================================================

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
//       order: Order.fromJson(parseMap(json['order'])),
//       pickupDistance: parseString(json['pickupDistance']),
//       dropDistance: parseString(json['dropDistance']),
//       pickupTime: parseString(json['pickupTime']),
//       dropTime: parseString(json['dropTime']),
//       estimatedEarning: parseString(json['estimatedEarning']),
//       billingDetails: BillingDetails.fromJson(parseMap(json['billingDetails'])),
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

// // ==============================================================
// //                              ORDER
// // ==============================================================

// class Order {
//   final String id;
//   final User userId;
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
//   });

//   factory Order.fromJson(Map<String, dynamic> json) {
//     return Order(
//       id: parseString(json['_id']),
//       userId: User.fromJson(parseMap(json['userId'])),
//       deliveryAddress: DeliveryAddress.fromJson(parseMap(json['deliveryAddress'])),

//       orderItems: parseList(
//         json['orderItems'],
//         (e) => OrderItem.fromJson(parseMap(e)),
//       ),

//       statusTimeline: parseList(
//         json['statusTimeline'],
//         (e) => StatusTimeline.fromJson(parseMap(e)),
//       ),

//       totalAmount: parseDouble(json['totalAmount']),
//       notes: parseString(json['notes']),
//       voiceNoteUrl: parseString(json['voiceNoteUrl']),
//       paymentMethod: parseString(json['paymentMethod']),
//       status: parseString(json['status']),
//       assignedRider: parseString(json['assignedRider']),
//       assignedRiderStatus: parseString(json['assignedRiderStatus']),

//       createdAt: parseDate(json['createdAt']),
//       updatedAt: parseDate(json['updatedAt']),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'userId': userId.toJson(),
//       'deliveryAddress': deliveryAddress.toJson(),
//       'orderItems': orderItems.map((e) => e.toJson()).toList(),
//       'statusTimeline': statusTimeline.map((e) => e.toJson()).toList(),
//       'totalAmount': totalAmount,
//       'notes': notes,
//       'voiceNoteUrl': voiceNoteUrl,
//       'paymentMethod': paymentMethod,
//       'status': status,
//       'assignedRider': assignedRider,
//       'assignedRiderStatus': assignedRiderStatus,
//       'createdAt': createdAt.toIso8601String(),
//       'updatedAt': updatedAt.toIso8601String(),
//     };
//   }
// }

// // ==============================================================
// //                               USER
// // ==============================================================

// class User {
//   final String id;
//   final String name;
//   final String mobile;
//   final Location location;

//   User({
//     required this.id,
//     required this.name,
//     required this.mobile,
//     required this.location,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: parseString(json['_id']),
//       name: parseString(json['name']),
//       mobile: parseString(json['mobile']),
//       location: Location.fromJson(parseMap(json['location'])),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'name': name,
//       'mobile': mobile,
//       'location': location.toJson(),
//     };
//   }
// }

// // ==============================================================
// //                             LOCATION
// // ==============================================================

// class Location {
//   final String type;
//   final List<double> coordinates;

//   Location({
//     required this.type,
//     required this.coordinates,
//   });

//   factory Location.fromJson(Map<String, dynamic> json) {
//     return Location(
//       type: parseString(json['type']),
//       coordinates: parseList(json['coordinates'], (e) => parseDouble(e)),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'type': type,
//       'coordinates': coordinates,
//     };
//   }
// }

// // ==============================================================
// //                      BILLING DETAILS
// // ==============================================================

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
//       totalItems: parseInt(json['totalItems']),
//       subTotal: parseString(json['subTotal']),
//       platformFee: parseString(json['platformFee']),
//       deliveryCharge: parseString(json['deliveryCharge']),
//       totalPaid: parseString(json['totalPaid']),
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

// // ==============================================================
// //                     DELIVERY ADDRESS
// // ==============================================================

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
//       house: parseString(json['house']),
//       street: parseString(json['street']),
//       city: parseString(json['city']),
//       state: parseString(json['state']),
//       pincode: parseString(json['pincode']),
//       country: parseString(json['country']),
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

//   String get fullAddress =>
//       '$house, $street, $city, $state - $pincode, $country';
// }

// // ==============================================================
// //                         ORDER ITEM
// // ==============================================================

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
//       medicineId: MedicineDetails.fromJson(parseMap(json['medicineId'])),
//       name: parseString(json['name']),
//       quantity: parseInt(json['quantity']),
//       id: parseString(json['_id']),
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

// // ==============================================================
// //                     MEDICINE DETAILS
// // ==============================================================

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
//       id: parseString(json['_id']),
//       pharmacyId: PharmacyDetails.fromJson(parseMap(json['pharmacyId'])),
//       name: parseString(json['name']),
//       images: parseList(json['images'], (e) => parseString(e)),
//       mrp: parseDouble(json['mrp']),
//       description: parseString(json['description']),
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

// // ==============================================================
// //                   PHARMACY DETAILS
// // ==============================================================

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
//       id: parseString(json['_id']),
//       name: parseString(json['name']),
//       latitude: parseDouble(json['latitude']),
//       longitude: parseDouble(json['longitude']),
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

// // ==============================================================
// //                     STATUS TIMELINE
// // ==============================================================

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
//       status: parseString(json['status']),
//       message: parseString(json['message']),
//       timestamp: parseDate(json['timestamp']),
//       id: parseString(json['_id']),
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

// // ==============================================================
// //                 UPDATE ORDER REQUEST / RESPONSE
// // ==============================================================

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
//       message: parseString(json['message']),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'message': message,
//     };
//   }
// }

















// ==============================================================
//                        SAFE PARSER HELPERS
// ==============================================================

double parseDouble(dynamic value) {
  if (value == null) return 0.0;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? 0.0;
  return 0.0;
}

int parseInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

String parseString(dynamic value) {
  if (value == null) return "";
  return value.toString();
}

DateTime parseDate(dynamic value) {
  if (value == null) return DateTime.now();
  try {
    return DateTime.parse(value.toString());
  } catch (_) {
    return DateTime.now();
  }
}

List<T> parseList<T>(dynamic value, T Function(dynamic) parser) {
  if (value is List) {
    return value.map((e) => parser(e)).toList();
  }
  return [];
}

Map<String, dynamic> parseMap(dynamic value) {
  if (value is Map<String, dynamic>) return value;
  return {};
}

// ==============================================================
//                        NEW ORDER RESPONSE
// ==============================================================

class NewOrderResponse {
  final List<NewOrderItem> newOrders;

  NewOrderResponse({required this.newOrders});

  factory NewOrderResponse.fromJson(Map<String, dynamic> json) {
    return NewOrderResponse(
      newOrders: parseList(json['newOrders'], 
        (e) => NewOrderItem.fromJson(parseMap(e)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'newOrders': newOrders.map((order) => order.toJson()).toList(),
    };
  }
}

// ==============================================================
//                        NEW ORDER ITEM
// ==============================================================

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
      order: Order.fromJson(parseMap(json['order'])),
      pickupDistance: parseString(json['pickupDistance']),
      dropDistance: parseString(json['dropDistance']),
      pickupTime: parseString(json['pickupTime']),
      dropTime: parseString(json['dropTime']),
      estimatedEarning: parseString(json['estimatedEarning']),
      billingDetails: BillingDetails.fromJson(parseMap(json['billingDetails'])),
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

// ==============================================================
//                              ORDER
// ==============================================================

class Order {
  final String id;
  final String orderId;
  final User userId;
  final DeliveryAddress deliveryAddress;
  final List<OrderItem> orderItems;
  final List<StatusTimeline> statusTimeline;
  final List<PharmacyResponse> pharmacyResponses;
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
    required this.orderId,
    required this.userId,
    required this.deliveryAddress,
    required this.orderItems,
    required this.statusTimeline,
    required this.pharmacyResponses,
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
      id: parseString(json['_id']),
      orderId: parseString(json['orderId']),
      userId: User.fromJson(parseMap(json['userId'])),
      deliveryAddress: DeliveryAddress.fromJson(parseMap(json['deliveryAddress'])),

      orderItems: parseList(
        json['orderItems'],
        (e) => OrderItem.fromJson(parseMap(e)),
      ),

      statusTimeline: parseList(
        json['statusTimeline'],
        (e) => StatusTimeline.fromJson(parseMap(e)),
      ),

      pharmacyResponses: parseList(
        json['pharmacyResponses'],
        (e) => PharmacyResponse.fromJson(parseMap(e)),
      ),

      totalAmount: parseDouble(json['totalAmount']),
      notes: parseString(json['notes']),
      voiceNoteUrl: parseString(json['voiceNoteUrl']),
      paymentMethod: parseString(json['paymentMethod']),
      status: parseString(json['status']),
      assignedRider: parseString(json['assignedRider']),
      assignedRiderStatus: parseString(json['assignedRiderStatus']),

      createdAt: parseDate(json['createdAt']),
      updatedAt: parseDate(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'orderId': orderId,
      'userId': userId.toJson(),
      'deliveryAddress': deliveryAddress.toJson(),
      'orderItems': orderItems.map((e) => e.toJson()).toList(),
      'statusTimeline': statusTimeline.map((e) => e.toJson()).toList(),
      'pharmacyResponses': pharmacyResponses.map((e) => e.toJson()).toList(),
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

// ==============================================================
//                               USER
// ==============================================================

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
      id: parseString(json['_id']),
      name: parseString(json['name']),
      mobile: parseString(json['mobile']),
      location: Location.fromJson(parseMap(json['location'])),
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

// ==============================================================
//                             LOCATION
// ==============================================================

class Location {
  final String type;
  final List<double> coordinates;

  Location({
    required this.type,
    required this.coordinates,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      type: parseString(json['type']),
      coordinates: parseList(json['coordinates'], (e) => parseDouble(e)),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'coordinates': coordinates,
    };
  }
}

// ==============================================================
//                      BILLING DETAILS
// ==============================================================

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
      totalItems: parseInt(json['totalItems']),
      subTotal: parseString(json['subTotal']),
      platformFee: parseString(json['platformFee']),
      deliveryCharge: parseString(json['deliveryCharge']),
      totalPaid: parseString(json['totalPaid']),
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

// ==============================================================
//                     DELIVERY ADDRESS
// ==============================================================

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
      house: parseString(json['house']),
      street: parseString(json['street']),
      city: parseString(json['city']),
      state: parseString(json['state']),
      pincode: parseString(json['pincode']),
      country: parseString(json['country']),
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

  String get fullAddress =>
      '$house, $street, $city, $state - $pincode, $country';
}

// ==============================================================
//                         ORDER ITEM
// ==============================================================

class OrderItem {
  final MedicineDetails medicineId;
  final String name;
  final double price;
  final int quantity;
  final List<String> images;
  final String description;
  final String id;

  OrderItem({
    required this.medicineId,
    required this.name,
    required this.price,
    required this.quantity,
    required this.images,
    required this.description,
    required this.id,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      medicineId: MedicineDetails.fromJson(parseMap(json['medicineId'])),
      name: parseString(json['name']),
      price: parseDouble(json['price']),
      quantity: parseInt(json['quantity']),
      images: parseList(json['images'], (e) => parseString(e)),
      description: parseString(json['description']),
      id: parseString(json['_id']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'medicineId': medicineId.toJson(),
      'name': name,
      'price': price,
      'quantity': quantity,
      'images': images,
      'description': description,
      '_id': id,
    };
  }
}

// ==============================================================
//                     MEDICINE DETAILS
// ==============================================================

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
      id: parseString(json['_id']),
      pharmacyId: PharmacyDetails.fromJson(parseMap(json['pharmacyId'])),
      name: parseString(json['name']),
      images: parseList(json['images'], (e) => parseString(e)),
      mrp: parseDouble(json['mrp']),
      description: parseString(json['description']),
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

// ==============================================================
//                   PHARMACY DETAILS
// ==============================================================

class PharmacyDetails {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final String address;

  PharmacyDetails({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  factory PharmacyDetails.fromJson(Map<String, dynamic> json) {
    return PharmacyDetails(
      id: parseString(json['_id']),
      name: parseString(json['name']),
      latitude: parseDouble(json['latitude']),
      longitude: parseDouble(json['longitude']),
      address: parseString(json['address']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
    };
  }
}

// ==============================================================
//                     PHARMACY RESPONSE
// ==============================================================

class PharmacyResponse {
  final PharmacyDetails pharmacyId;
  final String status;
  final DateTime respondedAt;
  final String id;

  PharmacyResponse({
    required this.pharmacyId,
    required this.status,
    required this.respondedAt,
    required this.id,
  });

  factory PharmacyResponse.fromJson(Map<String, dynamic> json) {
    return PharmacyResponse(
      pharmacyId: PharmacyDetails.fromJson(parseMap(json['pharmacyId'])),
      status: parseString(json['status']),
      respondedAt: parseDate(json['respondedAt']),
      id: parseString(json['_id']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pharmacyId': pharmacyId.toJson(),
      'status': status,
      'respondedAt': respondedAt.toIso8601String(),
      '_id': id,
    };
  }
}

// ==============================================================
//                     STATUS TIMELINE
// ==============================================================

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
      status: parseString(json['status']),
      message: parseString(json['message']),
      timestamp: parseDate(json['timestamp']),
      id: parseString(json['_id']),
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

// ==============================================================
//                 UPDATE ORDER REQUEST / RESPONSE
// ==============================================================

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
//       message: parseString(json['message']),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'message': message,
//     };
//   }
// }













// ==============================================================
//                 UPDATE ORDER REQUEST / RESPONSE
// ==============================================================

class UpdateOrderRequest {
  final String orderId;
  final String newStatus;
  final String pharmacyId; // Added pharmacy ID field

  UpdateOrderRequest({
    required this.orderId,
    required this.newStatus,
    required this.pharmacyId, // Added to constructor
  });

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'newStatus': newStatus,
      'pharmacyId': pharmacyId, // Added to JSON serialization
    };
  }
}

class UpdateOrderResponse {
  final String message;

  UpdateOrderResponse({required this.message});

  factory UpdateOrderResponse.fromJson(Map<String, dynamic> json) {
    return UpdateOrderResponse(
      message: parseString(json['message']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
    };
  }
}