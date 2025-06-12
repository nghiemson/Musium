import 'package:intl/intl.dart';

String formatDateTime(DateTime dateTime) {
  final String res = DateFormat('HH:mm - dd/MM/yyyy').format(dateTime);

  return res;
}

enum Format {
  dMy,
  dMydMy,
  my,
  mmmdyyy,
  hhmm,
  mmYYYY,
  hhMM,
  eeeeddmm,
  MM_dd_YYYY,
  hhMMddMMyyyy,
  dd_MM_YYYY,
  yyyy_MM_dd,
  HHmmddMM,
  HHmm_ddMMyyyy,
}

mixin FormatTime {
  static String formatTime({Format? format, DateTime? dateTime}) {
    final DateTime now = DateTime.now();
    String formatted;
    DateFormat formatter;
    switch (format!) {
      case Format.eeeeddmm:
        formatter = DateFormat('EEEE, d MMM');
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.dMy:
        formatter = DateFormat('dd/MM/yyyy');
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.mmmdyyy:
        formatter = DateFormat('MMM d, yyyy');
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.dMydMy:
        final DateTime sevenDaysAgo = now.subtract(const Duration(days: 7));
        if (sevenDaysAgo.year == now.year) {
          formatter = DateFormat('dd MMM yyyy');
          formatted =
          '${DateFormat('dd MMM').format(sevenDaysAgo)} - ${formatter.format(now)}';
        } else {
          formatter = DateFormat('dd MMM yyyy');
          formatted =
          '${formatter.format(sevenDaysAgo)} - ${formatter.format(now)}';
        }
        break;
      case Format.my:
        formatter = DateFormat('MMM, yyyy');
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.hhmm:
        formatter = DateFormat('HH:mm');
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.hhMM:
        formatter = DateFormat.jm();
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.mmYYYY:
        formatter = DateFormat('MM/yyyy');
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.MM_dd_YYYY:
        formatter = DateFormat('MM-dd-yyyy');
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.hhMMddMMyyyy:
        formatter = DateFormat('HH:mm dd/MM/yyyy');
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.dd_MM_YYYY:
        formatter = DateFormat('dd-MM-yyyy');
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.yyyy_MM_dd:
        formatter = DateFormat('yyyy-MM-dd');
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.HHmmddMM:
        formatter = DateFormat('HH:mm dd/MM');
        formatted = formatter.format(dateTime ?? now);
        break;
      case Format.HHmm_ddMMyyyy:
        formatter = DateFormat('HH:mm - dd/MM/yyyy');
        formatted = formatter.format(dateTime ?? now);
        break;
    }

    return formatted;
  }
}
