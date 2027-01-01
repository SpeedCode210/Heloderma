import 'package:intl/intl.dart';

const _algerianMonths = [
  'جانفي',
  'فيفري',
  'مارس',
  'أفريل',
  'ماي',
  'جوان',
  'جويلية',
  'أوت',
  'سبتمبر',
  'أكتوبر',
  'نوفمبر',
  'ديسمبر',
];

const _classicalWeekdays = [
  'الاثنين',
  'الثلاثاء',
  'الأربعاء',
  'الخميس',
  'الجمعة',
  'السبت',
  'الأحد',
];

const _weekdayLetters = {
  'en': ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
  'fr': ['L', 'M', 'M', 'J', 'V', 'S', 'D'],
  'ar': ['ن', 'ث', 'ر', 'خ', 'ج', 'س', 'ح'],
};

/// Single-letter weekday labels, Monday first. Index = DateTime.weekday - 1.
List<String> weekdayLetters(String locale) =>
    _weekdayLetters[locale] ?? _weekdayLetters['en']!;

bool _isAlgerian(String locale) => locale == 'ar';

String formatDate(DateTime date, String locale) => _isAlgerian(locale)
    ? '${date.day} ${_algerianMonths[date.month - 1]} ${date.year}'
    : DateFormat.yMMMd(locale).format(date);

String formatMonthDay(DateTime date, String locale) => _isAlgerian(locale)
    ? '${date.day} ${_algerianMonths[date.month - 1]}'
    : DateFormat.MMMd(locale).format(date);

String formatMonth(DateTime date, String locale) => _isAlgerian(locale)
    ? _algerianMonths[date.month - 1]
    : DateFormat.MMM(locale).format(date);

String formatMonthYear(DateTime date, String locale) => _isAlgerian(locale)
    ? '${_algerianMonths[date.month - 1]} ${date.year}'
    : DateFormat.yMMMM(locale).format(date);

String formatWeekdayDate(DateTime date, String locale) => switch (locale) {
  'ar' =>
    '${_classicalWeekdays[date.weekday - 1]}، ${date.day} ${_algerianMonths[date.month - 1]} ${date.year}',
  'fr' => DateFormat('EEEE dd MMMM y', locale).format(date),
  _ => DateFormat('EEEE, MMMM dd, y', locale).format(date),
};

String upperCase(String text) => text.toUpperCase();

String formatClock(int hour, int minute, String locale) =>
    DateFormat.jm(locale).format(DateTime(2000, 1, 1, hour, minute));
