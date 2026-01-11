import '../database.dart';

class XFMZoneListTable extends SupabaseTable<XFMZoneListRow> {
  @override
  String get tableName => 'XFM_zone_list';

  @override
  XFMZoneListRow createRow(Map<String, dynamic> data) => XFMZoneListRow(data);
}

class XFMZoneListRow extends SupabaseDataRow {
  XFMZoneListRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => XFMZoneListTable();

  int get suburbID => getField<int>('Suburb_ID')!;
  set suburbID(int value) => setField<int>('Suburb_ID', value);

  String? get locations => getField<String>('Locations');
  set locations(String? value) => setField<String>('Locations', value);

  String? get state => getField<String>('State');
  set state(String? value) => setField<String>('State', value);

  int? get postcode => getField<int>('Postcode');
  set postcode(int? value) => setField<int>('Postcode', value);

  String? get zoneName => getField<String>('Zone Name');
  set zoneName(String? value) => setField<String>('Zone Name', value);
}
