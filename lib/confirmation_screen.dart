import 'package:flutter/material.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  static const _lime = Color(0xFFC8E600);
  static const _card = Color(0xFF2A2F38);
  static const _muted = Color(0xFF9CA3AF);

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final map = args is Map<String, String>
        ? args
        : {'fullName': 'Member User', 'email': 'member@apex.com'};

    final name = (map['fullName'] ?? 'Member User').toUpperCase();
    final email = map['email'] ?? 'member@apex.com';
    const bars = [
      ('SUN', 22.0),
      ('MON', 34.0),
      ('TUE', 64.0),
      ('WED', 28.0),
      ('THU', 32.0),
      ('FRI', 14.0),
      ('SAT', 12.0),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration Confirmation'),
        backgroundColor: const Color(0xFF16191F),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.logout_rounded, color: _lime, size: 18),
            label: const Text(
              'Logout',
              style: TextStyle(color: _lime, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Confirmation Card (Submitted Name & Email)
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: _card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: _lime.withValues(alpha: 0.5)),
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 22,
                            backgroundColor: Color(0xFF1E2229),
                            child: Icon(Icons.check_circle_rounded, color: _lime),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'REGISTRATION CONFIRMED',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    color: _lime,
                                    letterSpacing: 0.6,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  email,
                                  style: const TextStyle(fontSize: 12, color: _muted),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // 3 Metric Cards
                    const Row(
                      children: [
                        _StatTile(icon: Icons.directions_walk_rounded, value: '6.359', label: 'STEPS'),
                        SizedBox(width: 10),
                        _StatTile(icon: Icons.local_fire_department_rounded, value: '3.115 KCAL', label: 'CAL BURN'),
                        SizedBox(width: 10),
                        _StatTile(icon: Icons.favorite_border_rounded, value: '123 BPM', label: 'HEARTBEAT'),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Calories Bar Card
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: _card, borderRadius: BorderRadius.circular(14)),
                      child: Column(
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('CALORIES', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white)),
                              Text('WEEKLY AVG: 102 CAL', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: _muted)),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: bars.map((b) {
                              final hi = b.$1 == 'TUE';
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    width: 14,
                                    height: b.$2,
                                    decoration: BoxDecoration(
                                      color: hi ? _lime : const Color(0xFF4B5563),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    b.$1,
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      color: hi ? _lime : _muted,
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Personalized Plan Banner
                    const Text('PERSONALIZED PLAN', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white)),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: SizedBox(
                        height: 112,
                        width: double.infinity,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset('assets/images/apex_member.png', fit: BoxFit.cover),
                            Container(
                              padding: const EdgeInsets.all(16),
                              alignment: Alignment.bottomLeft,
                              color: const Color(0xFF14171C).withValues(alpha: 0.65),
                              child: const Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('CHEST WORKOUT', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)),
                                  Text('5-8 MIN', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _lime)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Navigation Bar
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              color: const Color(0xFF16191F),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.grid_view_rounded, color: _lime, size: 22),
                  Icon(Icons.pie_chart_outline_rounded, color: Color(0xFF6B7280), size: 22),
                  Icon(Icons.description_outlined, color: Color(0xFF6B7280), size: 22),
                  Icon(Icons.settings_outlined, color: Color(0xFF6B7280), size: 22),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.icon, required this.value, required this.label});
  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(color: const Color(0xFF2A2F38), borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFFC8E600), size: 20),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: Colors.white), overflow: TextOverflow.ellipsis),
            const SizedBox(height: 3),
            Text(label, style: const TextStyle(fontSize: 9.5, fontWeight: FontWeight.w700, color: Color(0xFF9CA3AF))),
          ],
        ),
      ),
    );
  }
}