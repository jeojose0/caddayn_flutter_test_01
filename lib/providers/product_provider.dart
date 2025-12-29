import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Product> _products = [];
  bool _isLoadingList = false;
  bool _hasListError = false;
  String _listErrorMessage = '';

  Product? _selectedProduct;
  bool _isLoadingDetail = false;
  bool _hasDetailError = false;
  String _detailErrorMessage = '';

  List<Product> get products => _products;
  bool get isLoadingList => _isLoadingList;
  bool get hasListError => _hasListError;
  String get listErrorMessage => _listErrorMessage;

  Product? get selectedProduct => _selectedProduct;
  bool get isLoadingDetail => _isLoadingDetail;
  bool get hasDetailError => _hasDetailError;
  String get detailErrorMessage => _detailErrorMessage;

  Future<void> fetchProducts() async {
    _isLoadingList = true;
    _hasListError = false;
    _listErrorMessage = '';
    notifyListeners();

    try {
      _products = await _apiService.fetchProducts();
      _isLoadingList = false;
      notifyListeners();
    } catch (e) {
      _isLoadingList = false;
      _hasListError = true;
      _listErrorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> fetchProductById(int id) async {
    _isLoadingDetail = true;
    _hasDetailError = false;
    _detailErrorMessage = '';
    _selectedProduct = null;
    notifyListeners();

    try {
      _selectedProduct = await _apiService.fetchProductById(id);
      _isLoadingDetail = false;
      notifyListeners();
    } catch (e) {
      _isLoadingDetail = false;
      _hasDetailError = true;
      _detailErrorMessage = e.toString();
      notifyListeners();
    }
  }

  void clearSelectedProduct() {
    _selectedProduct = null;
    _hasDetailError = false;
    _detailErrorMessage = '';
    notifyListeners();
  }
}
