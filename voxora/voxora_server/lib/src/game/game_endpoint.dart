import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class GameEndpoint extends Endpoint {
  /// A round is 30 s; the last audio window can end slightly past it.
  static const maxSeconds = 30.1;

  @override
  bool get requireLogin => true;

  Future<GameScore> saveScore(
    Session session,
    GameMode mode,
    double score,
    double playedSeconds,
  ) async {
    if (!score.isFinite ||
        !playedSeconds.isFinite ||
        playedSeconds < 0 ||
        playedSeconds > maxSeconds ||
        score < 0 ||
        score > playedSeconds + 0.001) {
      throw VoxoraException(message: 'Invalid game score.');
    }
    return GameScore.db.insertRow(
      session,
      GameScore(
        authUserId: session.authenticated!.authUserId,
        mode: mode,
        score: score,
        playedSeconds: playedSeconds,
      ),
    );
  }

  /// Newest first.
  Future<List<GameScore>> getHistory(
    Session session, {
    GameMode? mode,
    int limit = 20,
  }) async {
    if (limit < 1 || limit > 100) {
      throw VoxoraException(message: 'Limit must be from 1 to 100.');
    }
    final userId = session.authenticated!.authUserId;
    return GameScore.db.find(
      session,
      where: (t) {
        final mine = t.authUserId.equals(userId);
        return mode == null ? mine : mine & t.mode.equals(mode);
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: limit,
    );
  }
}
