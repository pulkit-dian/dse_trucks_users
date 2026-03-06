import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class LoginUserCall {
  static Future<ApiCallResponse> call({
    String? mobile = '',
    String? pin = '',
  }) async {
    final ffApiRequestBody = '''
{
  "mobile": "${escapeStringForJson(mobile)}",
  "pin": "${escapeStringForJson(pin)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'loginUser',
      apiUrl: 'https://appprod.dsetrucks.com.au:7810/TMSDriverAPI/api/Auth',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic userId(dynamic response) => getJsonField(
        response,
        r'''$.userId''',
      );
  static dynamic userName(dynamic response) => getJsonField(
        response,
        r'''$.userName''',
      );
  static dynamic token(dynamic response) => getJsonField(
        response,
        r'''$.token''',
      );
  static dynamic isGCCD(dynamic response) => getJsonField(
        response,
        r'''$.sGCCD''',
      );
  static dynamic roleId(dynamic response) => getJsonField(
        response,
        r'''$.role''',
      );
}

class GetDriverbranchIdCall {
  static Future<ApiCallResponse> call({
    String? driverId = '',
  }) async {
    final ffApiRequestBody = '''
{
"driver_id": "${escapeStringForJson(driverId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'getDriverbranchId',
      apiUrl: 'https://dsetrucks.app.n8n.cloud/webhook/driver-branch',
      callType: ApiCallType.POST,
      headers: {
        'Content-type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? ok(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.ok''',
      ));
  static int? statusCode(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.statusCode''',
      ));
  static int? driverid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.driver_id''',
      ));
  static int? branchid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.branch_id''',
      ));
  static bool? found(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.found''',
      ));
}

class DriverSignUpCall {
  static Future<ApiCallResponse> call({
    String? firstName = '',
    String? lastName = '',
    String? email = '',
    String? mobile = '',
    String? homeAddress = '',
  }) async {
    final ffApiRequestBody = '''
{
  "first_name": "${escapeStringForJson(firstName)}",
  "last_name": "${escapeStringForJson(lastName)}",
  "email": "${escapeStringForJson(email)}",
  "mobile": "${escapeStringForJson(mobile)}",
  "home_address": "${escapeStringForJson(homeAddress)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'driverSignUp',
      apiUrl: 'https://dsetrucks.app.n8n.cloud/webhook/driver-sign-up',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
