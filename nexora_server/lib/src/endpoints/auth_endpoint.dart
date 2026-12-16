import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Email/password register + login for the NEXORA MVP.
/// Prefer serverpod_auth modules for production social/email flows.
class AuthEndpoint extends Endpoint {
  static String _hash(String password, String salt) {
    return sha256.convert(utf8.encode('$salt:$password')).toString();
  }

  /// Register: create profile, credentials, empty wallet. Returns AuthResponse.
  Future<AuthResponse> register(
    Session session,
    String email,
    String password,
    String? displayName,
  ) async {
    final normalized = email.toLowerCase().trim();
    if (normalized.isEmpty || !normalized.contains('@')) {
      throw Exception('Invalid email');
    }
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }

    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.email.equals(normalized),
    );
    if (existing != null) {
      throw Exception('Email already registered');
    }

    return await session.db.transaction((txn) async {
      final salt = DateTime.now().toUtc().microsecondsSinceEpoch.toString();
      final passwordHash = _hash(password, salt);
      final now = DateTime.now().toUtc();

      // Provisional profile; userId set to row id after insert
      var profile = await UserProfile.db.insertRow(
        session,
        UserProfile(
          userId: 0,
          displayName: displayName ?? normalized.split('@').first,
          email: normalized,
          createdAt: now,
        ),
        transaction: txn,
      );

      final userId = profile.id!;
      profile = await UserProfile.db.updateRow(
        session,
        profile.copyWith(userId: userId),
        transaction: txn,
      );

      await Credential.db.insertRow(
        session,
        Credential(
          userId: userId,
          email: normalized,
          passwordHash: passwordHash,
          salt: salt,
        ),
        transaction: txn,
      );

      await Wallet.db.insertRow(
        session,
        Wallet(
          userId: userId,
          balanceCents: 0,
          currency: 'USD',
          createdAt: now,
          updatedAt: now,
        ),
        transaction: txn,
      );

      final token = base64Url.encode(
        utf8.encode('$userId:${now.millisecondsSinceEpoch}:$passwordHash'),
      );

      await session.updateAuthenticated(
        AuthenticationInfo(userId, <Scope>{}),
      );

      return AuthResponse(
        userId: userId,
        email: normalized,
        displayName: profile.displayName,
        token: token,
      );
    });
  }

  /// Login and attach AuthenticationInfo to the session.
  Future<AuthResponse> login(
    Session session,
    String email,
    String password,
  ) async {
    final normalized = email.toLowerCase().trim();

    final cred = await Credential.db.findFirstRow(
      session,
      where: (t) => t.email.equals(normalized),
    );
    if (cred == null) {
      throw Exception('Invalid credentials');
    }

    final computed = _hash(password, cred.salt);
    if (computed != cred.passwordHash) {
      throw Exception('Invalid credentials');
    }

    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(cred.userId),
    );

    final now = DateTime.now().toUtc();
    final token = base64Url.encode(
      utf8.encode(
        '${cred.userId}:${now.millisecondsSinceEpoch}:${cred.passwordHash}',
      ),
    );

    await session.updateAuthenticated(
      AuthenticationInfo(cred.userId, <Scope>{}),
    );

    return AuthResponse(
      userId: cred.userId,
      email: normalized,
      displayName: profile?.displayName,
      token: token,
    );
  }
}
