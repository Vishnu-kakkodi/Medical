// // accept_pickup_model.dart
// class AcceptPickupResponse {
//   final List<AcceptedOrder> acceptedOrders;

//   AcceptPickupResponse({required this.acceptedOrders});

//   factory AcceptPickupResponse.fromJson(Map<String, dynamic> json) {
//     return AcceptPickupResponse(
//       acceptedOrders: (json['acceptedOrders'] as List)
//           .map((order) => AcceptedOrder.fromJson(order))
//           .toList(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'acceptedOrders': acceptedOrders.map((order) => order.toJson()).toList(),
//     };
//   }
// }

// class AcceptedOrder {
//   final Order order;
//   final String formattedPickupDistance;
//   final String formattedDropDistance;
//   final String pickupTime;
//   final String dropTime;

//   AcceptedOrder({
//     required this.order,
//     required this.formattedPickupDistance,
//     required this.formattedDropDistance,
//     required this.pickupTime,
//     required this.dropTime,
//   });

//   factory AcceptedOrder.fromJson(Map<String, dynamic> json) {
//     return AcceptedOrder(
//       order: Order.fromJson(json['order']),
//       formattedPickupDistance: json['formattedPickupDistance'] ?? '',
//       formattedDropDistance: json['formattedDropDistance'] ?? '',
//       pickupTime: json['pickupTime'] ?? '',
//       dropTime: json['dropTime'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'order': order.toJson(),
//       'formattedPickupDistance': formattedPickupDistance,
//       'formattedDropDistance': formattedDropDistance,
//       'pickupTime': pickupTime,
//       'dropTime': dropTime,
//     };
//   }
// }

// class Order {
//   final String id;
//   final User userId;
//   final DeliveryAddress deliveryAddress;
//   final List<OrderItem> orderItems;
//   final List<StatusTimeline> statusTimeline;
//   final BillingDetails billingDetails;
//   final double totalAmount;
//   final String notes;
//   final String voiceNoteUrl;
//   final String paymentMethod;
//   final String status;
//   final String assignedRider;
//   final String assignedRiderStatus;
//   final String createdAt;
//   final String updatedAt;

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
//     required this.billingDetails
//   });

//   factory Order.fromJson(Map<String, dynamic> json) {
//     return Order(
//       id: json['_id'] ?? '',
//       userId: User.fromJson(json['userId']),
//       deliveryAddress: DeliveryAddress.fromJson(json['deliveryAddress']),
//       orderItems: (json['orderItems'] as List)
//           .map((item) => OrderItem.fromJson(item))
//           .toList(),
//       statusTimeline: (json['statusTimeline'] as List)
//           .map((status) => StatusTimeline.fromJson(status))
//           .toList(),
//       totalAmount: (json['totalAmount'] ?? 0).toDouble(),
//       notes: json['notes'] ?? '',
//       voiceNoteUrl: json['voiceNoteUrl'] ?? '',
//       paymentMethod: json['paymentMethod'] ?? '',
//       status: json['status'] ?? '',
//       assignedRider: json['assignedRider'] ?? '',
//       assignedRiderStatus: json['assignedRiderStatus'] ?? '',
//       createdAt: json['createdAt'] ?? '',
//       updatedAt: json['updatedAt'] ?? '',
//       billingDetails: BillingDetails.fromJson(json['billingDetails'] ?? {}),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'userId': userId.toJson(),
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
//       'createdAt': createdAt,
//       'updatedAt': updatedAt,
//       'billingDetails': billingDetails.toJson(),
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
//       id: json['_id'] ?? '',
//       name: json['name'] ?? '',
//       mobile: json['mobile'] ?? '',
//       location: Location.fromJson(json['location']),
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

// class Location {
//   final String type;
//   final List<double> coordinates;

//   Location({
//     required this.type,
//     required this.coordinates,
//   });

//   // factory Location.fromJson(Map<String, dynamic> json) {
//   //   return Location(
//   //     type: json['type'] ?? '',
//   //     coordinates: (json['coordinates'] as List)
//   //         .map((coord) => coord.toDouble())
//   //         .toList(),
//   //   );
//   // }


//   factory Location.fromJson(Map<String, dynamic> json) {
//   return Location(
//     type: json['type'] ?? '',
//     coordinates: (json['coordinates'] as List<dynamic>)
//         .map((coord) => (coord as num).toDouble())
//         .toList()
//         .cast<double>(), // ensure List<double>
//   );
// }


//   Map<String, dynamic> toJson() {
//     return {
//       'type': type,
//       'coordinates': coordinates,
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

//   String get fullAddress {
//     return '$house, $street, $city, $state - $pincode, $country';
//   }
// }

// class OrderItem {
//   final String id;
//   final Medicine medicineId;
//   final String name;
//   final int quantity;

//   OrderItem({
//     required this.id,
//     required this.medicineId,
//     required this.name,
//     required this.quantity,
//   });

//   factory OrderItem.fromJson(Map<String, dynamic> json) {
//     return OrderItem(
//       id: json['_id'] ?? '',
//       medicineId: Medicine.fromJson(json['medicineId']),
//       name: json['name'] ?? '',
//       quantity: json['quantity'] ?? 0,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'medicineId': medicineId.toJson(),
//       'name': name,
//       'quantity': quantity,
//     };
//   }
// }

// class Medicine {
//   final String id;
//   final Pharmacy pharmacyId;
//   final String name;
//   final List<String> images;
//   final double mrp;
//   final String description;

//   Medicine({
//     required this.id,
//     required this.pharmacyId,
//     required this.name,
//     required this.images,
//     required this.mrp,
//     required this.description,
//   });

//   factory Medicine.fromJson(Map<String, dynamic> json) {
//     return Medicine(
//       id: json['_id'] ?? '',
//       pharmacyId: Pharmacy.fromJson(json['pharmacyId']),
//       name: json['name'] ?? '',
//       images: (json['images'] as List).map((img) => img.toString()).toList(),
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

// class Pharmacy {
//   final String id;
//   final String name;
//   final double latitude;
//   final double longitude;

//   Pharmacy({
//     required this.id,
//     required this.name,
//     required this.latitude,
//     required this.longitude,
//   });

//   factory Pharmacy.fromJson(Map<String, dynamic> json) {
//     return Pharmacy(
//       id: json['_id'] ?? '',
//       name: json['name'] ?? '',
//       latitude: (json['latitude'] ?? 0).toDouble(),
//       longitude: (json['longitude'] ?? 0).toDouble(),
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


// class NewOrderItem {
//   final Order order;
//   final String pickupDistance;
//   final String dropDistance;
//   final String pickupTime;
//   final String dropTime;
//   final String estimatedEarning;
//   // final BillingDetails billingDetails;

//   NewOrderItem({
//     required this.order,
//     required this.pickupDistance,
//     required this.dropDistance,
//     required this.pickupTime,
//     required this.dropTime,
//     required this.estimatedEarning,
//     // required this.billingDetails,
//   });

//   factory NewOrderItem.fromJson(Map<String, dynamic> json) {
//     return NewOrderItem(
//       order: Order.fromJson(json['order'] ?? {}),
//       pickupDistance: json['pickupDistance'] ?? '',
//       dropDistance: json['dropDistance'] ?? '',
//       pickupTime: json['pickupTime'] ?? '',
//       dropTime: json['dropTime'] ?? '',
//       estimatedEarning: json['estimatedEarning'] ?? '',
//       // billingDetails: BillingDetails.fromJson(json['billingDetails'] ?? {}),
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
//       // 'billingDetails': billingDetails.toJson(),
//     };
//   }
// }

// class StatusTimeline {
//   final String id;
//   final String status;
//   final String message;
//   final String timestamp;

//   StatusTimeline({
//     required this.id,
//     required this.status,
//     required this.message,
//     required this.timestamp,
//   });

//   factory StatusTimeline.fromJson(Map<String, dynamic> json) {
//     return StatusTimeline(
//       id: json['_id'] ?? '',
//       status: json['status'] ?? '',
//       message: json['message'] ?? '',
//       timestamp: json['timestamp'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'status': status,
//       'message': message,
//       'timestamp': timestamp,
//     };
//   }
// }















// // accept_pickup_model.dart
// class AcceptPickupResponse {
//   final List<AcceptedOrder> acceptedOrders;

//   AcceptPickupResponse({required this.acceptedOrders});

//   factory AcceptPickupResponse.fromJson(Map<String, dynamic> json) {
//     return AcceptPickupResponse(
//       acceptedOrders: (json['acceptedOrders'] as List)
//           .map((order) => AcceptedOrder.fromJson(order))
//           .toList(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'acceptedOrders': acceptedOrders.map((order) => order.toJson()).toList(),
//     };
//   }
// }

// class AcceptedOrder {
//   final Order order;
//   final String formattedPickupDistance;
//   final String formattedDropDistance;
//   final String pickupTime;
//   final String dropTime;
//   final BillingDetails billingDetails;
//   final String upiId;

//   AcceptedOrder({
//     required this.order,
//     required this.formattedPickupDistance,
//     required this.formattedDropDistance,
//     required this.pickupTime,
//     required this.dropTime,
//     required this.billingDetails,
//     required this.upiId,
//   });

//   factory AcceptedOrder.fromJson(Map<String, dynamic> json) {
//     return AcceptedOrder(
//       order: Order.fromJson(json['order']),
//       formattedPickupDistance: json['formattedPickupDistance'] ?? '',
//       formattedDropDistance: json['formattedDropDistance'] ?? '',
//       pickupTime: json['pickupTime'] ?? '',
//       dropTime: json['dropTime'] ?? '',
//       billingDetails: BillingDetails.fromJson(json['billingDetails'] ?? {}),
//       // In AcceptedOrder.fromJson()
// // billingDetails: json['billingDetails'] != null 
// //   ? BillingDetails.fromJson(json['billingDetails'])
// //   : BillingDetails.fromJson({}),
//       upiId: json['upiId'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'order': order.toJson(),
//       'formattedPickupDistance': formattedPickupDistance,
//       'formattedDropDistance': formattedDropDistance,
//       'pickupTime': pickupTime,
//       'dropTime': dropTime,
//       'billingDetails': billingDetails.toJson(),
//       'upiId': upiId,
//     };
//   }
// }

// class Order {
//   final String id;
//   final User userId;
//   final DeliveryAddress deliveryAddress;
//   final List<OrderItem> orderItems;
//   final List<StatusTimeline> statusTimeline;
//   final BillingDetails billingDetails;
//   final double totalAmount;
//   final String notes;
//   final String voiceNoteUrl;
//   final String paymentMethod;
//   final String status;
//   final String assignedRider;
//   final String assignedRiderStatus;
//   final String createdAt;
//   final String updatedAt;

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
//     required this.billingDetails
//   });

//   factory Order.fromJson(Map<String, dynamic> json) {
//     return Order(
//       id: json['_id'] ?? '',
//       userId: User.fromJson(json['userId']),
//       deliveryAddress: DeliveryAddress.fromJson(json['deliveryAddress']),
//       orderItems: (json['orderItems'] as List)
//           .map((item) => OrderItem.fromJson(item))
//           .toList(),
//       statusTimeline: (json['statusTimeline'] as List)
//           .map((status) => StatusTimeline.fromJson(status))
//           .toList(),
//       totalAmount: (json['totalAmount'] ?? 0).toDouble(),
//       notes: json['notes'] ?? '',
//       voiceNoteUrl: json['voiceNoteUrl'] ?? '',
//       paymentMethod: json['paymentMethod'] ?? '',
//       status: json['status'] ?? '',
//       assignedRider: json['assignedRider'] ?? '',
//       assignedRiderStatus: json['assignedRiderStatus'] ?? '',
//       createdAt: json['createdAt'] ?? '',
//       updatedAt: json['updatedAt'] ?? '',
//       billingDetails: BillingDetails.fromJson(json['billingDetails'] ?? {}),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'userId': userId.toJson(),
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
//       'createdAt': createdAt,
//       'updatedAt': updatedAt,
//       'billingDetails': billingDetails.toJson(),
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
//       id: json['_id'] ?? '',
//       name: json['name'] ?? '',
//       mobile: json['mobile'] ?? '',
//       location: Location.fromJson(json['location']),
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

// class Location {
//   final String type;
//   final List<double> coordinates;

//   Location({
//     required this.type,
//     required this.coordinates,
//   });

//   // factory Location.fromJson(Map<String, dynamic> json) {
//   //   return Location(
//   //     type: json['type'] ?? '',
//   //     coordinates: (json['coordinates'] as List)
//   //         .map((coord) => coord.toDouble())
//   //         .toList(),
//   //   );
//   // }


//   factory Location.fromJson(Map<String, dynamic> json) {
//   return Location(
//     type: json['type'] ?? '',
//     coordinates: (json['coordinates'] as List<dynamic>)
//         .map((coord) => (coord as num).toDouble())
//         .toList()
//         .cast<double>(), // ensure List<double>
//   );
// }


//   Map<String, dynamic> toJson() {
//     return {
//       'type': type,
//       'coordinates': coordinates,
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

//   String get fullAddress {
//     return '$house, $street, $city, $state - $pincode, $country';
//   }
// }

// class OrderItem {
//   final String id;
//   final Medicine medicineId;
//   final String name;
//   final int quantity;

//   OrderItem({
//     required this.id,
//     required this.medicineId,
//     required this.name,
//     required this.quantity,
//   });

//   factory OrderItem.fromJson(Map<String, dynamic> json) {
//     return OrderItem(
//       id: json['_id'] ?? '',
//       medicineId: Medicine.fromJson(json['medicineId']),
//       name: json['name'] ?? '',
//       quantity: json['quantity'] ?? 0,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'medicineId': medicineId.toJson(),
//       'name': name,
//       'quantity': quantity,
//     };
//   }
// }

// class Medicine {
//   final String id;
//   final Pharmacy pharmacyId;
//   final String name;
//   final List<String> images;
//   final double mrp;
//   final String description;

//   Medicine({
//     required this.id,
//     required this.pharmacyId,
//     required this.name,
//     required this.images,
//     required this.mrp,
//     required this.description,
//   });

//   factory Medicine.fromJson(Map<String, dynamic> json) {
//     return Medicine(
//       id: json['_id'] ?? '',
//       pharmacyId: Pharmacy.fromJson(json['pharmacyId']),
//       name: json['name'] ?? '',
//       images: (json['images'] as List).map((img) => img.toString()).toList(),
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

// class Pharmacy {
//   final String id;
//   final String name;
//   final double latitude;
//   final double longitude;

//   Pharmacy({
//     required this.id,
//     required this.name,
//     required this.latitude,
//     required this.longitude,
//   });

//   factory Pharmacy.fromJson(Map<String, dynamic> json) {
//     return Pharmacy(
//       id: json['_id'] ?? '',
//       name: json['name'] ?? '',
//       latitude: (json['latitude'] ?? 0).toDouble(),
//       longitude: (json['longitude'] ?? 0).toDouble(),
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


// class NewOrderItem {
//   final Order order;
//   final String pickupDistance;
//   final String dropDistance;
//   final String pickupTime;
//   final String dropTime;
//   final String estimatedEarning;
//   // final BillingDetails billingDetails;

//   NewOrderItem({
//     required this.order,
//     required this.pickupDistance,
//     required this.dropDistance,
//     required this.pickupTime,
//     required this.dropTime,
//     required this.estimatedEarning,
//     // required this.billingDetails,
//   });

//   factory NewOrderItem.fromJson(Map<String, dynamic> json) {
//     return NewOrderItem(
//       order: Order.fromJson(json['order'] ?? {}),
//       pickupDistance: json['pickupDistance'] ?? '',
//       dropDistance: json['dropDistance'] ?? '',
//       pickupTime: json['pickupTime'] ?? '',
//       dropTime: json['dropTime'] ?? '',
//       estimatedEarning: json['estimatedEarning'] ?? '',
//       // billingDetails: BillingDetails.fromJson(json['billingDetails'] ?? {}),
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
//       // 'billingDetails': billingDetails.toJson(),
//     };
//   }
// }

// class StatusTimeline {
//   final String id;
//   final String status;
//   final String message;
//   final String timestamp;

//   StatusTimeline({
//     required this.id,
//     required this.status,
//     required this.message,
//     required this.timestamp,
//   });

//   factory StatusTimeline.fromJson(Map<String, dynamic> json) {
//     return StatusTimeline(
//       id: json['_id'] ?? '',
//       status: json['status'] ?? '',
//       message: json['message'] ?? '',
//       timestamp: json['timestamp'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'status': status,
//       'message': message,
//       'timestamp': timestamp,
//     };
//   }
// }



















// accept_pickup_model.dart
class AcceptPickupResponse {
  final List<AcceptedOrder> acceptedOrders;

  AcceptPickupResponse({required this.acceptedOrders});

  factory AcceptPickupResponse.fromJson(Map<String, dynamic> json) {
    return AcceptPickupResponse(
      acceptedOrders: (json['acceptedOrders'] as List)
          .map((order) => AcceptedOrder.fromJson(order))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'acceptedOrders': acceptedOrders.map((order) => order.toJson()).toList(),
    };
  }
}

class AcceptedOrder {
  final Order order;
  final String formattedPickupDistance;
  final String formattedDropDistance;
  final String pickupTime;
  final String dropTime;
  final BillingDetails billingDetails;
  final String upiId;

  AcceptedOrder({
    required this.order,
    required this.formattedPickupDistance,
    required this.formattedDropDistance,
    required this.pickupTime,
    required this.dropTime,
    required this.billingDetails,
    required this.upiId,
  });

  factory AcceptedOrder.fromJson(Map<String, dynamic> json) {
    return AcceptedOrder(
      order: Order.fromJson(json['order']),
      formattedPickupDistance: json['formattedPickupDistance'] ?? '',
      formattedDropDistance: json['formattedDropDistance'] ?? '',
      pickupTime: json['pickupTime'] ?? '',
      dropTime: json['dropTime'] ?? '',
      billingDetails: BillingDetails.fromJson(json['billingDetails'] ?? {}),
      upiId: json['upiId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order': order.toJson(),
      'formattedPickupDistance': formattedPickupDistance,
      'formattedDropDistance': formattedDropDistance,
      'pickupTime': pickupTime,
      'dropTime': dropTime,
      'billingDetails': billingDetails.toJson(),
      'upiId': upiId,
    };
  }
}

class Order {
  final String id;
  final User userId;
  final DeliveryAddress deliveryAddress;
  final List<OrderItem> orderItems;
  final List<StatusTimeline> statusTimeline;
  final BillingDetails billingDetails;
  final double totalAmount;
  final String notes;
  final String voiceNoteUrl;
  final String paymentMethod;
  final String status;
  final String assignedRider;
  final String assignedRiderStatus;
  final String createdAt;
  final String updatedAt;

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
    required this.billingDetails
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
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      billingDetails: BillingDetails.fromJson(json['billingDetails'] ?? {}),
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
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'billingDetails': billingDetails.toJson(),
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
      type: json['type'] ?? 'Point',
      coordinates: (json['coordinates'] as List<dynamic>? ?? [])
          .map((coord) => (coord as num).toDouble())
          .toList()
          .cast<double>(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'coordinates': coordinates,
    };
  }

  // ✅ Add getter for backward compatibility with 'cordinates'
  List<double> get cordinates => coordinates;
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

  String get fullAddress {
    return '$house, $street, $city, $state - $pincode, $country';
  }
}

// ✅ CRITICAL FIX: Make medicineId nullable
class OrderItem {
  final String id;
  final Medicine? medicineId; // ✅ Now nullable to handle coupon items
  final String name;
  final int quantity;

  OrderItem({
    required this.id,
    this.medicineId, // ✅ Not required anymore
    required this.name,
    required this.quantity,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['_id'] ?? '',
      // ✅ Only parse medicineId if it exists and is not null
      medicineId: json['medicineId'] != null 
          ? Medicine.fromJson(json['medicineId'] as Map<String, dynamic>)
          : null,
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'medicineId': medicineId?.toJson(), // ✅ Safe null check
      'name': name,
      'quantity': quantity,
    };
  }

  // ✅ Helper method to check if this is a coupon/discount item
  bool get isCouponItem => medicineId == null;
}

class Medicine {
  final String id;
  final Pharmacy pharmacyId;
  final String name;
  final List<String> images;
  final double mrp;
  final String description;

  Medicine({
    required this.id,
    required this.pharmacyId,
    required this.name,
    required this.images,
    required this.mrp,
    required this.description,
  });

  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      id: json['_id'] ?? '',
      pharmacyId: Pharmacy.fromJson(json['pharmacyId'] ?? {}),
      name: json['name'] ?? '',
      images: (json['images'] as List? ?? [])
          .map((img) => img.toString())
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

class Pharmacy {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final String?vendorPhone;
  final String? address; // ✅ Make nullable as it might not always be present

  Pharmacy({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.address,
    this.vendorPhone,
  });

  factory Pharmacy.fromJson(Map<String, dynamic> json) {
    return Pharmacy(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      address: json['address'],
      vendorPhone: json['vendorPhone']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      if (address != null) 'address': address,
      'vendorPhone':vendorPhone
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

  NewOrderItem({
    required this.order,
    required this.pickupDistance,
    required this.dropDistance,
    required this.pickupTime,
    required this.dropTime,
    required this.estimatedEarning,
  });

  factory NewOrderItem.fromJson(Map<String, dynamic> json) {
    return NewOrderItem(
      order: Order.fromJson(json['order'] ?? {}),
      pickupDistance: json['pickupDistance'] ?? '',
      dropDistance: json['dropDistance'] ?? '',
      pickupTime: json['pickupTime'] ?? '',
      dropTime: json['dropTime'] ?? '',
      estimatedEarning: json['estimatedEarning'] ?? '',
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
    };
  }
}

class StatusTimeline {
  final String id;
  final String status;
  final String message;
  final String timestamp;

  StatusTimeline({
    required this.id,
    required this.status,
    required this.message,
    required this.timestamp,
  });

  factory StatusTimeline.fromJson(Map<String, dynamic> json) {
    return StatusTimeline(
      id: json['_id'] ?? '',
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      timestamp: json['timestamp'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'status': status,
      'message': message,
      'timestamp': timestamp,
    };
  }
}