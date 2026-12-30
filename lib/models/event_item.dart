import 'package:flutter/material.dart';

class EventItem {
  final String id;
  final String title;
  final String category;
  final String speaker;
  final String dateLabel;
  final String venue;
  final int quota;
  final String description;
  final Color accentColor;
  final IconData icon;

  const EventItem({
    required this.id,
    required this.title,
    required this.category,
    required this.speaker,
    required this.dateLabel,
    required this.venue,
    required this.quota,
    required this.description,
    required this.accentColor,
    required this.icon,
  });
}