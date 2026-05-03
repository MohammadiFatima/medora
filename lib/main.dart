import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const PatientFollowUpApp());
}

// ─────────────────────────── THEME ────────────────────────────────────────

class AppColors {
  static const teal = Color(0xFF00897B);
  static const tealLight = Color(0xFFE0F2F1);
  static const tealDark = Color(0xFF00695C);
  static const amber = Color(0xFFFFB300);
  static const amberLight = Color(0xFFFFF8E1);
  static const red = Color(0xFFE53935);
  static const redLight = Color(0xFFFFEBEE);
  static const green = Color(0xFF43A047);
  static const greenLight = Color(0xFFE8F5E9);
  static const surface = Color(0xFFF7FAFA);
  static const card = Color(0xFFFFFFFF);
  static const border = Color(0xFFE0EEEE);
  static const textPrimary = Color(0xFF1A2E2E);
  static const textSecondary = Color(0xFF607070);
  static const textMuted = Color(0xFF9DB4B4);
  static const bg = Color(0xFFF0F7F7);
}

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Nunito',
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.teal,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: AppColors.bg,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      foregroundColor: AppColors.textPrimary,
      titleTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: -0.3,
      ),
    ),
  cardTheme: CardThemeData(
  color: AppColors.card,
  elevation: 0,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
    side: const BorderSide(color: AppColors.border),
  ),
  margin: EdgeInsets.zero,
),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.teal, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      labelStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.tealLight,
      labelStyle: const TextStyle(color: AppColors.teal, fontSize: 12, fontWeight: FontWeight.w600),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.teal,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
      ),
    ),
  );
}

// ─────────────────────────── MOCK DATA ────────────────────────────────────

enum AdherenceStatus { green, yellow, red }

class Patient {
  final String id, name, phone, condition;
  final int age;
  final String sex;
  final DateTime lastVisit;
  final AdherenceStatus status;
  final bool hasActivePlan, optedIn;

  const Patient({
    required this.id,
    required this.name,
    required this.phone,
    required this.condition,
    required this.age,
    required this.sex,
    required this.lastVisit,
    required this.status,
    required this.hasActivePlan,
    required this.optedIn,
  });
}

class Medication {
  final String name, dose, frequency, foodRelation;
  final int durationDays;
  bool confirmed;
  Medication({
    required this.name,
    required this.dose,
    required this.frequency,
    required this.foodRelation,
    required this.durationDays,
    this.confirmed = false,
  });
}

class Investigation {
  final String name, deadline;
  bool done;
  Investigation({required this.name, required this.deadline, this.done = false});
}

class DoctorTask {
  final String patientName, message, aiSuggestion;
  final bool isRedFlag;
  DoctorTask({
    required this.patientName,
    required this.message,
    required this.aiSuggestion,
    required this.isRedFlag,
  });
}

final List<Patient> mockPatients = [
  Patient(
    id: '1',
    name: 'Ravi Kumar',
    phone: '+91 98765 43210',
    condition: 'Knee Osteoarthritis',
    age: 54,
    sex: 'M',
    lastVisit: DateTime.now().subtract(const Duration(days: 2)),
    status: AdherenceStatus.green,
    hasActivePlan: true,
    optedIn: true,
  ),
  Patient(
    id: '2',
    name: 'Lakshmi Devi',
    phone: '+91 87654 32109',
    condition: 'Lumbar Disc Herniation',
    age: 41,
    sex: 'F',
    lastVisit: DateTime.now().subtract(const Duration(days: 5)),
    status: AdherenceStatus.yellow,
    hasActivePlan: true,
    optedIn: true,
  ),
  Patient(
    id: '3',
    name: 'Suresh Babu',
    phone: '+91 76543 21098',
    condition: 'Rotator Cuff Injury',
    age: 38,
    sex: 'M',
    lastVisit: DateTime.now().subtract(const Duration(days: 1)),
    status: AdherenceStatus.red,
    hasActivePlan: true,
    optedIn: true,
  ),
  Patient(
    id: '4',
    name: 'Priya Sharma',
    phone: '+91 65432 10987',
    condition: 'Post-op Knee Replacement',
    age: 62,
    sex: 'F',
    lastVisit: DateTime.now().subtract(const Duration(days: 10)),
    status: AdherenceStatus.green,
    hasActivePlan: false,
    optedIn: true,
  ),
  Patient(
    id: '5',
    name: 'Mohammed Farhan',
    phone: '+91 54321 09876',
    condition: 'Ankle Sprain',
    age: 29,
    sex: 'M',
    lastVisit: DateTime.now().subtract(const Duration(days: 3)),
    status: AdherenceStatus.yellow,
    hasActivePlan: true,
    optedIn: false,
  ),
];

final List<DoctorTask> mockTasks = [
  DoctorTask(
    patientName: 'Suresh Babu',
    message: 'Doctor, my shoulder pain is now radiating down to my arm and I have numbness in my fingers. Is this serious?',
    aiSuggestion: 'This may indicate nerve involvement. I have flagged this as urgent. Please call the clinic at 040-XXXXXXXX or visit the nearest emergency room if symptoms worsen.',
    isRedFlag: true,
  ),
  DoctorTask(
    patientName: 'Lakshmi Devi',
    message: 'Can I take my pain medication before or after food? The bottle says different things.',
    aiSuggestion: 'Based on your prescription, Diclofenac should be taken after food to reduce stomach irritation. Your plan recommends taking it after meals.',
    isRedFlag: false,
  ),
];

// ─────────────────────────── APP ROOT ─────────────────────────────────────

class PatientFollowUpApp extends StatelessWidget {
  const PatientFollowUpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CareFollow — Dr. Ahmed\'s Clinic',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const MainShell(),
    );
  }
}

// ─────────────────────────── MAIN SHELL ───────────────────────────────────

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const PatientListScreen(),
    const InboxScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: AppColors.teal,
          unselectedItemColor: AppColors.textMuted,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.people_rounded),
              label: 'Patients',
            ),
            BottomNavigationBarItem(
              icon: Badge(
                label: Text('${mockTasks.length}'),
                isLabelVisible: mockTasks.isNotEmpty,
                child: const Icon(Icons.inbox_rounded),
              ),
              label: 'Inbox',
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────── DASHBOARD ────────────────────────────────────

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final greenCount = mockPatients.where((p) => p.status == AdherenceStatus.green).length;
    final yellowCount = mockPatients.where((p) => p.status == AdherenceStatus.yellow).length;
    final redCount = mockPatients.where((p) => p.status == AdherenceStatus.red).length;
    final todayVisits = 2;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Good morning, Dr. Ahmed 👋', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            Text(
              _formatDate(DateTime.now()),
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w400),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.tealLight,
              child: const Text('DA', style: TextStyle(color: AppColors.teal, fontSize: 12, fontWeight: FontWeight.w800)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary cards row
            Row(
              children: [
                Expanded(
                  child: _SummaryCard(
                    label: 'Active Patients',
                    value: '${mockPatients.length}',
                    icon: Icons.people_rounded,
                    color: AppColors.teal,
                    bgColor: AppColors.tealLight,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _SummaryCard(
                    label: 'Visits Today',
                    value: '$todayVisits',
                    icon: Icons.calendar_today_rounded,
                    color: const Color(0xFF5C6BC0),
                    bgColor: const Color(0xFFEDE7F6),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _SummaryCard(
                    label: 'Inbox Tasks',
                    value: '${mockTasks.length}',
                    icon: Icons.mark_email_unread_rounded,
                    color: AppColors.amber,
                    bgColor: AppColors.amberLight,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _SummaryCard(
                    label: 'Needs Attention',
                    value: '$redCount',
                    icon: Icons.warning_rounded,
                    color: AppColors.red,
                    bgColor: AppColors.redLight,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Adherence overview
            const _SectionHeader(title: 'Adherence Overview'),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _AdherenceBar(green: greenCount, yellow: yellowCount, red: redCount, total: mockPatients.length),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _AdherenceLegendItem(color: AppColors.green, label: 'On Track', count: greenCount),
                        _AdherenceLegendItem(color: AppColors.amber, label: 'Late', count: yellowCount),
                        _AdherenceLegendItem(color: AppColors.red, label: 'Critical', count: redCount),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Patients needing attention
            const _SectionHeader(title: 'Needs Attention'),
            const SizedBox(height: 12),
            ...mockPatients
                .where((p) => p.status == AdherenceStatus.red || p.status == AdherenceStatus.yellow)
                .map((p) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _PatientMiniCard(patient: p),
                    )),
            const SizedBox(height: 24),

            // Upcoming follow-ups
            const _SectionHeader(title: 'Upcoming Follow-ups'),
            const SizedBox(height: 12),
            _FollowupCard(
              name: 'Ravi Kumar',
              condition: 'Knee Osteoarthritis',
              dateLabel: 'Tomorrow, 10:30 AM',
              daysAway: 1,
            ),
            const SizedBox(height: 10),
            _FollowupCard(
              name: 'Lakshmi Devi',
              condition: 'Lumbar Disc Herniation',
              dateLabel: 'In 3 days, 11:00 AM',
              daysAway: 3,
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime d) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return '${days[d.weekday - 1]}, ${d.day} ${months[d.month - 1]} ${d.year}';
  }
}

class _SummaryCard extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color, bgColor;

  const _SummaryCard({required this.label, required this.value, required this.icon, required this.color, required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: color)),
                Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AdherenceBar extends StatelessWidget {
  final int green, yellow, red, total;
  const _AdherenceBar({required this.green, required this.yellow, required this.red, required this.total});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              flex: green,
              child: Container(
                height: 10,
                decoration: const BoxDecoration(
                  color: AppColors.green,
                  borderRadius: BorderRadius.horizontal(left: Radius.circular(8)),
                ),
              ),
            ),
            if (yellow > 0)
              Expanded(
                flex: yellow,
                child: Container(height: 10, color: AppColors.amber),
              ),
            if (red > 0)
              Expanded(
                flex: red,
                child: Container(
                  height: 10,
                  decoration: const BoxDecoration(
                    color: AppColors.red,
                    borderRadius: BorderRadius.horizontal(right: Radius.circular(8)),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _AdherenceLegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final int count;
  const _AdherenceLegendItem({required this.color, required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
        const SizedBox(height: 4),
        Text('$count', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: color)),
      ],
    );
  }
}

class _PatientMiniCard extends StatelessWidget {
  final Patient patient;
  const _PatientMiniCard({required this.patient});

  @override
  Widget build(BuildContext context) {
    final isRed = patient.status == AdherenceStatus.red;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PatientDetailScreen(patient: patient))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              _Avatar(name: patient.name, size: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(patient.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                    Text(patient.condition, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: isRed ? AppColors.redLight : AppColors.amberLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isRed ? '🔴 Critical' : '🟡 Late',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: isRed ? AppColors.red : AppColors.amber,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FollowupCard extends StatelessWidget {
  final String name, condition, dateLabel;
  final int daysAway;
  const _FollowupCard({required this.name, required this.condition, required this.dateLabel, required this.daysAway});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: daysAway == 1 ? AppColors.amberLight : AppColors.tealLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  '$daysAway\nd',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: daysAway == 1 ? AppColors.amber : AppColors.teal,
                    height: 1.1,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  Text(condition, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(Icons.schedule_rounded, size: 12, color: AppColors.textMuted),
                      const SizedBox(width: 4),
                      Text(dateLabel, style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────── PATIENT LIST ─────────────────────────────────

class PatientListScreen extends StatefulWidget {
  const PatientListScreen({super.key});

  @override
  State<PatientListScreen> createState() => _PatientListScreenState();
}

class _PatientListScreenState extends State<PatientListScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String _filter = 'all';

  List<Patient> get filtered {
    var list = mockPatients.where((p) {
      final q = _query.toLowerCase();
      final matches = p.name.toLowerCase().contains(q) || p.phone.contains(q);
      final filterOk = _filter == 'all' ||
          (_filter == 'active' && p.hasActivePlan) ||
          (_filter == 'no_plan' && !p.hasActivePlan) ||
          (_filter == 'opted_out' && !p.optedIn);
      return matches && filterOk;
    }).toList();
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patients'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateCarePlanScreen())),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('New Plan'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                hintText: 'Search by name or phone…',
                prefixIcon: Icon(Icons.search_rounded, color: AppColors.textMuted),
              ),
            ),
          ),
          // Filter chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(label: 'All', value: 'all', selected: _filter == 'all', onTap: () => setState(() => _filter = 'all')),
                  const SizedBox(width: 8),
                  _FilterChip(label: 'Active Plan', value: 'active', selected: _filter == 'active', onTap: () => setState(() => _filter = 'active')),
                  const SizedBox(width: 8),
                  _FilterChip(label: 'No Plan', value: 'no_plan', selected: _filter == 'no_plan', onTap: () => setState(() => _filter = 'no_plan')),
                  const SizedBox(width: 8),
                  _FilterChip(label: 'Opted Out', value: 'opted_out', selected: _filter == 'opted_out', onTap: () => setState(() => _filter = 'opted_out')),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Patient list
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) => _PatientListCard(patient: filtered[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label, value;
  final bool selected;
  final VoidCallback onTap;
  const _FilterChip({required this.label, required this.value, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.teal : AppColors.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? AppColors.teal : AppColors.border),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _PatientListCard extends StatelessWidget {
  final Patient patient;
  const _PatientListCard({required this.patient});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    String statusLabel;
    Color statusBg;
    switch (patient.status) {
      case AdherenceStatus.green:
        statusColor = AppColors.green;
        statusBg = AppColors.greenLight;
        statusLabel = 'On Track';
        break;
      case AdherenceStatus.yellow:
        statusColor = AppColors.amber;
        statusBg = AppColors.amberLight;
        statusLabel = 'Late';
        break;
      case AdherenceStatus.red:
        statusColor = AppColors.red;
        statusBg = AppColors.redLight;
        statusLabel = 'Critical';
        break;
    }

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PatientDetailScreen(patient: patient))),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              _Avatar(name: patient.name, size: 46),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(patient.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                        const SizedBox(width: 6),
                        Text(
                          '${patient.age}y ${patient.sex}',
                          style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(patient.condition, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.phone_rounded, size: 12, color: AppColors.textMuted),
                        const SizedBox(width: 4),
                        Text(patient.phone, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                        const SizedBox(width: 10),
                        if (!patient.optedIn)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.amberLight,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text('Not opted in', style: TextStyle(fontSize: 10, color: AppColors.amber, fontWeight: FontWeight.w600)),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(8)),
                    child: Text(statusLabel, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _daysAgo(patient.lastVisit),
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _daysAgo(DateTime d) {
    final diff = DateTime.now().difference(d).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return '$diff days ago';
  }
}

// ─────────────────────────── PATIENT DETAIL ───────────────────────────────

class PatientDetailScreen extends StatefulWidget {
  final Patient patient;
  const PatientDetailScreen({super.key, required this.patient});

  @override
  State<PatientDetailScreen> createState() => _PatientDetailScreenState();
}

class _PatientDetailScreenState extends State<PatientDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Medication> medications = [
    Medication(name: 'Diclofenac 50mg', dose: '50mg', frequency: '1-0-1', foodRelation: 'After food', durationDays: 7, confirmed: true),
    Medication(name: 'Pantoprazole 40mg', dose: '40mg', frequency: '1-0-0', foodRelation: 'Before food', durationDays: 7),
    Medication(name: 'Calcium + D3', dose: '500mg', frequency: '0-0-1', foodRelation: 'After food', durationDays: 30, confirmed: true),
  ];

  final List<Investigation> investigations = [
    Investigation(name: 'X-Ray Knee AP/Lateral', deadline: 'Within 3 days', done: true),
    Investigation(name: 'CBC + ESR', deadline: 'Before next visit', done: false),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.patient;
    return Scaffold(
      appBar: AppBar(
        title: Text(p.name),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateCarePlanScreen())),
              icon: const Icon(Icons.add, size: 16),
              label: const Text('New Plan'),
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), textStyle: const TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Patient header
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              children: [
                Row(
                  children: [
                    _Avatar(name: p.name, size: 52),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(p.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
                              const SizedBox(width: 8),
                              _AdherenceBadge(status: p.status),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text('${p.age} yrs • ${p.sex} • ${p.condition}', style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.phone_rounded, size: 13, color: AppColors.textMuted),
                              const SizedBox(width: 4),
                              Text(p.phone, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: p.optedIn ? AppColors.greenLight : AppColors.amberLight,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  p.optedIn ? '✓ Opted In' : 'Not Opted In',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: p.optedIn ? AppColors.green : AppColors.amber,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TabBar(
                  controller: _tabController,
                  labelColor: AppColors.teal,
                  unselectedLabelColor: AppColors.textMuted,
                  indicatorColor: AppColors.teal,
                  indicatorWeight: 2.5,
                  labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                  tabs: const [
                    Tab(text: 'Care Plan'),
                    Tab(text: 'History'),
                    Tab(text: 'Messages'),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _CarePlanTab(medications: medications, investigations: investigations),
                const _HistoryTab(),
                const _MessagesTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CarePlanTab extends StatefulWidget {
  final List<Medication> medications;
  final List<Investigation> investigations;
  const _CarePlanTab({required this.medications, required this.investigations});

  @override
  State<_CarePlanTab> createState() => _CarePlanTabState();
}

class _CarePlanTabState extends State<_CarePlanTab> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status banner
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.tealLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.teal.withOpacity(0.2)
            ),),
            child: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: AppColors.teal, size: 20),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text('Plan active — reminders running', style: TextStyle(color: AppColors.teal, fontWeight: FontWeight.w700, fontSize: 14)),
                ),
                Text('Day 2 of 7', style: TextStyle(color: AppColors.teal.withOpacity(0.7), fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Medications
          const _SectionHeader(title: 'Medications'),
          const SizedBox(height: 10),
          ...widget.medications.map((med) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: med.confirmed ? AppColors.greenLight : AppColors.tealLight,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.medication_rounded,
                            color: med.confirmed ? AppColors.green : AppColors.teal,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(med.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                              const SizedBox(height: 2),
                              Text(
                                '${med.frequency} • ${med.foodRelation} • ${med.durationDays} days',
                                style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        if (med.confirmed)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: AppColors.greenLight, borderRadius: BorderRadius.circular(6)),
                            child: const Text('✓ Taken', style: TextStyle(color: AppColors.green, fontSize: 11, fontWeight: FontWeight.w700)),
                          )
                        else
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: AppColors.amberLight, borderRadius: BorderRadius.circular(6)),
                            child: const Text('Pending', style: TextStyle(color: AppColors.amber, fontSize: 11, fontWeight: FontWeight.w700)),
                          ),
                      ],
                    ),
                  ),
                ),
              )),
          const SizedBox(height: 16),

          // Investigations
          const _SectionHeader(title: 'Investigations'),
          const SizedBox(height: 10),
          ...widget.investigations.map((inv) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: inv.done ? AppColors.greenLight : AppColors.redLight,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.science_rounded,
                            color: inv.done ? AppColors.green : AppColors.red,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(inv.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                              const SizedBox(height: 2),
                              Text(inv.deadline, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                            ],
                          ),
                        ),
                        if (inv.done)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: AppColors.greenLight, borderRadius: BorderRadius.circular(6)),
                            child: const Text('✓ Done', style: TextStyle(color: AppColors.green, fontSize: 11, fontWeight: FontWeight.w700)),
                          )
                        else
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: AppColors.redLight, borderRadius: BorderRadius.circular(6)),
                            child: const Text('Pending', style: TextStyle(color: AppColors.red, fontSize: 11, fontWeight: FontWeight.w700)),
                          ),
                      ],
                    ),
                  ),
                ),
              )),
          const SizedBox(height: 16),

          // Follow-up visit
          const _SectionHeader(title: 'Follow-up Visit'),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(color: AppColors.tealLight, borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text('15', style: TextStyle(color: AppColors.teal, fontWeight: FontWeight.w800, fontSize: 18, height: 1)),
                        Text('JUL', style: TextStyle(color: AppColors.teal, fontWeight: FontWeight.w600, fontSize: 10)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Tuesday, 15 July 2025', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                        SizedBox(height: 2),
                        Text('10:30 AM • Dr. Ahmed\'s Clinic', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        SizedBox(height: 4),
                        Text('Reminders: 3 days before, 1 day before, morning of', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.greenLight, borderRadius: BorderRadius.circular(6)),
                    child: const Text('Confirmed', style: TextStyle(color: AppColors.green, fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Instructions
          const _SectionHeader(title: 'Patient Instructions'),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Apply ice pack for 15 minutes twice daily. Avoid climbing stairs. Keep the knee elevated while resting. Use the knee brace provided during walking.',
                    style: TextStyle(fontSize: 14, height: 1.5, color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryTab extends StatelessWidget {
  const _HistoryTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _VisitHistoryItem(
          date: 'July 13, 2025 (Today)',
          diagnosis: 'Knee Osteoarthritis — Grade II',
          medications: 3,
          investigations: 2,
          isCurrent: true,
        ),
        _VisitHistoryItem(
          date: 'June 5, 2025',
          diagnosis: 'Knee pain, initial assessment',
          medications: 2,
          investigations: 1,
          isCurrent: false,
        ),
        _VisitHistoryItem(
          date: 'March 18, 2025',
          diagnosis: 'Routine check — knee stiffness',
          medications: 1,
          investigations: 0,
          isCurrent: false,
        ),
      ],
    );
  }
}

class _VisitHistoryItem extends StatelessWidget {
  final String date, diagnosis;
  final int medications, investigations;
  final bool isCurrent;
  const _VisitHistoryItem({
    required this.date,
    required this.diagnosis,
    required this.medications,
    required this.investigations,
    required this.isCurrent,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                margin: const EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCurrent ? AppColors.teal : AppColors.textMuted,
                ),
              ),
              Expanded(
                child: Container(
                  width: 2,
                  color: AppColors.border,
                  margin: const EdgeInsets.symmetric(vertical: 4),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(date, style: TextStyle(fontSize: 12, color: isCurrent ? AppColors.teal : AppColors.textMuted, fontWeight: FontWeight.w600)),
                          if (isCurrent) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(color: AppColors.tealLight, borderRadius: BorderRadius.circular(4)),
                              child: const Text('Current', style: TextStyle(fontSize: 10, color: AppColors.teal, fontWeight: FontWeight.w700)),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(diagnosis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _PillChip(label: '💊 $medications meds'),
                          const SizedBox(width: 6),
                          if (investigations > 0) _PillChip(label: '🔬 $investigations tests'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PillChip extends StatelessWidget {
  final String label;
  const _PillChip({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(6), border: Border.all(color: AppColors.border)),
      child: Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
    );
  }
}

class _MessagesTab extends StatelessWidget {
  const _MessagesTab();

  @override
  Widget build(BuildContext context) {
    final messages = [
      _MockMessage(text: 'Hello! Dr. Ahmed\'s Clinic here. Your consultation summary: Knee Osteoarthritis · 3 medications · 2 tests · follow-up July 15.\n\nReply with menu for options.', isOutgoing: true, time: '11:05 AM', isSystem: true),
      _MockMessage(text: 'Time for Diclofenac 50mg (1 tab after food) 🕗 8:00 AM\n\nReply: done | later', isOutgoing: true, time: '8:00 AM', isSystem: true),
      _MockMessage(text: 'done', isOutgoing: false, time: '8:12 AM'),
      _MockMessage(text: 'Great! ✅ Diclofenac taken. Next reminder at 8:00 PM.', isOutgoing: true, time: '8:12 AM', isSystem: true),
      _MockMessage(text: 'Can I take this medicine with milk?', isOutgoing: false, time: '10:30 AM'),
      _MockMessage(text: 'Diclofenac should be taken after food but not specifically with milk. Water is preferred. I\'ve flagged this for Dr. Ahmed to confirm.', isOutgoing: true, time: '10:31 AM', isSystem: true),
    ];

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: messages.length,
            itemBuilder: (_, i) => _MessageBubble(message: messages[i]),
          ),
        ),
        // One-off message input
        Container(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Send a message to patient…',
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  ),
                  maxLines: 1,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MockMessage {
  final String text, time;
  final bool isOutgoing, isSystem;
  const _MockMessage({required this.text, required this.time, required this.isOutgoing, this.isSystem = false});
}

class _MessageBubble extends StatelessWidget {
  final _MockMessage message;
  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isOut = message.isOutgoing;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: isOut ? MainAxisAlignment.start : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (isOut) ...[
            Container(
              width: 28,
              height: 28,
              margin: const EdgeInsets.only(right: 8, bottom: 2),
              decoration: BoxDecoration(color: AppColors.tealLight, shape: BoxShape.circle),
              child: const Icon(Icons.smart_toy_rounded, size: 14, color: AppColors.teal),
            ),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isOut ? Colors.white : AppColors.teal,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isOut ? 4 : 16),
                  bottomRight: Radius.circular(isOut ? 16 : 4),
                ),
                border: isOut ? Border.all(color: AppColors.border) : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: TextStyle(
                      color: isOut ? AppColors.textPrimary : Colors.white,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message.time,
                    style: TextStyle(
                      color: isOut ? AppColors.textMuted : Colors.white.withOpacity(0.7),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (!isOut) const SizedBox(width: 36),
        ],
      ),
    );
  }
}

// ─────────────────────────── CREATE CARE PLAN ────────────────────────────

class CreateCarePlanScreen extends StatefulWidget {
  const CreateCarePlanScreen({super.key});

  @override
  State<CreateCarePlanScreen> createState() => _CreateCarePlanScreenState();
}

class _CreateCarePlanScreenState extends State<CreateCarePlanScreen> {
  final _conditionController = TextEditingController(text: 'Knee Osteoarthritis');
  final _instructionsController = TextEditingController(
      text: 'Apply ice pack for 15 minutes twice daily. Avoid climbing stairs.');

  final List<Map<String, String>> _medications = [
    {'name': 'Diclofenac 50mg', 'frequency': '1-0-1', 'food': 'After food', 'days': '7'},
  ];

  final List<Map<String, String>> _investigations = [
    {'name': 'X-Ray Knee AP/Lateral', 'deadline': '3 days'},
  ];

  String _selectedPatient = 'Ravi Kumar';
  String _followUpDate = 'July 15, 2025';
  bool _showPreview = false;

  @override
  Widget build(BuildContext context) {
    if (_showPreview) return _buildPreview(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Care Plan'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: 0.6,
            backgroundColor: AppColors.border,
            valueColor: const AlwaysStoppedAnimation(AppColors.teal),
            minHeight: 3,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Patient header
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Patient', style: TextStyle(color: AppColors.textMuted, fontSize: 12, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedPatient,
                      decoration: const InputDecoration(labelText: 'Select patient'),
                      items: mockPatients
                          .map((p) => DropdownMenuItem(value: p.name, child: Text(p.name)))
                          .toList(),
                      onChanged: (v) => setState(() => _selectedPatient = v!),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _conditionController,
                      decoration: const InputDecoration(labelText: 'Condition / visit reason'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Medications
            _SectionHeader(
              title: 'Medications',
              trailing: TextButton.icon(
                onPressed: () => setState(() => _medications.add({'name': '', 'frequency': '1-0-1', 'food': 'After food', 'days': '5'})),
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add'),
                style: TextButton.styleFrom(foregroundColor: AppColors.teal),
              ),
            ),
            const SizedBox(height: 10),
            ..._medications.asMap().entries.map((entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _MedicationFormCard(
                    index: entry.key,
                    data: entry.value,
                    onRemove: () => setState(() => _medications.removeAt(entry.key)),
                    onChange: (key, val) => setState(() => _medications[entry.key][key] = val),
                  ),
                )),
            const SizedBox(height: 8),

            // Investigations
            _SectionHeader(
              title: 'Investigations',
              trailing: TextButton.icon(
                onPressed: () => setState(() => _investigations.add({'name': '', 'deadline': 'Before next visit'})),
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add'),
                style: TextButton.styleFrom(foregroundColor: AppColors.teal),
              ),
            ),
            const SizedBox(height: 10),
            ..._investigations.asMap().entries.map((entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _InvestigationFormCard(
                    data: entry.value,
                    onRemove: () => setState(() => _investigations.removeAt(entry.key)),
                    onChange: (key, val) => setState(() => _investigations[entry.key][key] = val),
                  ),
                )),
            const SizedBox(height: 8),

            // Follow-up
            const _SectionHeader(title: 'Follow-up Visit'),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      readOnly: true,
                      controller: TextEditingController(text: _followUpDate),
                      decoration: const InputDecoration(
                        labelText: 'Follow-up date',
                        prefixIcon: Icon(Icons.calendar_today_rounded),
                        suffixIcon: Icon(Icons.edit_calendar_rounded, color: AppColors.teal),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: AppColors.tealLight, borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        children: const [
                          Icon(Icons.notifications_rounded, size: 16, color: AppColors.teal),
                          SizedBox(width: 8),
                          Text('Reminders: 3 days before, 1 day before, morning of', style: TextStyle(color: AppColors.teal, fontSize: 12, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Instructions
            const _SectionHeader(title: 'Patient Instructions'),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _instructionsController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'Enter instructions to send verbatim to patient on WhatsApp…',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.save_outlined, size: 18),
                    label: const Text('Save Draft'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.teal,
                      side: const BorderSide(color: AppColors.teal),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() => _showPreview = true),
                    icon: const Icon(Icons.preview_rounded, size: 18),
                    label: const Text('Preview & Send'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildPreview(BuildContext context) {
    final totalMessages = _medications.length * 14 + _investigations.length * 2 + 3 + 1;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => setState(() => _showPreview = false),
        ),
        title: const Text('Reminder Preview'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.teal, AppColors.tealDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Sending to', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(_selectedPatient, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20)),
                  const SizedBox(height: 16),
                  const Divider(color: Colors.white24),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _PreviewStat(label: 'Total Messages', value: '$totalMessages'),
                      const SizedBox(width: 20),
                      _PreviewStat(label: 'Duration', value: '7 days'),
                      const SizedBox(width: 20),
                      _PreviewStat(label: 'Language', value: 'English'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const _SectionHeader(title: 'Message Schedule'),
            const SizedBox(height: 10),
            _PreviewMessageItem(time: 'Now', type: 'Welcome', description: 'Consultation summary & options menu'),
            _PreviewMessageItem(time: 'Daily 8 AM', type: 'Medication', description: 'Diclofenac 50mg — for 7 days'),
            _PreviewMessageItem(time: 'Daily 8 PM', type: 'Medication', description: 'Diclofenac 50mg (evening)'),
            _PreviewMessageItem(time: 'Day 1', type: 'Investigation', description: 'X-Ray Knee reminder'),
            _PreviewMessageItem(time: 'July 12 (3d before)', type: 'Follow-up', description: 'Appointment reminder'),
            _PreviewMessageItem(time: 'July 14 (1d before)', type: 'Follow-up', description: 'Appointment reminder'),
            _PreviewMessageItem(time: 'July 15 AM', type: 'Follow-up', description: 'Morning of appointment'),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Row(
                        children: [
                          Icon(Icons.check_circle_rounded, color: Colors.white),
                          SizedBox(width: 10),
                          Text('Care plan activated! Reminders scheduled.'),
                        ],
                      ),
                      backgroundColor: AppColors.teal,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                    ),
                  );
                  Navigator.popUntil(context, (r) => r.isFirst);
                },
                icon: const Icon(Icons.send_rounded, size: 18),
                label: const Text('Send & Start Reminders'),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewStat extends StatelessWidget {
  final String label, value;
  const _PreviewStat({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ],
    );
  }
}

class _PreviewMessageItem extends StatelessWidget {
  final String time, type, description;
  const _PreviewMessageItem({required this.time, required this.type, required this.description});

  Color get typeColor {
    if (type == 'Welcome') return AppColors.teal;
    if (type == 'Medication') return const Color(0xFF5C6BC0);
    if (type == 'Investigation') return AppColors.amber;
    return AppColors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: typeColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(type, style: TextStyle(color: typeColor, fontSize: 11, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(description, style: const TextStyle(fontSize: 13))),
              Text(time, style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }
}

class _MedicationFormCard extends StatelessWidget {
  final int index;
  final Map<String, String> data;
  final VoidCallback onRemove;
  final void Function(String, String) onChange;

  const _MedicationFormCard({required this.index, required this.data, required this.onRemove, required this.onChange});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(color: AppColors.tealLight, borderRadius: BorderRadius.circular(8)),
                  child: Center(child: Text('${index + 1}', style: const TextStyle(color: AppColors.teal, fontWeight: FontWeight.w800, fontSize: 12))),
                ),
                const SizedBox(width: 10),
                const Expanded(child: Text('Medication', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textSecondary, fontSize: 13))),
                IconButton(icon: const Icon(Icons.close_rounded, size: 18, color: AppColors.textMuted), onPressed: onRemove),
              ],
            ),
            const SizedBox(height: 10),
            TextFormField(
              initialValue: data['name'],
              onChanged: (v) => onChange('name', v),
              decoration: const InputDecoration(labelText: 'Drug name & dose'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: data['frequency'],
                    decoration: const InputDecoration(labelText: 'Frequency'),
                    items: ['1-0-0', '0-0-1', '1-0-1', '1-1-1', '0-1-1']
                        .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                        .toList(),
                    onChanged: (v) => onChange('frequency', v!),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    initialValue: data['days'],
                    onChanged: (v) => onChange('days', v),
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Days', suffixText: 'days'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: data['food'],
              decoration: const InputDecoration(labelText: 'Food relation'),
              items: ['Before food', 'After food', 'With food']
                  .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                  .toList(),
              onChanged: (v) => onChange('food', v!),
            ),
          ],
        ),
      ),
    );
  }
}

class _InvestigationFormCard extends StatelessWidget {
  final Map<String, String> data;
  final VoidCallback onRemove;
  final void Function(String, String) onChange;

  const _InvestigationFormCard({required this.data, required this.onRemove, required this.onChange});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(color: AppColors.amberLight, borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.science_rounded, size: 16, color: AppColors.amber),
                ),
                const SizedBox(width: 10),
                const Expanded(child: Text('Investigation', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textSecondary, fontSize: 13))),
                IconButton(icon: const Icon(Icons.close_rounded, size: 18, color: AppColors.textMuted), onPressed: onRemove),
              ],
            ),
            const SizedBox(height: 10),
            TextFormField(
              initialValue: data['name'],
              onChanged: (v) => onChange('name', v),
              decoration: const InputDecoration(labelText: 'Test name'),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: data['deadline'],
              decoration: const InputDecoration(labelText: 'When to do'),
              items: ['Within 1 day', 'Within 3 days', 'Within 1 week', 'Before next visit']
                  .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                  .toList(),
              onChanged: (v) => onChange('deadline', v!),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────── INBOX ────────────────────────────────────────

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  List<DoctorTask> tasks = List.from(mockTasks);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Doctor Inbox'),
            Text('${tasks.length} item${tasks.length == 1 ? '' : 's'} need your attention',
                style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w400)),
          ],
        ),
      ),
      body: tasks.isEmpty
          ? _EmptyInbox()
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: tasks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) => _TaskCard(
                task: tasks[i],
                onResolve: () => setState(() => tasks.removeAt(i)),
              ),
            ),
    );
  }
}

class _EmptyInbox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(color: AppColors.greenLight, shape: BoxShape.circle),
            child: const Icon(Icons.check_circle_rounded, color: AppColors.green, size: 40),
          ),
          const SizedBox(height: 16),
          const Text('All clear!', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20, color: AppColors.textPrimary)),
          const SizedBox(height: 6),
          const Text('No patient queries need your attention.', style: TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _TaskCard extends StatefulWidget {
  final DoctorTask task;
  final VoidCallback onResolve;

  const _TaskCard({
    required this.task,
    required this.onResolve,
  });

  @override
  State<_TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<_TaskCard> {
  late TextEditingController _replyController;
  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    _replyController =
        TextEditingController(text: widget.task.aiSuggestion);
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.task;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: task.isRedFlag
              ? AppColors.red.withOpacity(0.4)
              : AppColors.border,
          width: task.isRedFlag ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          InkWell(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _Avatar(name: task.patientName, size: 38),
                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              task.patientName,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14),
                            ),
                            const SizedBox(width: 8),

                            if (task.isRedFlag)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.redLight,
                                  borderRadius:
                                      BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  '🚨 Red Flag',
                                  style: TextStyle(
                                    color: AppColors.red,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        Text(
                          task.message,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Icon(
                    _expanded
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    color: AppColors.textMuted,
                  ),
                ],
              ),
            ),
          ),

          // EXPANDED SECTION
          if (_expanded)
            Padding(
              padding:
                  const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(),
                  const SizedBox(height: 8),

                  const Text(
                    'AI Suggested Reply',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 6),

                  TextField(
                    controller: _replyController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Edit reply before sending...',
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: widget.onResolve,
                          child: const Text('Send Reply'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────── SHARED WIDGETS ───────────────────────────────

class _Avatar extends StatelessWidget {
  final String name;
  final double size;
  const _Avatar({required this.name, required this.size});

  Color _colorFromName(String name) {
    final colors = [
      const Color(0xFF00897B),
      const Color(0xFF5C6BC0),
      const Color(0xFF43A047),
      const Color(0xFFE53935),
      const Color(0xFFFFB300),
      const Color(0xFF8E24AA),
      const Color(0xFF00ACC1),
    ];
    return colors[name.codeUnitAt(0) % colors.length];
  }

  String get initials {
    final parts = name.split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}';
    return name.isNotEmpty ? name[0] : '?';
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorFromName(name);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          initials.toUpperCase(),
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w800,
            fontSize: size * 0.3,
          ),
        ),
      ),
    );
  }
}

class _AdherenceBadge extends StatelessWidget {
  final AdherenceStatus status;
  const _AdherenceBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    Color bgColor;
    String label;
    switch (status) {
      case AdherenceStatus.green:
        color = AppColors.green;
        bgColor = AppColors.greenLight;
        label = '● On Track';
        break;
      case AdherenceStatus.yellow:
        color = AppColors.amber;
        bgColor = AppColors.amberLight;
        label = '● Late';
        break;
      case AdherenceStatus.red:
        color = AppColors.red;
        bgColor = AppColors.redLight;
        label = '● Critical';
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700)),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;
  const _SectionHeader({required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
        const Spacer(),
        if (trailing != null) trailing!,
      ],
    );
  }
}