import 'package:flutter/material.dart';
import 'package:flutter_pas/controller/list_liga_sport_controller.dart';
import 'package:get/get.dart';

class TeamPage extends StatelessWidget {
  TeamPage({super.key});

  final controller = Get.put(TeamController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),

      appBar: AppBar(
        title: const Text(
          "PREMIER LEAGUE TEAMS",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 20, 234, 170),
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(255, 20, 234, 170),
                    Color(0xFF00BFA5),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Halo, Selamat Datang!",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "English Premier League",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Temukan informasi klub sepak bola favoritmu.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Judul Team
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 24, 18, 12),
              child: Row(
                children: [
                  const Icon(
                    Icons.sports_soccer,
                    color: Color.fromARGB(255, 73, 144, 220),
                    size: 25,
                  ),
                  const SizedBox(width: 10),

                  const Expanded(
                    child: Text(
                      "Daftar Klub",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF263238),
                      ),
                    ),
                  ),

                  Obx(
                    () => Text(
                      "${controller.premierLeagueModel.value?.teams.length ?? 0} Teams",
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Daftar Team
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              final dataTeam =
                  controller.premierLeagueModel.value?.teams ?? [];

              if (dataTeam.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Text("Data team tidak ditemukan"),
                  ),
                );
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                itemCount: dataTeam.length,

                itemBuilder: (context, index) {
                  final team = dataTeam[index];

                  return Card(
                    elevation: 5,
                    shadowColor: Colors.black12,
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    clipBehavior: Clip.antiAlias,

                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [

                          // Gambar Logo Team
                          Container(
                            width: 110,
                            height: 110,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE0F7F1),
                              borderRadius: BorderRadius.circular(15),
                            ),

                            child: Image.network(
                              team.strBadge,
                              fit: BoxFit.contain,
                              errorBuilder:
                                  (context, error, stackTrace) {
                                return const Icon(
                                  Icons.sports_soccer,
                                  size: 55,
                                  color: Color(0xFF00A887),
                                );
                              },
                            ),
                          ),

                          const SizedBox(width: 16),

                          // Informasi Team
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [

                                // Nama Team
                                Text(
                                  team.strTeam,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF263238),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                // Nama Stadium
                                Text(
                                  team.strStadium,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF00A887),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}