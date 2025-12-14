import 'package:flutter/foundation.dart';

class CheckoutViewModel extends ChangeNotifier {
  String _fullName = '';
  String _phoneNumber = '';
  String _address = '';
  String _city = '';
  String _zipCode = '';
  String _selectedPaymentMethod = 'Credit Card';
  bool _isProcessing = false;
  String? _errorMessage;

  String get fullName => _fullName;
  String get phoneNumber => _phoneNumber;
  String get address => _address;
  String get city => _city;
  String get zipCode => _zipCode;
  String get selectedPaymentMethod => _selectedPaymentMethod;
  bool get isProcessing => _isProcessing;
  String? get errorMessage => _errorMessage;

  void setFullName(String value) {
    _fullName = value;
    _errorMessage = null;
    notifyListeners();
  }

  void setPhoneNumber(String value) {
    _phoneNumber = value;
    _errorMessage = null;
    notifyListeners();
  }

  void setAddress(String value) {
    _address = value;
    _errorMessage = null;
    notifyListeners();
  }

  void setCity(String value) {
    _city = value;
    _errorMessage = null;
    notifyListeners();
  }

  void setZipCode(String value) {
    _zipCode = value;
    _errorMessage = null;
    notifyListeners();
  }

  void setPaymentMethod(String value) {
    _selectedPaymentMethod = value;
    notifyListeners();
  }

  bool _validateForm() {
    if (_fullName.isEmpty) {
      _errorMessage = 'Please enter your full name';
      notifyListeners();
      return false;
    }
    if (_phoneNumber.isEmpty) {
      _errorMessage = 'Please enter your phone number';
      notifyListeners();
      return false;
    }
    if (_address.isEmpty) {
      _errorMessage = 'Please enter your address';
      notifyListeners();
      return false;
    }
    if (_city.isEmpty) {
      _errorMessage = 'Please enter your city';
      notifyListeners();
      return false;
    }
    if (_zipCode.isEmpty) {
      _errorMessage = 'Please enter your ZIP code';
      notifyListeners();
      return false;
    }
    return true;
  }

  Future<bool> placeOrder(double totalAmount) async {
    if (!_validateForm()) {
      return false;
    }

    _isProcessing = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Simulate occasional failure for demo
      // In real app, this would be based on actual API response
      _isProcessing = false;
      notifyListeners();

      // Return success
      return true;
    } catch (e) {
      _errorMessage = 'Failed to place order. Please try again.';
      _isProcessing = false;
      notifyListeners();
      return false;
    }
  }

  void reset() {
    _fullName = '';
    _phoneNumber = '';
    _address = '';
    _city = '';
    _zipCode = '';
    _selectedPaymentMethod = 'Credit Card';
    _isProcessing = false;
    _errorMessage = null;
    notifyListeners();
  }
}
