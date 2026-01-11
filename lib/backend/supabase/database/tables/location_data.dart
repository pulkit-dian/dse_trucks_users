import '../database.dart';

class LocationDataTable extends SupabaseTable<LocationDataRow> {
  @override
  String get tableName => 'location_data';

  @override
  LocationDataRow createRow(Map<String, dynamic> data) => LocationDataRow(data);
}

class LocationDataRow extends SupabaseDataRow {
  LocationDataRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => LocationDataTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get location => getField<String>('location');
  set location(String? value) => setField<String>('location', value);

  int? get userId => getField<int>('user_id');
  set userId(int? value) => setField<int>('user_id', value);
}
