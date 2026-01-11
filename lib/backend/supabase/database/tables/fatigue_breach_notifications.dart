import '../database.dart';

class FatigueBreachNotificationsTable
    extends SupabaseTable<FatigueBreachNotificationsRow> {
  @override
  String get tableName => 'fatigue_breach_notifications';

  @override
  FatigueBreachNotificationsRow createRow(Map<String, dynamic> data) =>
      FatigueBreachNotificationsRow(data);
}

class FatigueBreachNotificationsRow extends SupabaseDataRow {
  FatigueBreachNotificationsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => FatigueBreachNotificationsTable();

  int get breachId => getField<int>('breach_id')!;
  set breachId(int value) => setField<int>('breach_id', value);

  int get driverId => getField<int>('driver_id')!;
  set driverId(int value) => setField<int>('driver_id', value);

  String get ruleName => getField<String>('rule_name')!;
  set ruleName(String value) => setField<String>('rule_name', value);

  DateTime get breachDateSyd => getField<DateTime>('breach_date_syd')!;
  set breachDateSyd(DateTime value) =>
      setField<DateTime>('breach_date_syd', value);

  DateTime get breachAtUtc => getField<DateTime>('breach_at_utc')!;
  set breachAtUtc(DateTime value) => setField<DateTime>('breach_at_utc', value);

  dynamic get details => getField<dynamic>('details')!;
  set details(dynamic value) => setField<dynamic>('details', value);
}
