import 'package:intl/intl.dart';

String formatPrice(num value) {
  final formatter = NumberFormat('#,###', 'fr_FR');
  return formatter.format(value).replaceAll(',', ' ');
}