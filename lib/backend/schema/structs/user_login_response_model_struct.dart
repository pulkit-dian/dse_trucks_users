// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserLoginResponseModelStruct extends BaseStruct {
  UserLoginResponseModelStruct({
    int? userId,
    String? userName,
    String? token,
    bool? isGCCD,
    int? role,
    int? expiresIn,
    String? expiryTimeStamp,
    String? jobId,
  })  : _userId = userId,
        _userName = userName,
        _token = token,
        _isGCCD = isGCCD,
        _role = role,
        _expiresIn = expiresIn,
        _expiryTimeStamp = expiryTimeStamp,
        _jobId = jobId;

  // "userId" field.
  int? _userId;
  int get userId => _userId ?? 0;
  set userId(int? val) => _userId = val;

  void incrementUserId(int amount) => userId = userId + amount;

  bool hasUserId() => _userId != null;

  // "userName" field.
  String? _userName;
  String get userName => _userName ?? '';
  set userName(String? val) => _userName = val;

  bool hasUserName() => _userName != null;

  // "token" field.
  String? _token;
  String get token => _token ?? '';
  set token(String? val) => _token = val;

  bool hasToken() => _token != null;

  // "isGCCD" field.
  bool? _isGCCD;
  bool get isGCCD => _isGCCD ?? false;
  set isGCCD(bool? val) => _isGCCD = val;

  bool hasIsGCCD() => _isGCCD != null;

  // "role" field.
  int? _role;
  int get role => _role ?? 0;
  set role(int? val) => _role = val;

  void incrementRole(int amount) => role = role + amount;

  bool hasRole() => _role != null;

  // "expiresIn" field.
  int? _expiresIn;
  int get expiresIn => _expiresIn ?? 0;
  set expiresIn(int? val) => _expiresIn = val;

  void incrementExpiresIn(int amount) => expiresIn = expiresIn + amount;

  bool hasExpiresIn() => _expiresIn != null;

  // "expiryTimeStamp" field.
  String? _expiryTimeStamp;
  String get expiryTimeStamp => _expiryTimeStamp ?? '';
  set expiryTimeStamp(String? val) => _expiryTimeStamp = val;

  bool hasExpiryTimeStamp() => _expiryTimeStamp != null;

  // "jobId" field.
  String? _jobId;
  String get jobId => _jobId ?? '';
  set jobId(String? val) => _jobId = val;

  bool hasJobId() => _jobId != null;

  static UserLoginResponseModelStruct fromMap(Map<String, dynamic> data) =>
      UserLoginResponseModelStruct(
        userId: castToType<int>(data['userId']),
        userName: data['userName'] as String?,
        token: data['token'] as String?,
        isGCCD: data['isGCCD'] as bool?,
        role: castToType<int>(data['role']),
        expiresIn: castToType<int>(data['expiresIn']),
        expiryTimeStamp: data['expiryTimeStamp'] as String?,
        jobId: data['jobId'] as String?,
      );

  static UserLoginResponseModelStruct? maybeFromMap(dynamic data) => data is Map
      ? UserLoginResponseModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'userId': _userId,
        'userName': _userName,
        'token': _token,
        'isGCCD': _isGCCD,
        'role': _role,
        'expiresIn': _expiresIn,
        'expiryTimeStamp': _expiryTimeStamp,
        'jobId': _jobId,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'userId': serializeParam(
          _userId,
          ParamType.int,
        ),
        'userName': serializeParam(
          _userName,
          ParamType.String,
        ),
        'token': serializeParam(
          _token,
          ParamType.String,
        ),
        'isGCCD': serializeParam(
          _isGCCD,
          ParamType.bool,
        ),
        'role': serializeParam(
          _role,
          ParamType.int,
        ),
        'expiresIn': serializeParam(
          _expiresIn,
          ParamType.int,
        ),
        'expiryTimeStamp': serializeParam(
          _expiryTimeStamp,
          ParamType.String,
        ),
        'jobId': serializeParam(
          _jobId,
          ParamType.String,
        ),
      }.withoutNulls;

  static UserLoginResponseModelStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      UserLoginResponseModelStruct(
        userId: deserializeParam(
          data['userId'],
          ParamType.int,
          false,
        ),
        userName: deserializeParam(
          data['userName'],
          ParamType.String,
          false,
        ),
        token: deserializeParam(
          data['token'],
          ParamType.String,
          false,
        ),
        isGCCD: deserializeParam(
          data['isGCCD'],
          ParamType.bool,
          false,
        ),
        role: deserializeParam(
          data['role'],
          ParamType.int,
          false,
        ),
        expiresIn: deserializeParam(
          data['expiresIn'],
          ParamType.int,
          false,
        ),
        expiryTimeStamp: deserializeParam(
          data['expiryTimeStamp'],
          ParamType.String,
          false,
        ),
        jobId: deserializeParam(
          data['jobId'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'UserLoginResponseModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UserLoginResponseModelStruct &&
        userId == other.userId &&
        userName == other.userName &&
        token == other.token &&
        isGCCD == other.isGCCD &&
        role == other.role &&
        expiresIn == other.expiresIn &&
        expiryTimeStamp == other.expiryTimeStamp &&
        jobId == other.jobId;
  }

  @override
  int get hashCode => const ListEquality().hash([
        userId,
        userName,
        token,
        isGCCD,
        role,
        expiresIn,
        expiryTimeStamp,
        jobId
      ]);
}

UserLoginResponseModelStruct createUserLoginResponseModelStruct({
  int? userId,
  String? userName,
  String? token,
  bool? isGCCD,
  int? role,
  int? expiresIn,
  String? expiryTimeStamp,
  String? jobId,
}) =>
    UserLoginResponseModelStruct(
      userId: userId,
      userName: userName,
      token: token,
      isGCCD: isGCCD,
      role: role,
      expiresIn: expiresIn,
      expiryTimeStamp: expiryTimeStamp,
      jobId: jobId,
    );
