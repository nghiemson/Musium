import 'package:intl/intl.dart';

extension DateTimeFormat on String {
  String formatHHmm() {
    return DateFormat('HH:mm').format(DateTime.parse(this)).toString();
  }

  String formatDate() {
    if (isEmpty) {
      return '';
    }
    final formattedDate =
        DateFormat('dd/MM/yyyy').format(DateTime.parse(this)).toString();

    return formattedDate;
  }

  String formatDateTimeCompact2() {
    final dateTime = DateTime.tryParse(this);
    if (dateTime == null) {
      return '';
    }
    final formattedDate = DateFormat('HH:mm dd/MM').format(dateTime).toString();

    return formattedDate;
  }

  DateTime? formatToDateTime() {
    final formattedDate = DateTime.tryParse(this);

    return formattedDate;
  }

  String formatDateTimeWithHyphen() {
    if (isEmpty) {
      return '';
    }
    final formattedDate = DateFormat('HH:mm dd/MM/yyyy')
        .format(DateTime.parse(this))
        .toString();

    return formattedDate;
  }

  String dateToDayOfWeek(int weekday) {
    final Map<String, String> dayData = {
      '1': 'Thứ 2',
      '2': 'Thứ ba',
      '3': 'Thứ 4',
      '4': 'Thứ năm',
      '5': 'Thứ 6',
      '6': 'Thứ 7',
      '7': 'Chủ nhật',
    };

    return '${dayData[weekday.toString()]}, $this';
  }
}

extension NamePeople on String {
  String get toCompact {
    if (isNotEmpty) {
      final String lastLetter = toUpperCase().substring(length - 1);

      return lastLetter;
    }

    return '';
  }

  String get toCompact2 {
    if (trim().isNotEmpty) {
      final List<String> words = split(' ');
      if (words.length >= 3) {
        // Lấy chữ cái đầu của 2 từ cuối
        final String firstLetter1 = words[words.length - 2][0];
        final String firstLetter2 = words[words.length - 1][0];

        return firstLetter1 + firstLetter2;
      }
    }

    return toCompact;
  }

  String get toCompactFirstLast {
    if (isNotEmpty) {
      final List<String> words = split(' ');
      if (words.length >= 2) {
        final String initials = words.first[0] + words.last[0];

        return initials;
      }
    }

    return toCompact;
  }
}
extension StringCasingExtension on String {
  String toCapitalized() => length > 0 ?'${this[0].toUpperCase()}${substring(1).toLowerCase()}':'';
  String toTitleCase() => replaceAll(RegExp(' +'), ' ').split(' ').map((str) => str.toCapitalized()).join(' ');
  String getInitials() => isNotEmpty
      ? trim().split(' ').map((l) => l[0]).take(2).join() : '';
  String getInitialsToUpCase() => getInitials().toUpperCase();
}
