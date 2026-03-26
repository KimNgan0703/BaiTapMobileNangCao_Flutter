import '../models/api_types.dart';
import 'api_service.dart';

class AuthService {
  AuthService({ApiService? apiService}) : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  static const _authEndpoints = {
    'login': '/auth/login',
    'register': '/auth/register',
    'logout': '/auth/logout',
    'refresh': '/auth/refresh-token',
    'verifyOtp': '/auth/verify-otp',
    'sendOtp': '/auth/send-otp',
    'forgotPasswordInit': '/auth/forgot-password',
    'resetPassword': '/auth/reset-password',
    'sendChangePasswordOtp': '/auth/send-change-password-otp',
    'changePassword': '/auth/change-password',
    'sendChangeEmailOtp': '/auth/send-change-email-otp',
    'changeEmail': '/auth/change-email',
  };

  Future<LoginApiResponse> login(LoginRequest credentials) async {
    final response = await _apiService.post(
      _authEndpoints['login']!,
      credentials.toJson(),
    );
    return LoginApiResponse.fromJson(_extractDataMap(response));
  }

  Future<LoginApiResponse?> register(RegisterRequest userData) async {
    final response = await _apiService.post(
      _authEndpoints['register']!,
      userData.toJson(),
    );

    final data = response['data'];
    if (data == null) {
      return null;
    }

    if (data is! Map<String, dynamic>) {
      throw ApiException('Du lieu register khong hop le');
    }

    return LoginApiResponse.fromJson(data);
  }

  Future<LoginApiResponse> verifyOtp(VerifyOtpRequest data) async {
    final response = await _apiService.post(
      _authEndpoints['verifyOtp']!,
      data.toJson(),
    );
    return LoginApiResponse.fromJson(_extractDataMap(response));
  }

  Future<void> sendOtp(ResendOtpRequest data) async {
    await _apiService.post(_authEndpoints['sendOtp']!, data.toJson());
  }

  Future<void> forgotPasswordInit(String email) async {
    await _apiService.post(_authEndpoints['forgotPasswordInit']!, {
      'email': email,
    });
  }

  Future<void> resetPassword(ResetPasswordRequest data) async {
    await _apiService.post(_authEndpoints['resetPassword']!, data.toJson());
  }

  Future<Tokens> refreshToken(RefreshTokenRequest data) async {
    final response = await _apiService.post(
      _authEndpoints['refresh']!,
      data.toJson(),
    );
    return Tokens.fromJson(_extractDataMap(response));
  }

  Map<String, dynamic> _extractDataMap(Map<String, dynamic> response) {
    final data = response['data'];
    if (data is! Map<String, dynamic>) {
      throw ApiException('Phan data khong dung dinh dang');
    }
    return data;
  }
}
