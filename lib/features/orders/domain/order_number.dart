/// Display id `ORD-yyyyMMdd-XXXX` from a Firestore document id.
abstract final class OrderNumber {
  static String fromDocId(String id, DateTime utcNow) {
    final year = utcNow.year.toString().padLeft(4, '0');
    final month = utcNow.month.toString().padLeft(2, '0');
    final day = utcNow.day.toString().padLeft(2, '0');
    final raw = id.trim();
    final suffix = raw.length >= 4
        ? raw.substring(raw.length - 4).toUpperCase()
        : raw.toUpperCase().padLeft(4, 'X');
    return 'ORD-$year$month$day-$suffix';
  }
}
