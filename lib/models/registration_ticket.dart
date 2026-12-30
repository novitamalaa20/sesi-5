import 'event_item.dart';

class RegistrationTicket {
  final String ticketCode;
  final EventItem event;
  final String fullName;
  final String nim;
  final String email;
  final String whatsapp;
  final String participantType;
  final DateTime attendanceDate;
  final String seminarKit;
  final int donationAmount;

  const RegistrationTicket({
    required this.ticketCode,
    required this.event,
    required this.fullName,
    required this.nim,
    required this.email,
    required this.whatsapp,
    required this.participantType,
    required this.attendanceDate,
    required this.seminarKit,
    required this.donationAmount,
  });
}