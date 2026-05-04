import 'package:flutter/material.dart';
import '../services/daily_service.dart';
import '../models/daily.dart';
import 'add_page.dart';
import 'detail_page.dart';
import '../widgets/daily_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Daily>> _dailyFuture;

  @override
  void initState() {
    super.initState();
    _dailyFuture = DailyService.getAllDaily();
  }

  Future<void> _refreshDaily() async {
    setState(() {
      _dailyFuture = DailyService.getAllDaily();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Gradient arka plan
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A0029), Color(0xFF2A003F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                title: const Text(
                  "Daily Journal",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                backgroundColor: Colors.transparent,
                elevation: 0,
                centerTitle: true,
                iconTheme: const IconThemeData(color: Colors.white),
              ),
              Expanded(
                child: FutureBuilder<List<Daily>>(
                  future: _dailyFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      // Hafif loading indicator, shimmer yok → daha hızlı
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.deepPurpleAccent),
                      );
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Center(
                        child: Text(
                          "Henüz günlük eklenmedi.",
                          style: TextStyle(color: Colors.white70, fontSize: 18),
                        ),
                      );
                    }
                    final dailys = snapshot.data!;
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: dailys.length,
                      itemBuilder: (context, index) {
                        final daily = dailys[index];
                        return Hero(
                          tag: "daily_${daily.id}",
                          child: DailyCard(
                            daily: daily,
                            onTap: () {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (_, __, ___) => DetailPage(daily: daily),
                                  transitionDuration: const Duration(milliseconds: 600),
                                  transitionsBuilder: (_, anim, __, child) {
                                    final offsetAnim = Tween(
                                      begin: const Offset(0.0, 1.0),
                                      end: Offset.zero,
                                    ).animate(CurvedAnimation(
                                      parent: anim,
                                      curve: Curves.easeOutCubic,
                                    ));
                                    return SlideTransition(
                                      position: offsetAnim,
                                      child: FadeTransition(
                                        opacity: anim,
                                        child: child,
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurpleAccent,
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddPage()),
          );
          _refreshDaily();
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Yeni Günlük", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
