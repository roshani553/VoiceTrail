
/// Dynamic Time Warping for comparing two normalized pitch trails.
/// Inputs should contain values between 0 and 1.

library;
double dtwDistance(List<double> a, List<double> b) {
  if (a.isEmpty || b.isEmpty) return 1.0;

  final rows = a.length + 1;
  final cols = b.length + 1;

  final dp = List.generate(
    rows,
    (_) => List<double>.filled(cols, double.infinity),
  );

  final steps = List.generate(
    rows,
    (_) => List<int>.filled(cols, 0),
  );

  dp[0][0] = 0;

  for (var i = 1; i < rows; i++) {
    for (var j = 1; j < cols; j++) {
      final cost = (a[i - 1] - b[j - 1]).abs();

      var best = dp[i - 1][j - 1];
      var count = steps[i - 1][j - 1];

      if (dp[i - 1][j] < best) {
        best = dp[i - 1][j];
        count = steps[i - 1][j];
      }

      if (dp[i][j - 1] < best) {
        best = dp[i][j - 1];
        count = steps[i][j - 1];
      }

      dp[i][j] = cost + best;
      steps[i][j] = count + 1;
    }
  }

  return (dp[a.length][b.length] /
          steps[a.length][b.length])
      .clamp(0.0, 1.0);
}

/// Returns a similarity score from 0 to 100.
double dtwMatchScore(List<double> target, List<double> user) {
  return ((1 - dtwDistance(target, user)) * 100)
      .clamp(0.0, 100.0);
}
