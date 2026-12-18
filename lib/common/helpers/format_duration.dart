/// Formats a duration in seconds as m:ss, e.g. 215 -> "3:35".
String formatDuration(num seconds) {
  final total = seconds.round();
  final minutes = total ~/ 60;
  final secs = (total % 60).toString().padLeft(2, '0');
  return '$minutes:$secs';
}
