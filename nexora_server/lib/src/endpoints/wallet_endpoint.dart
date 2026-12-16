import 'package:serverpod/serverpod.dart' hide Transaction;
import '../generated/protocol.dart';

/// Wallet ops: create, demo top-up, atomic transfer, history.
/// Balance changes always run inside session.db.transaction.
class WalletEndpoint extends Endpoint {
  int _requireUserId(Session session) {
    final auth = session.authenticated;
    if (auth == null) {
      throw Exception('Authentication required');
    }
    final userId = int.tryParse(auth.userIdentifier);
    if (userId == null) {
      throw Exception('Invalid authenticated user identifier');
    }
    return userId;
  }

  /// Idempotent wallet create for the signed-in user.
  Future<Wallet> createWallet(Session session) async {
    final userId = _requireUserId(session);

    final existing = await Wallet.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (existing != null) return existing;

    final now = DateTime.now().toUtc();
    return await Wallet.db.insertRow(
      session,
      Wallet(
        userId: userId,
        balanceCents: 0,
        currency: 'USD',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Demo top-up (testing only). Amount in cents, max 1_000_000.
  Future<Wallet> demoTopUp(Session session, int amountCents) async {
    if (amountCents <= 0 || amountCents > 1000000) {
      throw Exception('Invalid amount');
    }
    final userId = _requireUserId(session);

    return await session.db.transaction((txn) async {
      var wallet = await Wallet.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(userId),
        transaction: txn,
      );
      if (wallet == null) {
        final now = DateTime.now().toUtc();
        wallet = await Wallet.db.insertRow(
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
      }

      final now = DateTime.now().toUtc();
      final updated = await Wallet.db.updateRow(
        session,
        wallet.copyWith(
          balanceCents: wallet.balanceCents + amountCents,
          updatedAt: now,
        ),
        transaction: txn,
      );

      await Transaction.db.insertRow(
        session,
        Transaction(
          fromWalletId: null,
          toWalletId: updated.id!,
          amountCents: amountCents,
          type: 'topup',
          description: 'Demo top-up',
          createdAt: now,
          status: 'completed',
        ),
        transaction: txn,
      );

      return updated;
    });
  }

  /// Atomic transfer by recipient email.
  Future<Transaction> transfer(
    Session session,
    String toEmail,
    int amountCents,
    String? description,
  ) async {
    if (amountCents <= 0) {
      throw Exception('Amount must be positive');
    }
    final fromUserId = _requireUserId(session);
    final normalizedTo = toEmail.toLowerCase().trim();

    return await session.db.transaction((txn) async {
      final fromWallet = await Wallet.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(fromUserId),
        transaction: txn,
      );
      if (fromWallet == null) {
        throw Exception('Sender has no wallet');
      }
      if (fromWallet.balanceCents < amountCents) {
        throw Exception('Insufficient balance');
      }

      final toProfile = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.email.equals(normalizedTo),
        transaction: txn,
      );
      if (toProfile == null) {
        throw Exception('Recipient not found');
      }
      if (toProfile.userId == fromUserId) {
        throw Exception('Cannot transfer to yourself');
      }

      var toWallet = await Wallet.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(toProfile.userId),
        transaction: txn,
      );
      if (toWallet == null) {
        final now = DateTime.now().toUtc();
        toWallet = await Wallet.db.insertRow(
          session,
          Wallet(
            userId: toProfile.userId,
            balanceCents: 0,
            currency: 'USD',
            createdAt: now,
            updatedAt: now,
          ),
          transaction: txn,
        );
      }

      final now = DateTime.now().toUtc();

      await Wallet.db.updateRow(
        session,
        fromWallet.copyWith(
          balanceCents: fromWallet.balanceCents - amountCents,
          updatedAt: now,
        ),
        transaction: txn,
      );

      await Wallet.db.updateRow(
        session,
        toWallet.copyWith(
          balanceCents: toWallet.balanceCents + amountCents,
          updatedAt: now,
        ),
        transaction: txn,
      );

      return await Transaction.db.insertRow(
        session,
        Transaction(
          fromWalletId: fromWallet.id,
          toWalletId: toWallet.id!,
          amountCents: amountCents,
          type: 'transfer',
          description: description ?? 'Transfer to $normalizedTo',
          createdAt: now,
          status: 'completed',
        ),
        transaction: txn,
      );
    });
  }

  /// Current user's wallet, or null if missing.
  Future<Wallet?> getMyWallet(Session session) async {
    final userId = _requireUserId(session);
    return await Wallet.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
  }

  /// History (sent + received), newest first.
  Future<List<Transaction>> getHistory(Session session, {int limit = 50}) async {
    final userId = _requireUserId(session);
    final wallet = await Wallet.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (wallet?.id == null) return [];

    final wid = wallet!.id!;
    final sent = await Transaction.db.find(
      session,
      where: (t) => t.fromWalletId.equals(wid),
      orderBy: (t) => t.createdAt.desc(),
      limit: limit,
    );
    final received = await Transaction.db.find(
      session,
      where: (t) => t.toWalletId.equals(wid),
      orderBy: (t) => t.createdAt.desc(),
      limit: limit,
    );

    final all = [...sent, ...received]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return all.take(limit).toList();
  }
}
