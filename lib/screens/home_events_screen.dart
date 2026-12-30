import 'package:flutter/material.dart';
import '../data/sample_events.dart';
import '../models/event_item.dart';
import '../models/registration_ticket.dart';
import '../widgets/event_card.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/venue_map_viewer.dart';
import 'event_registration_screen.dart';
import 'registered_tickets_screen.dart';

class HomeEventsScreen extends StatefulWidget {
  const HomeEventsScreen({super.key});

  @override
  State<HomeEventsScreen> createState() => _HomeEventsScreenState();
}

class _HomeEventsScreenState extends State<HomeEventsScreen> {
  String _selectedCategory = 'Semua';
  final List<RegistrationTicket> _tickets = [];

  List<EventItem> get _filteredEvents {
    if (_selectedCategory == 'Semua') return sampleEvents;
    return sampleEvents
        .where((e) => e.category == _selectedCategory)
        .toList();
  }

  Future<void> _openRegistration(EventItem event) async {
    final newTicket = await Navigator.push<RegistrationTicket>(
      context,
      MaterialPageRoute(
        builder: (_) => EventRegistrationScreen(event: event),
      ),
    );

    if (newTicket != null && mounted) {
      setState(() => _tickets.add(newTicket));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Pendaftaran berhasil! Kode tiket: ${newTicket.ticketCode}',
          ),
        ),
      );
    }
  }

  void _openFilterSheet() {
    showModalBottomSheet(
      context: context,
      builder: (_) => FilterBottomSheet(
        selectedCategory: _selectedCategory,
        onSelected: (cat) => setState(() => _selectedCategory = cat),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('NusaEvent Hub'),
          actions: [
            IconButton(
              tooltip: 'Filter Kategori',
              icon: const Icon(Icons.filter_list_rounded),
              onPressed: _openFilterSheet,
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.event_note), text: 'Seminar'),
              Tab(icon: Icon(Icons.map_outlined), text: 'Galeri & Denah'),
              Tab(icon: Icon(Icons.confirmation_num_outlined), text: 'Tiket'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Tab 1: Seminar & Workshop
            Column(
              children: [
                SizedBox(
                  height: 52,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    itemCount: eventCategories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final cat = eventCategories[index];
                      return ChoiceChip(
                        label: Text(cat),
                        selected: cat == _selectedCategory,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = cat),
                      );
                    },
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
                    itemCount: _filteredEvents.length,
                    itemBuilder: (context, index) {
                      final event = _filteredEvents[index];
                      return EventCard(
                        event: event,
                        onTap: () => _openRegistration(event),
                      );
                    },
                  ),
                ),
              ],
            ),

            // Tab 2: Galeri Poster & Denah Venue
            SingleChildScrollView(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Galeri Poster Event',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 10),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1.05,
                    ),
                    itemCount: sampleEvents.length,
                    itemBuilder: (context, index) {
                      final ev = sampleEvents[index];
                      return Card(
                        color: ev.accentColor.withValues(alpha: 0.12),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(ev.icon, size: 34, color: ev.accentColor),
                              const SizedBox(height: 8),
                              Text(
                                ev.title,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                ev.category,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: ev.accentColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Denah Venue (Geser & Cubit untuk Zoom)',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 10),
                  const VenueMapViewer(),
                ],
              ),
            ),

            // Tab 3: Tiket Terdaftar
            RegisteredTicketsScreen(
              tickets: _tickets,
              onCancelTicket: (idx) {
                setState(() => _tickets.removeAt(idx));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tiket berhasil dibatalkan.')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}