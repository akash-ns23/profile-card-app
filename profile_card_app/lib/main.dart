import 'package:flutter/material.dart';

void main() => runApp(const ProfileCardApp());

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF17243A);
    const navy = Color(0xFF10243D);
    const gold = Color(0xFFC9A86A);
    return MaterialApp(
      title: 'Profile Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
        scaffoldBackgroundColor: const Color(0xFFF4F6F9),
        fontFamily: 'Roboto',
      ),
      home: const ProfileHomePage(),
    );
  }
}

class ProfileHomePage extends StatelessWidget {
  const ProfileHomePage({super.key});

  static const navy = Color(0xFF10243D);
  static const gold = Color(0xFFC9A86A);
  static const ink = Color(0xFF17243A);
  static const muted = Color(0xFF7D8999);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth < 560;
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: compact ? 20 : 32,
                vertical: compact ? 24 : 40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 980),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: navy,
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: const Icon(Icons.person_outline_rounded,
                                color: Colors.white, size: 24),
                          ),
                          const SizedBox(width: 12),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('PROFILE', style: TextStyle(
                                color: ink, fontSize: 13,
                                fontWeight: FontWeight.w800, letterSpacing: 2.2)),
                              SizedBox(height: 2),
                              Text('Personal identity card', style: TextStyle(
                                color: muted, fontSize: 12)),
                            ],
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: const Color(0xFFE6EAF0)),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.verified_rounded, color: gold, size: 15),
                                SizedBox(width: 6),
                                Text('PROFILE', style: TextStyle(
                                  color: ink, fontSize: 10,
                                  fontWeight: FontWeight.w800, letterSpacing: 1.2)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: compact ? 28 : 42),
                      const Text('A little about me.', style: TextStyle(
                        color: ink, fontSize: 30, fontWeight: FontWeight.w800,
                        letterSpacing: -0.8)),
                      const SizedBox(height: 8),
                      const Text('One card. Your story. Your connections.',
                        style: TextStyle(color: muted, fontSize: 15)),
                      SizedBox(height: compact ? 24 : 32),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(color: const Color(0xFFE8ECF2)),
                          boxShadow: const [
                            BoxShadow(color: Color(0x1010243D),
                                blurRadius: 35, offset: Offset(0, 18)),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              height: compact ? 118 : 148,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [Color(0xFF203B5D), navy, Color(0xFF0B1728)],
                                ),
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(28)),
                              ),
                              child: Stack(
                                children: [
                                  Positioned(right: -18, top: -46,
                                    child: Container(
                                      width: 190, height: 190,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: Colors.white.withOpacity(.08),
                                            width: 28),
                                      ),
                                    )),
                                  Positioned(left: 26, top: 24,
                                    child: Text('PERSONAL PROFILE',
                                      style: TextStyle(color: Colors.white.withOpacity(.68),
                                        fontSize: 10, fontWeight: FontWeight.w700,
                                        letterSpacing: 2.4))),
                                  Positioned(right: 26, bottom: 24,
                                    child: Container(width: 34, height: 3,
                                      decoration: BoxDecoration(
                                        color: gold,
                                        borderRadius: BorderRadius.circular(10)))),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.fromLTRB(
                                  compact ? 22 : 38, 0, compact ? 22 : 38, 30),
                              child: Column(
                                children: [
                                  Transform.translate(
                                    offset: const Offset(0, -46),
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: const [
                                          BoxShadow(color: Color(0x18000000),
                                              blurRadius: 18, offset: Offset(0, 7))
                                        ],
                                      ),
                                      child: const CircleAvatar(
                                        radius: 48,
                                        backgroundColor: Color(0xFFE9EEF5),
                                        child: Text('AN', style: TextStyle(
                                          color: navy, fontSize: 29,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 1.5)),
                                      ),
                                    ),
                                  ),
                                  Transform.translate(
                                    offset: const Offset(0, -34),
                                    child: Column(
                                      children: [
                                        const Text('Akash N S',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(color: ink,
                                            fontSize: 27, fontWeight: FontWeight.w800,
                                            letterSpacing: -0.5)),
                                        const SizedBox(height: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 14, vertical: 7),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFF7F2E8),
                                            borderRadius: BorderRadius.circular(30)),
                                          child: const Text('APP DEVELOPMENT INTERN',
                                            style: TextStyle(color: Color(0xFF94743B),
                                              fontSize: 10, fontWeight: FontWeight.w800,
                                              letterSpacing: 1.2)),
                                        ),
                                        const SizedBox(height: 12),
                                        const Text('Building thoughtful digital experiences.',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(color: muted, fontSize: 14)),
                                      ],
                                    ),
                                  ),
                                  Transform.translate(
                                    offset: const Offset(0, -18),
                                    child: Column(
                                      children: [
                                        const Divider(color: Color(0xFFE9EDF2), height: 1),
                                        const SizedBox(height: 20),
                                        ContactRow(
                                          icon: Icons.mail_outline_rounded,
                                          label: 'EMAIL',
                                          value: 'akashns2306@gmail.com',
                                          compact: compact),
                                        const SizedBox(height: 14),
                                        ContactRow(
                                          icon: Icons.phone_iphone_rounded,
                                          label: 'PHONE',
                                          value: '+91 90000 00000',
                                          compact: compact),
                                        const SizedBox(height: 14),
                                        ContactRow(
                                          icon: Icons.location_on_outlined,
                                          label: 'LOCATION',
                                          value: 'Coimbatore, Tamil Nadu',
                                          compact: compact),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          const Icon(Icons.auto_awesome_rounded, color: gold, size: 17),
                          const SizedBox(width: 8),
                          Expanded(child: Text('Designed with clarity, confidence and care.',
                            style: TextStyle(color: muted, fontSize: compact ? 11 : 12))),
                          const Text('01 / 01', style: TextStyle(color: muted,
                            fontSize: 10, fontWeight: FontWeight.w700,
                            letterSpacing: 1.4)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool compact;

  const ContactRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.compact,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F6FA),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: const Color(0xFF203B5D), size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(
                color: Color(0xFF9AA4B2), fontSize: 9,
                fontWeight: FontWeight.w800, letterSpacing: 1.6)),
              const SizedBox(height: 5),
              Text(value, softWrap: true, style: TextStyle(
                color: const Color(0xFF26364C),
                fontSize: compact ? 12 : 14,
                fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ],
    );
  }
}
