import 'package:cloud_firestore/cloud_firestore.dart';

import '../constants/app_constants.dart';

/// Outcome of the Phase 0 Firestore connectivity check.
sealed class FirestoreSmokeResult {
  const FirestoreSmokeResult();
}

final class FirestoreSmokeOk extends FirestoreSmokeResult {
  const FirestoreSmokeOk(this.data);

  final Map<String, dynamic> data;
}

final class FirestoreSmokeMissing extends FirestoreSmokeResult {
  const FirestoreSmokeMissing(this.docId);

  final String docId;
}

final class FirestoreSmokeFailed extends FirestoreSmokeResult {
  const FirestoreSmokeFailed(this.message);

  final String message;
}

/// Reads one seeded product doc to verify Firebase + Firestore wiring.
///
/// Seed in console: `products/smoke_test` with any fields (e.g. `{ "name": "Demo" }`).
class FirestoreSmokeTester {
  FirestoreSmokeTester(this._firestore);

  final FirebaseFirestore _firestore;

  Future<FirestoreSmokeResult> readSampleProduct({
    String docId = AppConstants.smokeTestProductId,
  }) async {
    try {
      final snap = await _firestore
          .collection(AppConstants.productsCollection)
          .doc(docId)
          .get();

      if (!snap.exists || snap.data() == null) {
        return FirestoreSmokeMissing(docId);
      }
      return FirestoreSmokeOk(Map<String, dynamic>.from(snap.data()!));
    } on FirebaseException catch (e) {
      return FirestoreSmokeFailed(e.message ?? e.code);
    } catch (e) {
      return FirestoreSmokeFailed(e.toString());
    }
  }
}
