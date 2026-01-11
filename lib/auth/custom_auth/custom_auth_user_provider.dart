import 'package:rxdart/rxdart.dart';

import '/backend/schema/structs/index.dart';
import 'custom_auth_manager.dart';

class DSETrucksDriverAuthUser {
  DSETrucksDriverAuthUser({
    required this.loggedIn,
    this.uid,
    this.userData,
  });

  bool loggedIn;
  String? uid;
  UserLoginResponseModelStruct? userData;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<DSETrucksDriverAuthUser> dSETrucksDriverAuthUserSubject =
    BehaviorSubject.seeded(DSETrucksDriverAuthUser(loggedIn: false));
Stream<DSETrucksDriverAuthUser> dSETrucksDriverAuthUserStream() =>
    dSETrucksDriverAuthUserSubject
        .asBroadcastStream()
        .map((user) => currentUser = user);
