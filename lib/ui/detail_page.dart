import 'package:flutter/material.dart';
import '../models/daily.dart';
import 'package:intl/intl.dart';

class DetailPage extends StatelessWidget {
  final Daily daily;
  const DetailPage({super.key, required this.daily});

  @override
  Widget build(BuildContext context) {
    // Tarih formatlamayı build içinde hesaplamak yerine final değişken → performans
    final String formattedDate = DateFormat('dd MMMM yyyy').format(daily.date);

    return Scaffold(
      backgroundColor: const Color(0xFF1A0029), // koyu mor arka plan
      appBar: AppBar(
        title: Text(
          formattedDate,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF2A003F),
        centerTitle: true,
        elevation: 4,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          switchInCurve: Curves.easeOutBack,
          switchOutCurve: Curves.easeIn,
          child: _DetailCard(key: ValueKey(daily.id), content: daily.content),
        ),
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  final String content;
  const _DetailCard({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shadowColor: Colors.deepPurpleAccent.withOpacity(0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      color: const Color(0xFF2A003F),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Text(
          content,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.white,
            height: 1.6,
          ),
        ),
      ),
    );
  }
}
