import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class LearnEndpoint extends Endpoint {
  /// Seconds needed to complete each lesson. Keep in step with the app.
  static const goals = {
    LessonKey.matchPitch: 5.0,
    LessonKey.steadyTone: 5.0,
    LessonKey.breathControl: 8.0,
  };

  @override
  bool get requireLogin => true;

  Future<PracticeAttempt> saveAttempt(
    Session session,
    LessonKey lessonKey,
    double durationSeconds,
  ) async {
    final goal = goals[lessonKey]!;
    // The app counts in 0.064 s steps, so it can end slightly past the goal.
    if (!durationSeconds.isFinite ||
        durationSeconds < 0 ||
        durationSeconds > goal + 0.1) {
      throw VoxoraException(message: 'Invalid practice duration.');
    }
    return PracticeAttempt.db.insertRow(
      session,
      PracticeAttempt(
        authUserId: session.authenticated!.authUserId,
        lessonKey: lessonKey,
        durationSeconds: durationSeconds,
        completed: durationSeconds >= goal,
      ),
    );
  }

  Future<LearnProgress> getProgress(Session session) async {
    final userId = session.authenticated!.authUserId;
    final done = <LessonKey>[];
    for (final key in LessonKey.values) {
      final count = await PracticeAttempt.db.count(
        session,
        where: (t) =>
            t.authUserId.equals(userId) &
            t.lessonKey.equals(key) &
            t.completed.equals(true),
      );
      if (count > 0) done.add(key);
    }
    return LearnProgress(
      completedLessons: done,
      totalLessons: LessonKey.values.length,
    );
  }
}
