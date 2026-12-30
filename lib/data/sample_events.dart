import 'package:flutter/material.dart';
import '../models/event_item.dart';

const List<String> eventCategories = [
  'Semua',
  'AI',
  'Mobile',
  'IoT',
  'Cybersecurity',
];

const List<EventItem> sampleEvents = [
  EventItem(
    id: 'ev-1',
    title: 'Generative AI & LLM Engineering',
    category: 'AI',
    speaker: 'Dr. Raka Pratama, M.Kom',
    dateLabel: '14 Des 2026 • 09:00 WIB',
    venue: 'Auditorium Utama Lt. 3',
    quota: 120,
    description:
        'Membangun aplikasi cerdas berbasis Large Language Model dan RAG.',
    accentColor: Colors.deepPurple,
    icon: Icons.psychology_rounded,
  ),
  EventItem(
    id: 'ev-2',
    title: 'Flutter Material 3 & Responsive UI',
    category: 'Mobile',
    speaker: 'Nugraha, M.Kom',
    dateLabel: '15 Des 2026 • 13:00 WIB',
    venue: 'Lab Mobile Computing A',
    quota: 60,
    description:
        'Praktik membangun antarmuka mobile modern bebas layout overflow.',
    accentColor: Colors.indigo,
    icon: Icons.phone_android_rounded,
  ),
  EventItem(
    id: 'ev-3',
    title: 'Smart Campus dengan ESP32 & MQTT',
    category: 'IoT',
    speaker: 'Yulhan Wahyudin, M.Kom',
    dateLabel: '16 Des 2026 • 09:30 WIB',
    venue: 'Lab IoT & Robotika',
    quota: 45,
    description:
        'Integrasi sensor suhu, kelembapan, dan dashboard monitoring real-time.',
    accentColor: Colors.teal,
    icon: Icons.sensors_rounded,
  ),
  EventItem(
    id: 'ev-4',
    title: 'Web Penetration Testing & OWASP Top 10',
    category: 'Cybersecurity',
    speaker: 'Bagas Santoso, CEH',
    dateLabel: '17 Des 2026 • 10:00 WIB',
    venue: 'Cybersecurity Arena',
    quota: 50,
    description:
        'Simulasi identifikasi celah keamanan aplikasi web dan mitigasinya.',
    accentColor: Colors.redAccent,
    icon: Icons.security_rounded,
  ),
  EventItem(
    id: 'ev-5',
    title: 'Computer Vision untuk Deteksi Kualitas',
    category: 'AI',
    speaker: 'Siti Aminah, M.T',
    dateLabel: '18 Des 2026 • 13:30 WIB',
    venue: 'Auditorium Utama Lt. 3',
    quota: 90,
    description:
        'Implementasi model deteksi objek ringan untuk perangkat edge.',
    accentColor: Colors.deepPurple,
    icon: Icons.visibility_rounded,
  ),
];