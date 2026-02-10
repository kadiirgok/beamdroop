// Utility extensions for BeamDrop

/// Extension on int to format bytes to human-readable format
extension FileSizeExtension on int {
  /// Format bytes to human-readable string (B, KB, MB, GB)
  String formatBytes() {
    if (this < 1024) return '$this B';
    if (this < 1024 * 1024) return '${(this / 1024).toStringAsFixed(1)} KB';
    if (this < 1024 * 1024 * 1024) {
      return '${(this / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(this / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }
}

/// Extension on double to format progress percentage
extension ProgressExtension on double {
  /// Format progress to percentage string (e.g., "73.2%")
  String toPercentageString() {
    return '${(this * 100).toStringAsFixed(1)}%';
  }
}

/// Extension on Duration to format remaining time
extension DurationExtension on Duration {
  /// Format duration to human-readable string
  String toReadableString() {
    if (inSeconds < 60) return '${inSeconds}s';
    if (inMinutes < 60) return '${inMinutes}m ${inSeconds % 60}s';
    return '${inHours}h ${inMinutes % 60}m';
  }
}
