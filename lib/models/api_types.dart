enum Gender { male, female }

extension GenderValue on Gender {
  String toApiValue() => this == Gender.male ? 'MALE' : 'FEMALE';
}

class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
      };
}

class RegisterRequest {
  final String name;
  final String email;
  final String password;
  final Gender gender;

  RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
    required this.gender,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'password': password,
        'gender': gender.toApiValue(),
      };
}

class VerifyOtpRequest {
  final String email;
  final String otp;

  VerifyOtpRequest({required this.email, required this.otp});

  Map<String, dynamic> toJson() => {
        'email': email,
        'otp': otp,
      };
}

class ResetPasswordRequest {
  final String email;
  final String otp;
  final String newPassword;

  ResetPasswordRequest({
    required this.email,
    required this.otp,
    required this.newPassword,
  });

  Map<String, dynamic> toJson() => {
        'email': email,
        'otp': otp,
        'newPassword': newPassword,
      };
}

class RefreshTokenRequest {
  final String token;

  RefreshTokenRequest({required this.token});

  Map<String, dynamic> toJson() => {
        'token': token,
      };
}

class ResendOtpRequest {
  final String email;
  final bool? mobile;

  ResendOtpRequest({required this.email, this.mobile});

  Map<String, dynamic> toJson() => {
        'email': email,
        if (mobile != null) 'mobile': mobile,
      };
}

class Tokens {
  final String accessToken;
  final String refreshToken;

  Tokens({required this.accessToken, required this.refreshToken});

  factory Tokens.fromJson(Map<String, dynamic> json) {
    return Tokens(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'accessToken': accessToken,
        'refreshToken': refreshToken,
      };
}

class LoginApiResponse {
  final String accessToken;
  final String refreshToken;

  LoginApiResponse({required this.accessToken, required this.refreshToken});

  factory LoginApiResponse.fromJson(Map<String, dynamic> json) {
    return LoginApiResponse(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );
  }

  Tokens toTokens() {
    return Tokens(accessToken: accessToken, refreshToken: refreshToken);
  }
}
