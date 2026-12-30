import 'package:flutter/material.dart';
import '../models/event_item.dart';
import '../models/registration_ticket.dart';

class EventRegistrationScreen extends StatefulWidget {
  final EventItem event;

  const EventRegistrationScreen({super.key, required this.event});

  @override
  State<EventRegistrationScreen> createState() =>
      _EventRegistrationScreenState();
}

class _EventRegistrationScreenState extends State<EventRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _nimController = TextEditingController();
  final _emailController = TextEditingController();
  final _waController = TextEditingController();

  String _participantType = 'Mahasiswa Nusa Putra';
  DateTime? _attendanceDate;
  String _seminarKit = 'Reguler (E-Sertifikat)';
  double _donation = 0;
  bool _agreeRules = false;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _nimController.dispose();
    _emailController.dispose();
    _waController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _attendanceDate ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked != null) {
      setState(() => _attendanceDate = picked);
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    if (_attendanceDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih tanggal kehadiran terlebih dahulu.')),
      );
      return;
    }

    if (!_agreeRules) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Anda harus menyetujui tata tertib seminar.'),
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;

    final ticket = RegistrationTicket(
      ticketCode: 'NEH-${DateTime.now().millisecondsSinceEpoch % 100000}',
      event: widget.event,
      fullName: _nameController.text.trim(),
      nim: _nimController.text.trim(),
      email: _emailController.text.trim(),
      whatsapp: _waController.text.trim(),
      participantType: _participantType,
      attendanceDate: _attendanceDate!,
      seminarKit: _seminarKit,
      donationAmount: _donation.round(),
    );

    setState(() => _isSubmitting = false);
    Navigator.pop(context, ticket);
  }

  @override
  Widget build(BuildContext context) {
    final dateText = _attendanceDate == null
        ? 'Belum dipilih'
        : '${_attendanceDate!.day}/${_attendanceDate!.month}/${_attendanceDate!.year}';

    return Scaffold(
      appBar: AppBar(title: const Text('Formulir Pendaftaran')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: ListTile(
                    leading: Icon(widget.event.icon, color: widget.event.accentColor),
                    title: Text(
                      widget.event.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(widget.event.dateLabel),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Lengkap',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().length < 3) {
                      return 'Nama lengkap minimal 3 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _nimController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'NIM',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                  validator: (v) {
                    if (v == null || !RegExp(r'^\d{6,15}$').hasMatch(v.trim())) {
                      return 'NIM harus berupa 6-15 digit angka';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email Aktif',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (v) {
                    if (v == null ||
                        !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v.trim())) {
                      return 'Masukkan format email yang valid';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _waController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Nomor WhatsApp',
                    hintText: '081234567890',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                  validator: (v) {
                    if (v == null || !RegExp(r'^(08|62)\d{8,12}$').hasMatch(v.trim())) {
                      return 'Nomor WhatsApp tidak valid (awali 08/62)';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _participantType,
                  decoration: const InputDecoration(
                    labelText: 'Tipe Peserta',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Mahasiswa Nusa Putra',
                      child: Text('Mahasiswa Nusa Putra'),
                    ),
                    DropdownMenuItem(value: 'Umum', child: Text('Umum')),
                    DropdownMenuItem(
                      value: 'Dosen / Praktisi',
                      child: Text('Dosen / Praktisi'),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) setState(() => _participantType = val);
                  },
                ),
                const SizedBox(height: 12),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(color: Theme.of(context).colorScheme.outline),
                  ),
                  leading: const Icon(Icons.date_range_rounded),
                  title: const Text('Tanggal Kehadiran'),
                  subtitle: Text(dateText),
                  trailing: FilledButton.tonal(
                    onPressed: _pickDate,
                    child: const Text('Pilih Tanggal'),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Paket Seminar Kit',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: [
                    'Reguler (E-Sertifikat)',
                    'Eksklusif (Merch + Cetak)',
                  ].map((kit) {
                    return ChoiceChip(
                      label: Text(kit),
                      selected: _seminarKit == kit,
                      onSelected: (_) => setState(() => _seminarKit = kit),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                Text(
                  'Donasi Sukarela: Rp ${_donation.round()}',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Slider(
                  value: _donation,
                  min: 0,
                  max: 50000,
                  divisions: 5,
                  label: 'Rp ${_donation.round()}',
                  onChanged: (val) => setState(() => _donation = val),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _agreeRules,
                  onChanged: (val) => setState(() => _agreeRules = val ?? false),
                  title: const Text(
                    'Saya menyetujui tata tertib dan bersedia hadir tepat waktu.',
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    onPressed: _isSubmitting ? null : _submitForm,
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : const Text('Daftar Sekarang'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}