import '../database.dart';

class SuburbListTable extends SupabaseTable<SuburbListRow> {
  @override
  String get tableName => 'suburb_list';

  @override
  SuburbListRow createRow(Map<String, dynamic> data) => SuburbListRow(data);
}

class SuburbListRow extends SupabaseDataRow {
  SuburbListRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SuburbListTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get suburb => getField<String>('suburb');
  set suburb(String? value) => setField<String>('suburb', value);

  int? get postcode => getField<int>('postcode');
  set postcode(int? value) => setField<int>('postcode', value);

  String? get state => getField<String>('state');
  set state(String? value) => setField<String>('state', value);
}
