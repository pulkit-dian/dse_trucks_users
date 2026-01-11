import '../database.dart';

class LinehaulFtlSubbieCostTable
    extends SupabaseTable<LinehaulFtlSubbieCostRow> {
  @override
  String get tableName => 'linehaul_ftl_subbie_cost';

  @override
  LinehaulFtlSubbieCostRow createRow(Map<String, dynamic> data) =>
      LinehaulFtlSubbieCostRow(data);
}

class LinehaulFtlSubbieCostRow extends SupabaseDataRow {
  LinehaulFtlSubbieCostRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => LinehaulFtlSubbieCostTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String get truckType => getField<String>('truckType')!;
  set truckType(String value) => setField<String>('truckType', value);

  String get origin => getField<String>('origin')!;
  set origin(String value) => setField<String>('origin', value);

  String get destination => getField<String>('destination')!;
  set destination(String value) => setField<String>('destination', value);

  double get price => getField<double>('price')!;
  set price(double value) => setField<double>('price', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);
}
