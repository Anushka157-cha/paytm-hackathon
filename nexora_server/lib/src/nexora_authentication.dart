import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import 'generated/protocol.dart';

const _tokenLifetime = Duration(days: 7);
const _allowedClockSkew = Duration(minutes: 5);

String createNexoraAuthToken(Session session, int userId) {
  final payload = base64Url.encode(
    utf8.encode(
      '$userId:${DateTime.now().toUtc().millisecondsSinceEpoch}',
    ),
  );
  final signature = Hmac(
    sha256,
    utf8.encode(_serviceSecret(session)),
  ).convert(utf8.encode(payload));
  return '$payload.$signature';
}

Future<AuthenticationInfo?> nexoraAuthenticationHandler(
  Session session,
  String token,
) async {
  if (token.isEmpty) return null;

  final parts = token.split('.');
  if (parts.length != 2) return null;

  final expectedSignature = Hmac(
    sha256,
    utf8.encode(_serviceSecret(session)),
  ).convert(utf8.encode(parts[0])).toString();
  if (!_constantTimeEquals(parts[1], expectedSignature)) return null;

  final String claims;
  try {
    claims = utf8.decode(base64Url.decode(base64Url.normalize(parts[0])));
  } on FormatException {
    return null;
  }

  final values = claims.split(':');
  if (values.length != 2) return null;

  final userId = int.tryParse(values[0]);
  final issuedAt = int.tryParse(values[1]);
  if (userId == null || userId <= 0 || issuedAt == null) return null;

  final now = DateTime.now().toUtc().millisecondsSinceEpoch;
  if (issuedAt > now + _allowedClockSkew.inMilliseconds ||
      now - issuedAt > _tokenLifetime.inMilliseconds) {
    return null;
  }

  final credential = await Credential.db.findFirstRow(
    session,
    where: (t) => t.userId.equals(userId),
  );
  if (credential == null) return null;

  return AuthenticationInfo(
    '$userId',
    <Scope>{},
    authId: parts[0],
  );
}

String _serviceSecret(Session session) {
  final secret = session.server.serverpod.config.serviceSecret;
  if (secret == null || secret.isEmpty) {
    throw StateError('Serverpod serviceSecret must be configured.');
  }
  return secret;
}

bool _constantTimeEquals(String left, String right) {
  if (left.length != right.length) return false;
  var difference = 0;
  for (var i = 0; i < left.length; i++) {
    difference |= left.codeUnitAt(i) ^ right.codeUnitAt(i);
  }
  return difference == 0;
}
