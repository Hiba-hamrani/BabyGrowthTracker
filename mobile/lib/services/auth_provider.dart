import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'api_service.dart';
import 'database_helper.dart';

// Auth State
class AuthState {
  final bool isLoading;
  final bool isLoggedIn;
  final String? token;
  final String? userName;
  final String? userEmail;
  final String? errorMessage;

  const AuthState({
    this.isLoading = true,
    this.isLoggedIn = false,
    this.token,
    this.userName,
    this.userEmail,
    this.errorMessage,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isLoggedIn,
    String? token,
    String? userName,
    String? userEmail,
    String? errorMessage,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      token: token ?? this.token,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      errorMessage: errorMessage,
    );
  }
}

// API Service Provider
final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

// Auth Notifier using Riverpod 3.0 syntax
class AuthNotifier extends Notifier<AuthState> {
  static const String _tokenKey = 'auth_token';
  static const String _userNameKey = 'user_name';
  static const String _userEmailKey = 'user_email';

  @override
  AuthState build() {
    // Load saved token on initialization
    _loadSavedToken();
    return const AuthState(isLoading: true);
  }

  Future<void> _loadSavedToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenKey);
    final userName = prefs.getString(_userNameKey);
    final userEmail = prefs.getString(_userEmailKey);
    
    if (token != null) {
      ref.read(apiServiceProvider).setToken(token);
      state = AuthState(
        isLoading: false, 
        isLoggedIn: true, 
        token: token, 
        userName: userName,
        userEmail: userEmail
      );
    } else {
      state = const AuthState(isLoading: false, isLoggedIn: false);
    }
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      final apiService = ref.read(apiServiceProvider);
      final result = await apiService.login(email, password);
      if (result != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_tokenKey, result);
        apiService.setToken(result);
        
        // Fetch user details to get name and confirm email
        String name = '';
        String userEmail = email;
        try {
          final userInfo = await apiService.getUser();
          if (userInfo != null) {
            name = userInfo['name'] ?? '';
            userEmail = userInfo['email'] ?? email;
            await prefs.setString(_userNameKey, name);
            await prefs.setString(_userEmailKey, userEmail);
          }
        } catch (_) {
          // Ignore error on fetching user info, proceed with login
        }

        state = AuthState(
          isLoading: false, 
          isLoggedIn: true, 
          token: result, 
          userName: name.isNotEmpty ? name : null,
          userEmail: userEmail
        );
        return true;
      } else {
        state = state.copyWith(isLoading: false, errorMessage: 'login_invalid');
        return false;
      }
    } catch (e) {
      String msg = 'conn_error';
      if (e.toString().contains('401')) msg = 'login_invalid';
      state = state.copyWith(isLoading: false, errorMessage: msg);
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      final apiService = ref.read(apiServiceProvider);
      final result = await apiService.register(name, email, password);
      if (result != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_tokenKey, result);
        await prefs.setString(_userNameKey, name);
        await prefs.setString(_userEmailKey, email);
        
        apiService.setToken(result);
        state = AuthState(
          isLoading: false, 
          isLoggedIn: true, 
          token: result, 
          userName: name,
          userEmail: email
        );
        return true;
      } else {
        state = state.copyWith(isLoading: false, errorMessage: 'reg_error');
        return false;
      }
    } catch (e) {
      print('Registration error: $e'); // Debug log
      String msg = 'conn_error';
      if (e.toString().contains('422')) msg = 'email_taken';
      state = state.copyWith(isLoading: false, errorMessage: msg);
      return false;
    }
  }

  Future<void> clearError() async {
    state = state.copyWith(errorMessage: null);
  }

  Future<void> logout() async {
    // Clear local database
    await ref.read(databaseProvider).clearAllData();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userNameKey);
    await prefs.remove(_userEmailKey);
    state = const AuthState(isLoading: false, isLoggedIn: false);
  }

  Future<bool> updateProfile(String name) async {
    final success = await ref.read(apiServiceProvider).updateProfile(name);
    if (success) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userNameKey, name);
      state = state.copyWith(userName: name);
    }
    return success;
  }

  Future<String?> updatePassword(String current, String newPass, String confirm) async {
    return ref.read(apiServiceProvider).updatePassword(current, newPass, confirm);
  }
}

// Auth Provider using NotifierProvider (Riverpod 3.0)
final authProvider = NotifierProvider<AuthNotifier, AuthState>(() {
  return AuthNotifier();
});

final languageProvider = NotifierProvider<LanguageNotifier, String>(() {
  return LanguageNotifier();
});

class LanguageNotifier extends Notifier<String> {
  @override
  String build() {
    return 'Français';
  }

  void setLanguage(String value) {
    state = value;
  }
}
