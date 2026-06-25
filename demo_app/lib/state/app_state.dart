import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A single tracked action a member takes inside the app.
/// This is the seed of the "church tracks its members" feature — and the data
/// the pastor's admin dashboard reads.
class ActivityEntry {
  final String pillar; // e.g. "Grocery Store", "Personal Finance"
  final String title; // e.g. "Applied for PLATINUM plan"
  final String? detail; // optional secondary line
  final String member; // who did it
  final DateTime time;

  const ActivityEntry({
    required this.pillar,
    required this.title,
    this.detail,
    required this.member,
    required this.time,
  });

  Map<String, dynamic> toJson() => {
        'pillar': pillar,
        'title': title,
        'detail': detail,
        'member': member,
        'time': time.toIso8601String(),
      };

  factory ActivityEntry.fromJson(Map<String, dynamic> j) => ActivityEntry(
        pillar: j['pillar'] as String,
        title: j['title'] as String,
        detail: j['detail'] as String?,
        member: (j['member'] as String?) ?? 'Member',
        time: DateTime.tryParse(j['time'] as String? ?? '') ?? DateTime.now(),
      );
}

/// App-wide demo state. Member identity + activity persist to the device;
/// the pastor's admin session does NOT persist (re-enter password each launch).
class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  static const String _kMemberName = 'member_name';
  static const String _kActivity = 'activity_log';

  // ---- Pastor admin credentials (demo: baked in; real apps need server auth) ----
  static const String adminEmail = 'pastor@archofgod.org';
  static const String adminPassword = 'Archleader';

  /// True only while the pastor is in the admin session. Never persisted.
  bool isAdmin = false;

  // ---- Member identity (set at sign-in, persisted) ----
  String memberName = '';
  final String churchName = 'Arch of God Ministries';
  final int churchMembers = 500;
  bool get isSignedIn => memberName.trim().isNotEmpty;

  /// Restores the signed-in member and activity log from device storage.
  /// Called once at startup before the UI builds.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    memberName = prefs.getString(_kMemberName) ?? '';
    final raw = prefs.getString(_kActivity);
    if (raw != null && raw.isNotEmpty) {
      try {
        final list = (jsonDecode(raw) as List)
            .map((e) => ActivityEntry.fromJson(e as Map<String, dynamic>))
            .toList();
        _activity
          ..clear()
          ..addAll(list);
      } catch (_) {
        // ignore corrupt cache
      }
    }
  }

  Future<void> signIn(String name) async {
    memberName = name.trim();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kMemberName, memberName);
  }

  /// Signs the member out. The activity record is kept — the church retains it.
  Future<void> signOut() async {
    memberName = '';
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kMemberName);
  }

  /// Validates the pastor's unique credentials. Returns true on success.
  bool loginAdmin(String email, String password) {
    final ok = email.trim().toLowerCase() == adminEmail &&
        password == adminPassword;
    if (ok) {
      isAdmin = true;
      notifyListeners();
    }
    return ok;
  }

  void logoutAdmin() {
    isAdmin = false;
    notifyListeners();
  }

  // ---- Activity log (live tracking, persisted) ----
  final List<ActivityEntry> _activity = [];
  List<ActivityEntry> get activity => List.unmodifiable(_activity.reversed);
  int get activityCount => _activity.length;

  /// Number of recorded actions for a given pillar (used by the admin dashboard).
  int activityCountFor(String pillar) =>
      _activity.where((a) => a.pillar == pillar).length;

  Future<void> track(String pillar, String title, {String? detail}) async {
    _activity.add(ActivityEntry(
      pillar: pillar,
      title: title,
      detail: detail,
      member: memberName.isEmpty ? 'Member' : memberName,
      time: DateTime.now(),
    ));
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _kActivity,
      jsonEncode(_activity.map((e) => e.toJson()).toList()),
    );
  }
}
