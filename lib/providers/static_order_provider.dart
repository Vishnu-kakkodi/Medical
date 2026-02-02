import 'package:flutter/material.dart';
import 'package:medical_delivery_app/models/order_model.dart';

class StaticOrderProvider extends ChangeNotifier {
  /// Toggle this when backend is ready
  final bool enableStaticOrder = true;

  NewOrderItem? _staticOrder;

  StaticOrderProvider() {
    if (enableStaticOrder) {
      _staticOrder = _createStaticOrder();
    }
  }

  /// Expose as list so it behaves like NewOrderProvider
  List<NewOrderItem> get pendingOrders {
    if (_staticOrder == null) return [];
    return [_staticOrder!];
  }

  bool get hasOrder => _staticOrder != null;

  /// Clear static order after accept/reject if needed
  void clear() {
    _staticOrder = null;
    notifyListeners();
  }

  /// ======================================================
  /// STATIC ORDER CREATION
  /// ======================================================
  NewOrderItem _createStaticOrder() {
    return NewOrderItem(
      order: Order(
        id: 'static_order_001',
        orderId: 'TEST-ORDER-001',

        // ================= USER =================
        userId: User(
          id: 'user_001',
          name: 'Test User',
          mobile: '9999999999',
          location: Location(
            type: 'Point',
            coordinates: [76.2673, 9.9312],
          ),
        ),

        // ================= DELIVERY ADDRESS =================
        deliveryAddress: DeliveryAddress(
          house: '123',
          street: 'MG Road',
          city: 'Kochi',
          state: 'Kerala',
          pincode: '682001',
          country: 'India',
        ),

        // ================= ORDER ITEMS (3 PHARMACIES) =================
        orderItems: [
          // ---------- ITEM 1 ----------
          OrderItem(
            id: 'item_1',
            name: 'Paracetamol',
            description: '500mg Tablet',
            quantity: 2,
            price: 100,
            images: [],
            medicineId: MedicineDetails(
              id: 'med_1',
              name: 'Paracetamol',
              description: 'Pain relief',
              mrp: 120,
              images: [],
              pharmacyId: PharmacyDetails(
                id: 'pharmacy_1',
                name: 'City Medicals',
                latitude: 9.935,
                longitude: 76.270,
                address: 'MG Road, Kochi',
              ),
            ),
          ),

          // ---------- ITEM 2 ----------
          OrderItem(
            id: 'item_2',
            name: 'Azithromycin',
            description: '250mg Tablet',
            quantity: 1,
            price: 120,
            images: [],
            medicineId: MedicineDetails(
              id: 'med_2',
              name: 'Azithromycin',
              description: 'Antibiotic',
              mrp: 150,
              images: [],
              pharmacyId: PharmacyDetails(
                id: 'pharmacy_2',
                name: 'Health Plus Pharmacy',
                latitude: 9.928,
                longitude: 76.255,
                address: 'Kaloor, Kochi',
              ),
            ),
          ),

          // ---------- ITEM 3 ----------
          OrderItem(
            id: 'item_3',
            name: 'Cetirizine',
            description: '10mg Tablet',
            quantity: 3,
            price: 90,
            images: [],
            medicineId: MedicineDetails(
              id: 'med_3',
              name: 'Cetirizine',
              description: 'Allergy relief',
              mrp: 120,
              images: [],
              pharmacyId: PharmacyDetails(
                id: 'pharmacy_3',
                name: 'Care & Cure Medicals',
                latitude: 9.945,
                longitude: 76.280,
                address: 'Palarivattom, Kochi',
              ),
            ),
          ),
        ],

        // ================= PHARMACY RESPONSES =================
        pharmacyResponses: [
          PharmacyResponse(
            id: 'resp_1',
            status: 'accepted',
            respondedAt: DateTime.now(),
            pharmacyId: PharmacyDetails(
              id: 'pharmacy_1',
              name: 'City Medicals',
              latitude: 9.935,
              longitude: 76.270,
              address: 'MG Road, Kochi',
            ),
          ),
          PharmacyResponse(
            id: 'resp_2',
            status: 'accepted',
            respondedAt: DateTime.now(),
            pharmacyId: PharmacyDetails(
              id: 'pharmacy_2',
              name: 'Health Plus Pharmacy',
              latitude: 9.928,
              longitude: 76.255,
              address: 'Kaloor, Kochi',
            ),
          ),
          PharmacyResponse(
            id: 'resp_3',
            status: 'accepted',
            respondedAt: DateTime.now(),
            pharmacyId: PharmacyDetails(
              id: 'pharmacy_3',
              name: 'Care & Cure Medicals',
              latitude: 9.945,
              longitude: 76.280,
              address: 'Palarivattom, Kochi',
            ),
          ),
        ],

        // ================= STATUS =================
        statusTimeline: [],
        totalAmount: 310,
        notes: 'Static test order with 3 pharmacies',
        voiceNoteUrl: '',
        paymentMethod: 'COD',
        status: 'accepted',
        assignedRider: 'rider_001',
        assignedRiderStatus: 'assigned',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),

      // ================= RIDER SIDE DATA =================
      pickupDistance: '2.5 km',
      dropDistance: '4.2 km',
      pickupTime: '15 mins',
      dropTime: '25 mins',
      estimatedEarning: '₹60',

      billingDetails: BillingDetails(
        totalItems: 6,
        subTotal: '₹310',
        platformFee: '₹10',
        deliveryCharge: '₹30',
        totalPaid: '₹350',
      ),
    );
  }
}
