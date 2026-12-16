/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Returned by register and login (not a table)
abstract class AuthResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuthResponse._({
    required this.userId,
    required this.email,
    this.displayName,
    required this.token,
  });

  factory AuthResponse({
    required int userId,
    required String email,
    String? displayName,
    required String token,
  }) = _AuthResponseImpl;

  factory AuthResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthResponse(
      userId: jsonSerialization['userId'] as int,
      email: jsonSerialization['email'] as String,
      displayName: jsonSerialization['displayName'] as String?,
      token: jsonSerialization['token'] as String,
    );
  }

  int userId;

  String email;

  String? displayName;

  String token;

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuthResponse copyWith({
    int? userId,
    String? email,
    String? displayName,
    String? token,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuthResponse',
      'userId': userId,
      'email': email,
      if (displayName != null) 'displayName': displayName,
      'token': token,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuthResponse',
      'userId': userId,
      'email': email,
      if (displayName != null) 'displayName': displayName,
      'token': token,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuthResponseImpl extends AuthResponse {
  _AuthResponseImpl({
    required int userId,
    required String email,
    String? displayName,
    required String token,
  }) : super._(
         userId: userId,
         email: email,
         displayName: displayName,
         token: token,
       );

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuthResponse copyWith({
    int? userId,
    String? email,
    Object? displayName = _Undefined,
    String? token,
  }) {
    return AuthResponse(
      userId: userId ?? this.userId,
      email: email ?? this.email,
      displayName: displayName is String? ? displayName : this.displayName,
      token: token ?? this.token,
    );
  }
}
