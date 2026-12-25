import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class StudioEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Null until the user has saved a preference.
  Future<StudioPreference?> getPreference(Session session) {
    final userId = session.authenticated!.authUserId;
    return StudioPreference.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
  }

  /// [colorValue] is a 32-bit ARGB colour, as in Flutter's Color.
  Future<StudioPreference> savePreference(
    Session session,
    BrushType brush,
    int colorValue,
    double brushSize,
  ) async {
    if (colorValue < 0 || colorValue > 0xFFFFFFFF) {
      throw VoxoraException(message: 'Invalid colour.');
    }
    if (!brushSize.isFinite || brushSize < 3 || brushSize > 16) {
      throw VoxoraException(message: 'Brush size must be from 3 to 16.');
    }
    final saved = await StudioPreference.db.upsertRow(
      session,
      StudioPreference(
        authUserId: session.authenticated!.authUserId,
        brush: brush,
        colorValue: colorValue,
        brushSize: brushSize,
      ),
      conflictColumns: (t) => [t.authUserId],
    );
    return saved!;
  }
}
