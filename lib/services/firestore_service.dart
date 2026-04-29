import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/cart_provider.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get _user => _auth.currentUser;

  // ─── ORDERS ──────────────────────────────────────────────────────────────

  /// Save Cart as an order to Firestore
  Future<void> placeOrder(List<CartItem> items, double totalAmount) async {
    if (_user == null) throw Exception("User not logged in");
    await _db.collection('users').doc(_user!.uid).collection('orders').add({
      'items': items
          .map(
            (e) => {
              'productId': e.product.id,
              'name': e.product.name,
              'price': e.product.price,
              'quantity': e.quantity,
            },
          )
          .toList(),
      'totalAmount': totalAmount,
      'createdAt': FieldValue.serverTimestamp(),
      'status': 'Processing',
    });
  }

  /// Stream total order count (real-time)
  Stream<int> getOrdersCount() {
    if (_user == null) return Stream.value(0);
    return _db
        .collection('users')
        .doc(_user!.uid)
        .collection('orders')
        .snapshots()
        .map((s) => s.docs.length);
  }

  /// Stream all orders (real-time)
  Stream<List<Map<String, dynamic>>> getOrders() {
    if (_user == null) return Stream.value([]);
    return _db
        .collection('users')
        .doc(_user!.uid)
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => {...d.data(), 'id': d.id}).toList());
  }

  // ─── WISHLIST ─────────────────────────────────────────────────────────────

  /// Toggle a product in the wishlist (add or remove)
  Future<void> toggleWishlist(
    String productId,
    String productName,
    double price,
    String imageAsset,
  ) async {
    if (_user == null) throw Exception("User not logged in");
    final ref = _db
        .collection('users')
        .doc(_user!.uid)
        .collection('wishlist')
        .doc(productId);
    final doc = await ref.get();
    if (doc.exists) {
      await ref.delete();
    } else {
      await ref.set({
        'productId': productId,
        'name': productName,
        'price': price,
        'imageAsset': imageAsset,
        'addedAt': FieldValue.serverTimestamp(),
      });
    }
  }

  /// Stream whether a product is wishlisted (real-time)
  Stream<bool> isWishlisted(String productId) {
    if (_user == null) return Stream.value(false);
    return _db
        .collection('users')
        .doc(_user!.uid)
        .collection('wishlist')
        .doc(productId)
        .snapshots()
        .map((d) => d.exists);
  }

  /// Stream wishlist count (real-time)
  Stream<int> getWishlistCount() {
    if (_user == null) return Stream.value(0);
    return _db
        .collection('users')
        .doc(_user!.uid)
        .collection('wishlist')
        .snapshots()
        .map((s) => s.docs.length);
  }

  /// Stream all wishlist items (real-time)
  Stream<List<Map<String, dynamic>>> getWishlistItems() {
    if (_user == null) return Stream.value([]);
    return _db
        .collection('users')
        .doc(_user!.uid)
        .collection('wishlist')
        .orderBy('addedAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => d.data()).toList());
  }

  // ─── USER PROFILE ─────────────────────────────────────────────────────────

  /// Save or update user profile info
  Future<void> saveUserProfile({String? displayName, String? phone}) async {
    if (_user == null) return;
    await _db.collection('users').doc(_user!.uid).set({
      'email': _user!.email,
      'displayName': displayName ?? _user!.email?.split('@')[0],
      'phone': phone ?? '',
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  /// Stream user profile data (real-time)
  Stream<Map<String, dynamic>?> getUserProfile() {
    if (_user == null) return Stream.value(null);
    return _db
        .collection('users')
        .doc(_user!.uid)
        .snapshots()
        .map((d) => d.data());
  }
}
