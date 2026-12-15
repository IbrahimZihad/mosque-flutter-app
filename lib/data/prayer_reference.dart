class RefTimes {
  const RefTimes({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
  });

  final String fajr;
  final String sunrise;
  final String dhuhr;
  final String asr;
  final String maghrib;
  final String isha;

  String forKey(String key) => switch (key) {
        'fajr' => fajr,
        'sunrise' => sunrise,
        'dhuhr' => dhuhr,
        'asr' => asr,
        'maghrib' => maghrib,
        _ => isha,
      };
}

/// Moskéns publicerade referenstider. Exakta datum används först, därefter
/// månad/dag-mallen (samma princip som src/lib/prayer-times.ts).
const Map<String, RefTimes> referenceTimetable = {
  '2026-11-01': RefTimes(fajr: '05:30', sunrise: '07:17', dhuhr: '11:52', asr: '13:57', maghrib: '16:26', isha: '18:14'),
  '2026-11-02': RefTimes(fajr: '05:32', sunrise: '07:19', dhuhr: '11:52', asr: '13:55', maghrib: '16:24', isha: '18:12'),
  '2026-11-03': RefTimes(fajr: '05:33', sunrise: '07:21', dhuhr: '11:52', asr: '13:53', maghrib: '16:22', isha: '18:10'),
  '2026-11-04': RefTimes(fajr: '05:35', sunrise: '07:24', dhuhr: '11:52', asr: '13:52', maghrib: '16:20', isha: '18:08'),
  '2026-11-05': RefTimes(fajr: '05:37', sunrise: '07:26', dhuhr: '11:52', asr: '13:50', maghrib: '16:18', isha: '18:06'),
  '2026-11-06': RefTimes(fajr: '05:39', sunrise: '07:28', dhuhr: '11:52', asr: '13:49', maghrib: '16:15', isha: '18:04'),
  '2026-11-07': RefTimes(fajr: '05:41', sunrise: '07:30', dhuhr: '11:52', asr: '13:47', maghrib: '16:13', isha: '18:03'),
  '2026-11-08': RefTimes(fajr: '05:43', sunrise: '07:32', dhuhr: '11:52', asr: '13:45', maghrib: '16:11', isha: '18:01'),
  '2026-11-09': RefTimes(fajr: '05:45', sunrise: '07:34', dhuhr: '11:52', asr: '13:44', maghrib: '16:09', isha: '17:59'),
  '2026-11-10': RefTimes(fajr: '05:46', sunrise: '07:37', dhuhr: '11:52', asr: '13:42', maghrib: '16:07', isha: '17:58'),
  '2026-11-11': RefTimes(fajr: '05:48', sunrise: '07:39', dhuhr: '11:53', asr: '13:41', maghrib: '16:05', isha: '17:56'),
  '2026-11-12': RefTimes(fajr: '05:50', sunrise: '07:41', dhuhr: '11:53', asr: '13:40', maghrib: '16:03', isha: '17:54'),
  '2026-12-01': RefTimes(fajr: '06:20', sunrise: '08:19', dhuhr: '11:57', asr: '13:20', maghrib: '15:36', isha: '17:34'),
  '2026-12-02': RefTimes(fajr: '06:22', sunrise: '08:20', dhuhr: '11:58', asr: '13:20', maghrib: '15:35', isha: '17:34'),
  '2026-12-03': RefTimes(fajr: '06:23', sunrise: '08:22', dhuhr: '11:58', asr: '13:19', maghrib: '15:34', isha: '17:33'),
  '2026-12-04': RefTimes(fajr: '06:24', sunrise: '08:24', dhuhr: '11:59', asr: '13:19', maghrib: '15:33', isha: '17:33'),
  '2026-12-05': RefTimes(fajr: '06:25', sunrise: '08:25', dhuhr: '11:59', asr: '13:18', maghrib: '15:32', isha: '17:32'),
  '2026-12-06': RefTimes(fajr: '06:27', sunrise: '08:27', dhuhr: '11:59', asr: '13:18', maghrib: '15:32', isha: '17:32'),
  '2026-12-07': RefTimes(fajr: '06:28', sunrise: '08:28', dhuhr: '12:00', asr: '13:18', maghrib: '15:31', isha: '17:32'),
  '2026-12-08': RefTimes(fajr: '06:29', sunrise: '08:30', dhuhr: '12:00', asr: '13:17', maghrib: '15:30', isha: '17:31'),
  '2026-12-09': RefTimes(fajr: '06:30', sunrise: '08:31', dhuhr: '12:01', asr: '13:17', maghrib: '15:30', isha: '17:31'),
  '2026-12-10': RefTimes(fajr: '06:31', sunrise: '08:32', dhuhr: '12:01', asr: '13:17', maghrib: '15:30', isha: '17:31'),
  '2026-12-11': RefTimes(fajr: '06:32', sunrise: '08:34', dhuhr: '12:02', asr: '13:17', maghrib: '15:29', isha: '17:31'),
  '2026-12-12': RefTimes(fajr: '06:33', sunrise: '08:35', dhuhr: '12:02', asr: '13:17', maghrib: '15:29', isha: '17:31'),
  '2026-12-13': RefTimes(fajr: '06:34', sunrise: '08:36', dhuhr: '12:03', asr: '13:17', maghrib: '15:29', isha: '17:31'),
  '2026-12-14': RefTimes(fajr: '06:35', sunrise: '08:37', dhuhr: '12:03', asr: '13:17', maghrib: '15:29', isha: '17:31'),
  '2026-12-15': RefTimes(fajr: '06:36', sunrise: '08:38', dhuhr: '12:04', asr: '13:17', maghrib: '15:29', isha: '17:31'),
  '2026-12-16': RefTimes(fajr: '06:37', sunrise: '08:39', dhuhr: '12:04', asr: '13:17', maghrib: '15:29', isha: '17:31'),
  '2026-12-17': RefTimes(fajr: '06:37', sunrise: '08:40', dhuhr: '12:05', asr: '13:17', maghrib: '15:29', isha: '17:32'),
  '2026-12-18': RefTimes(fajr: '06:38', sunrise: '08:41', dhuhr: '12:05', asr: '13:18', maghrib: '15:29', isha: '17:32'),
  '2026-12-19': RefTimes(fajr: '06:39', sunrise: '08:41', dhuhr: '12:05', asr: '13:18', maghrib: '15:30', isha: '17:32'),
  '2026-12-20': RefTimes(fajr: '06:39', sunrise: '08:42', dhuhr: '12:06', asr: '13:18', maghrib: '15:30', isha: '17:33'),
  '2026-12-21': RefTimes(fajr: '06:40', sunrise: '08:43', dhuhr: '12:06', asr: '13:19', maghrib: '15:30', isha: '17:33'),
  '2026-12-22': RefTimes(fajr: '06:40', sunrise: '08:43', dhuhr: '12:07', asr: '13:19', maghrib: '15:31', isha: '17:34'),
  '2026-12-23': RefTimes(fajr: '06:41', sunrise: '08:44', dhuhr: '12:07', asr: '13:20', maghrib: '15:31', isha: '17:34'),
  '2026-12-24': RefTimes(fajr: '06:41', sunrise: '08:44', dhuhr: '12:08', asr: '13:20', maghrib: '15:32', isha: '17:35'),
  '2026-12-25': RefTimes(fajr: '06:42', sunrise: '08:44', dhuhr: '12:08', asr: '13:21', maghrib: '15:33', isha: '17:35'),
  '2026-12-26': RefTimes(fajr: '06:42', sunrise: '08:45', dhuhr: '12:09', asr: '13:22', maghrib: '15:34', isha: '17:36'),
  '2026-12-27': RefTimes(fajr: '06:42', sunrise: '08:45', dhuhr: '12:09', asr: '13:23', maghrib: '15:34', isha: '17:37'),
  '2026-12-28': RefTimes(fajr: '06:42', sunrise: '08:45', dhuhr: '12:10', asr: '13:23', maghrib: '15:35', isha: '17:38'),
  '2026-12-29': RefTimes(fajr: '06:43', sunrise: '08:45', dhuhr: '12:10', asr: '13:24', maghrib: '15:36', isha: '17:38'),
  '2026-12-30': RefTimes(fajr: '06:43', sunrise: '08:45', dhuhr: '12:11', asr: '13:25', maghrib: '15:37', isha: '17:39'),
  '2026-12-31': RefTimes(fajr: '06:43', sunrise: '08:45', dhuhr: '12:11', asr: '13:26', maghrib: '15:38', isha: '17:40'),
  '2027-01-01': RefTimes(fajr: '06:43', sunrise: '08:44', dhuhr: '12:12', asr: '13:27', maghrib: '15:40', isha: '17:41'),
  '2027-01-02': RefTimes(fajr: '06:43', sunrise: '08:44', dhuhr: '12:12', asr: '13:28', maghrib: '15:41', isha: '17:43'),
  '2027-01-03': RefTimes(fajr: '06:43', sunrise: '08:44', dhuhr: '12:13', asr: '13:29', maghrib: '15:43', isha: '17:44'),
  '2027-01-04': RefTimes(fajr: '06:42', sunrise: '08:43', dhuhr: '12:13', asr: '13:30', maghrib: '15:44', isha: '17:45'),
  '2027-01-05': RefTimes(fajr: '06:42', sunrise: '08:43', dhuhr: '12:14', asr: '13:31', maghrib: '15:45', isha: '17:46'),
  '2027-01-06': RefTimes(fajr: '06:42', sunrise: '08:42', dhuhr: '12:14', asr: '13:33', maghrib: '15:47', isha: '17:47'),
  '2027-01-07': RefTimes(fajr: '06:42', sunrise: '08:42', dhuhr: '12:15', asr: '13:34', maghrib: '15:48', isha: '17:48'),
  '2027-01-08': RefTimes(fajr: '06:41', sunrise: '08:41', dhuhr: '12:15', asr: '13:35', maghrib: '15:50', isha: '17:50'),
  '2027-01-09': RefTimes(fajr: '06:41', sunrise: '08:40', dhuhr: '12:16', asr: '13:36', maghrib: '15:52', isha: '17:51'),
  '2027-01-10': RefTimes(fajr: '06:40', sunrise: '08:39', dhuhr: '12:16', asr: '13:38', maghrib: '15:53', isha: '17:52'),
  '2027-01-11': RefTimes(fajr: '06:40', sunrise: '08:38', dhuhr: '12:16', asr: '13:39', maghrib: '15:55', isha: '17:54'),
  '2027-01-12': RefTimes(fajr: '06:39', sunrise: '08:37', dhuhr: '12:17', asr: '13:40', maghrib: '15:57', isha: '17:55'),
  '2027-01-13': RefTimes(fajr: '06:38', sunrise: '08:36', dhuhr: '12:17', asr: '13:42', maghrib: '15:59', isha: '17:56'),
  '2027-01-14': RefTimes(fajr: '06:38', sunrise: '08:35', dhuhr: '12:18', asr: '13:43', maghrib: '16:00', isha: '17:58'),
  '2027-01-15': RefTimes(fajr: '06:37', sunrise: '08:34', dhuhr: '12:18', asr: '13:45', maghrib: '16:02', isha: '17:59'),
  '2027-01-16': RefTimes(fajr: '06:36', sunrise: '08:33', dhuhr: '12:18', asr: '13:46', maghrib: '16:04', isha: '18:01'),
  '2027-01-17': RefTimes(fajr: '06:35', sunrise: '08:32', dhuhr: '12:19', asr: '13:48', maghrib: '16:06', isha: '18:02'),
  '2027-01-18': RefTimes(fajr: '06:34', sunrise: '08:30', dhuhr: '12:19', asr: '13:49', maghrib: '16:08', isha: '18:04'),
  '2027-01-19': RefTimes(fajr: '06:34', sunrise: '08:29', dhuhr: '12:19', asr: '13:51', maghrib: '16:10', isha: '18:06'),
  '2027-01-20': RefTimes(fajr: '06:33', sunrise: '08:28', dhuhr: '12:20', asr: '13:52', maghrib: '16:12', isha: '18:07'),
  '2027-01-21': RefTimes(fajr: '06:31', sunrise: '08:26', dhuhr: '12:20', asr: '13:54', maghrib: '16:14', isha: '18:09'),
  '2027-01-22': RefTimes(fajr: '06:30', sunrise: '08:25', dhuhr: '12:20', asr: '13:56', maghrib: '16:16', isha: '18:11'),
  '2027-01-23': RefTimes(fajr: '06:29', sunrise: '08:23', dhuhr: '12:20', asr: '13:57', maghrib: '16:19', isha: '18:12'),
  '2027-01-24': RefTimes(fajr: '06:28', sunrise: '08:21', dhuhr: '12:21', asr: '13:59', maghrib: '16:21', isha: '18:14'),
  '2027-01-25': RefTimes(fajr: '06:27', sunrise: '08:20', dhuhr: '12:21', asr: '14:00', maghrib: '16:23', isha: '18:16'),
  '2030-12-26': RefTimes(fajr: '06:42', sunrise: '08:45', dhuhr: '12:09', asr: '13:22', maghrib: '15:34', isha: '17:36'),
  '2030-12-27': RefTimes(fajr: '06:42', sunrise: '08:45', dhuhr: '12:09', asr: '13:23', maghrib: '15:34', isha: '17:37'),
  '2030-12-28': RefTimes(fajr: '06:42', sunrise: '08:45', dhuhr: '12:10', asr: '13:23', maghrib: '15:35', isha: '17:38'),
};

final Map<String, RefTimes> monthlyTemplate = {
  for (final entry in referenceTimetable.entries)
    entry.key.substring(5): entry.value,
};
