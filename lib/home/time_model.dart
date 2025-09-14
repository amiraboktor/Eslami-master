class TimeModel {
  String time;
  String pray;
  String aorm;
  int index;

  TimeModel({required this.aorm, required this.pray, required this.time, required this.index});

  static TimeModel getTimeModel(int index) {
    return TimeModel(
      index: index,
      time: time_salah[index],
      pray: pray_time[index],
      aorm: time_a_or_p[index],
    );
  }

  static final List<String> time_salah = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
  static final List<String> pray_time = ['04:04', '01:01', '04:38', '07:57', '09:57'];
  static final List<String> time_a_or_p = ['AM', 'PM', 'PM', 'PM', 'PM'];
}
