import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:voxora_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Voxora endpoints', (sessionBuilder, endpoints) {
    test('when signed out then access is refused', () async {
      await expectLater(
        endpoints.learn.getProgress(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    group('and a signed in user', () {
      late TestSessionBuilder user;

      setUp(() async {
        final session = sessionBuilder.build();
        final authUser = await const AuthUsers().create(session);
        user = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            authUser.id.uuid,
            {},
          ),
        );
      });

      test('when a lesson is completed then progress includes it', () async {
        await endpoints.learn.saveAttempt(user, LessonKey.steadyTone, 5.056);

        final progress = await endpoints.learn.getProgress(user);

        expect(progress.completedLessons, [LessonKey.steadyTone]);
      });

      test('when a score is saved then history returns it', () async {
        await endpoints.game.saveScore(user, GameMode.pitch, 12, 30);
  
        final history = await endpoints.game.getHistory(user, limit: 20);

        expect(history.single.score, 12);
      });

      test('when score exceeds played time then it is rejected', () async {
        await expectLater(
          endpoints.game.saveScore(user, GameMode.breath, 20, 10),
          throwsA(isA<VoxoraException>()),
        );
      });

      test('when preference is saved twice then latest is kept', () async {
        await endpoints.studio.savePreference(user, BrushType.dots, 1, 6);
        await endpoints.studio.savePreference(user, BrushType.ribbon, 2, 9);

        final preference = await endpoints.studio.getPreference(user);

        expect(preference?.brush, BrushType.ribbon);
      });
    });
  });
}
