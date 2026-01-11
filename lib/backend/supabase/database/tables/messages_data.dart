import '../database.dart';

class MessagesDataTable extends SupabaseTable<MessagesDataRow> {
  @override
  String get tableName => 'messages_data';

  @override
  MessagesDataRow createRow(Map<String, dynamic> data) => MessagesDataRow(data);
}

class MessagesDataRow extends SupabaseDataRow {
  MessagesDataRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => MessagesDataTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int get userId => getField<int>('user_id')!;
  set userId(int value) => setField<int>('user_id', value);

  String? get message => getField<String>('message');
  set message(String? value) => setField<String>('message', value);

  DateTime? get createdDt => getField<DateTime>('created_dt');
  set createdDt(DateTime? value) => setField<DateTime>('created_dt', value);

  int? get profileId => getField<int>('profile_id');
  set profileId(int? value) => setField<int>('profile_id', value);

  dynamic? get attachments => getField<dynamic>('attachments');
  set attachments(dynamic? value) => setField<dynamic>('attachments', value);

  String get sender => getField<String>('sender')!;
  set sender(String value) => setField<String>('sender', value);

  int get branchId => getField<int>('branch_id')!;
  set branchId(int value) => setField<int>('branch_id', value);
}
