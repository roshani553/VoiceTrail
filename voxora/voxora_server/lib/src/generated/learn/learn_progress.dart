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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:voxora_server/src/generated/protocol.dart' as _itgba66e;
import '../learn/lesson_key.dart' as _iqozwg7f;

abstract class LearnProgress
    implements _is.SerializableModel, _is.ProtocolSerialization {
  LearnProgress._({
    required this.completedLessons,
    required this.totalLessons,
  });

  factory LearnProgress({
    required List<_iqozwg7f.LessonKey> completedLessons,
    required int totalLessons,
  }) = _LearnProgressImpl;

  factory LearnProgress.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearnProgress(
      completedLessons: _itgba66e.Protocol()
          .deserialize<List<_iqozwg7f.LessonKey>>(
            jsonSerialization['completedLessons'],
          ),
      totalLessons: jsonSerialization['totalLessons'] as int,
    );
  }

  List<_iqozwg7f.LessonKey> completedLessons;

  int totalLessons;

  /// Returns a shallow copy of this [LearnProgress]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LearnProgress copyWith({
    List<_iqozwg7f.LessonKey>? completedLessons,
    int? totalLessons,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearnProgress',
      'completedLessons': completedLessons.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'totalLessons': totalLessons,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearnProgress',
      'completedLessons': completedLessons.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'totalLessons': totalLessons,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _LearnProgressImpl extends LearnProgress {
  _LearnProgressImpl({
    required List<_iqozwg7f.LessonKey> completedLessons,
    required int totalLessons,
  }) : super._(
         completedLessons: completedLessons,
         totalLessons: totalLessons,
       );

  /// Returns a shallow copy of this [LearnProgress]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LearnProgress copyWith({
    List<_iqozwg7f.LessonKey>? completedLessons,
    int? totalLessons,
  }) {
    return LearnProgress(
      completedLessons:
          completedLessons ?? this.completedLessons.map((e0) => e0).toList(),
      totalLessons: totalLessons ?? this.totalLessons,
    );
  }
}
