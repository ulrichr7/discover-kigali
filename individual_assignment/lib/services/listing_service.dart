import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/listing_model.dart';

class ListingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _listingsRef => _firestore.collection('listings');

  // Create a new listing
  Future<void> createListing(ListingModel listing) async {
    await _listingsRef.add(listing.toMap());
  }

  // Get all listings as a real-time stream
  Stream<List<ListingModel>> getListingsStream() {
    return _listingsRef.orderBy('timestamp', descending: true).snapshots().map(
        (snapshot) => snapshot.docs
            .map((doc) => ListingModel.fromFirestore(doc))
            .toList());
  }

  // Get listings by the current user
  Stream<List<ListingModel>> getUserListingsStream(String userId) {
    return _listingsRef
        .where('createdBy', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ListingModel.fromFirestore(doc))
            .toList());
  }

  // Update a listing
  Future<void> updateListing(String id, ListingModel listing) async {
    await _listingsRef.doc(id).update(listing.toMap());
  }

  // Delete a listing
  Future<void> deleteListing(String id) async {
    await _listingsRef.doc(id).delete();
  }
}
