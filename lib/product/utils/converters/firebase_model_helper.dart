import 'package:cloud_firestore/cloud_firestore.dart';

abstract final class FirebaseModelHelper {
  static DateTime? timestampToDateTime(Object? value) => switch (value) {
    final Timestamp timestamp => timestamp.toDate(),
    final String text => DateTime.tryParse(text),
    _ => null,
  };

  static Object? dateTimeToTimestamp(DateTime? value) =>
      value == null ? null : Timestamp.fromDate(value);
}
