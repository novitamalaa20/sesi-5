import 'package:flutter/material.dart';
import '../models/registration_ticket.dart';

class RegisteredTicketsScreen extends StatelessWidget {
  final List<RegistrationTicket> tickets;
  final ValueChanged<int> onCancelTicket;

  const RegisteredTicketsScreen({
    super.key,
    required this.tickets,
    required this.onCancelTicket,
  });

  Future<bool> _confirmCancel(
    BuildContext context,
    RegistrationTicket ticket,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Batalkan Tiket?'),
        content: Text(
          'Tiket ${ticket.ticketCode} untuk "${ticket.event.title}" akan dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Tidak'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Ya, Batalkan'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    if (tickets.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Belum ada tiket terdaftar. Pilih seminar di tab pertama untuk mendaftar.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        final ticket = tickets[index];
        final dateStr =
            '${ticket.attendanceDate.day}/${ticket.attendanceDate.month}/${ticket.attendanceDate.year}';

        return Dismissible(
          key: ValueKey(ticket.ticketCode),
          direction: DismissDirection.endToStart,
          background: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            alignment: Alignment.centerRight,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.error,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.delete_outline,
              color: Theme.of(context).colorScheme.onError,
            ),
          ),
          confirmDismiss: (_) => _confirmCancel(context, ticket),
          onDismissed: (_) => onCancelTicket(index),
          child: Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: CircleAvatar(
                backgroundColor: ticket.event.accentColor.withValues(alpha: 0.16),
                child: Icon(
                  Icons.confirmation_number_rounded,
                  color: ticket.event.accentColor,
                ),
              ),
              title: Text(
                '${ticket.ticketCode} • ${ticket.event.title}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '${ticket.fullName} (${ticket.nim})\n'
                  'Hadir: $dateStr • ${ticket.seminarKit}',
                ),
              ),
              isThreeLine: true,
              trailing: IconButton(
                tooltip: 'Batalkan Tiket',
                icon: const Icon(Icons.cancel_outlined),
                onPressed: () async {
                  final ok = await _confirmCancel(context, ticket);
                  if (ok) onCancelTicket(index);
                },
              ),
            ),
          ),
        );
      },
    );
  }
}