import 'dart:async';
import 'package:flutter/material.dart';
import '../models/listing_model.dart';
import '../services/listing_service.dart';

class ListingProvider extends ChangeNotifier {
  final ListingService _listingService = ListingService();

  List<ListingModel> _allListings = [];
  List<ListingModel> _userListings = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';
  String _selectedCategory = 'All';

  StreamSubscription? _allListingsSub;
  StreamSubscription? _userListingsSub;

  List<ListingModel> get allListings => _allListings;
  List<ListingModel> get userListings => _userListings;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  List<ListingModel> get filteredListings {
    List<ListingModel> result = _allListings;

    if (_searchQuery.isNotEmpty) {
      result = result
          .where(
              (l) => l.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    if (_selectedCategory != 'All') {
      result = result.where((l) => l.category == _selectedCategory).toList();
    }

    return result;
  }

  void listenToAllListings() {
    _isLoading = true;
    notifyListeners();

    _allListingsSub?.cancel();
    _allListingsSub = _listingService.getListingsStream().listen(
      (listings) {
        _allListings = listings;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (e) {
        _error = e.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  void listenToUserListings(String userId) {
    _userListingsSub?.cancel();
    _userListingsSub = _listingService.getUserListingsStream(userId).listen(
      (listings) {
        _userListings = listings;
        notifyListeners();
      },
      onError: (e) {
        _error = e.toString();
        notifyListeners();
      },
    );
  }

  Future<void> createListing(ListingModel listing) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _listingService.createListing(listing);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateListing(String id, ListingModel listing) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _listingService.updateListing(id, listing);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteListing(String id) async {
    try {
      await _listingService.deleteListing(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  @override
  void dispose() {
    _allListingsSub?.cancel();
    _userListingsSub?.cancel();
    super.dispose();
  }
}
