import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/home/models/delivery_location.dart';

class UserSession extends ChangeNotifier {
  UserSession._();

  static final UserSession instance = UserSession._();

  String name = '';
  String phone = '';
  String email = '';
  DeliveryLocation? location;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      name = prefs.getString('user.name') ?? '';
      phone = prefs.getString('user.phone') ?? '';
      email = prefs.getString('user.email') ?? '';
      final area = prefs.getString('user.area');
      if (area != null) {
        location = DeliveryLocation(
          cityArea: area,
          street: prefs.getString('user.street') ?? '',
          details: prefs.getString('user.details') ?? '',
        );
      }
      notifyListeners();
    } catch (_) {}
  }

  void update({
    String? name,
    String? phone,
    String? email,
    DeliveryLocation? location,
  }) {
    this.name = name ?? this.name;
    this.phone = phone ?? this.phone;
    this.email = email ?? this.email;
    this.location = location ?? this.location;
    notifyListeners();
    _save();
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user.name', name);
      await prefs.setString('user.phone', phone);
      await prefs.setString('user.email', email);
      final saved = location;
      if (saved != null) {
        await prefs.setString('user.area', saved.cityArea);
        await prefs.setString('user.street', saved.street);
        await prefs.setString('user.details', saved.details);
      }
    } catch (_) {}
  }
}
