import '../database.dart';

class XFMMetroPostcodesTable extends SupabaseTable<XFMMetroPostcodesRow> {
  @override
  String get tableName => 'XFM_metro_postcodes';

  @override
  XFMMetroPostcodesRow createRow(Map<String, dynamic> data) =>
      XFMMetroPostcodesRow(data);
}

class XFMMetroPostcodesRow extends SupabaseDataRow {
  XFMMetroPostcodesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => XFMMetroPostcodesTable();

  int get postcodeID => getField<int>('Postcode_ID')!;
  set postcodeID(int value) => setField<int>('Postcode_ID', value);

  int? get postcode => getField<int>('Postcode');
  set postcode(int? value) => setField<int>('Postcode', value);

  String? get metroArea => getField<String>('Metro_area');
  set metroArea(String? value) => setField<String>('Metro_area', value);
}
