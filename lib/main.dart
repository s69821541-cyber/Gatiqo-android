import 'package:flutter/material.dart';

void main() {
  runApp(const GatiqoApp());
}

const Color navy = Color(0xFF092B59);
const Color blue = Color(0xFF1769E8);
const Color paleBlue = Color(0xFFF3F7FD);

class GatiqoApp extends StatelessWidget {
  const GatiqoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GATIQO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: paleBlue,
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final pages = const [
    HomePage(),
    SearchPage(),
    PnrPage(),
    StationPage(),
    SavedPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: blue),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.train_outlined),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.confirmation_number_outlined),
            label: 'PNR',
          ),
          NavigationDestination(
            icon: Icon(Icons.location_on_outlined),
            label: 'Stations',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            label: 'Saved',
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final fromController = TextEditingController(text: 'Guwahati');
  final toController = TextEditingController(text: 'New Delhi');
  DateTime journeyDate = DateTime.now();

  @override
  void dispose() {
    fromController.dispose();
    toController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: blue,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.train,
                  color: Colors.white,
                  size: 27,
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GATIQO',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: navy,
                      letterSpacing: 1.5,
                    ),
                  ),
                  Text(
                    'YOUR JOURNEY, CONNECTED',
                    style: TextStyle(
                      fontSize: 9,
                      letterSpacing: 1.2,
                      color: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const CircleAvatar(
                backgroundColor: Color(0xFFE3EDFC),
                child: Icon(Icons.person_outline, color: navy),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navy, blue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TRAVEL SMARTER',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Your train journey.\nUnder control.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    height: 1.2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 17),
                Row(
                  children: [
                    Icon(Icons.train, color: Colors.white, size: 42),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Search trains, explore coaches and follow your journey.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Plan your journey',
            style: TextStyle(
              fontSize: 20,
              color: navy,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: navy.withOpacity(0.06),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                _stationField(
                  'FROM',
                  fromController,
                  Icons.trip_origin,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: () {
                      final oldFrom = fromController.text;
                      fromController.text = toController.text;
                      toController.text = oldFrom;
                    },
                    icon: const Icon(Icons.swap_vert, color: blue),
                  ),
                ),
                _stationField(
                  'TO',
                  toController,
                  Icons.location_on_outlined,
                ),
                const Divider(height: 28),
                Row(
                  children: [
                    const Icon(Icons.calendar_month, color: blue),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${journeyDate.day}/${journeyDate.month}/${journeyDate.year}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: journeyDate,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(
                            const Duration(days: 365),
                          ),
                        );
                        if (date != null) {
                          setState(() => journeyDate = date);
                        }
                      },
                      child: const Text('Change'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SearchPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.search),
                    label: const Text(
                      'SEARCH TRAINS',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Quick access',
            style: TextStyle(
              color: navy,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _quickCard(
                Icons.radar,
                'Live Status',
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SearchPage(),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              _quickCard(
                Icons.confirmation_number_outlined,
                'PNR Status',
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PnrPage(),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              _quickCard(
                Icons.event_seat_outlined,
                'Coach Seats',
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CoachListPage(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const DemoNotice(),
        ],
      ),
    );
  }

  Widget _stationField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return Row(
      children: [
        Icon(icon, color: blue),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              labelText: label,
              border: InputBorder.none,
              labelStyle: const TextStyle(
                fontSize: 11,
                color: Colors.blueGrey,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _quickCard(
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 17,
            horizontal: 5,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(icon, color: blue, size: 25),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const PageHeading(title: 'Train Search'),
          const Text(
            'Train search will display results after a railway data service is connected.',
          ),
          const SizedBox(height: 18),
          const DemoNotice(),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CoachListPage(),
                ),
              );
            },
            icon: const Icon(Icons.event_seat),
            label: const Text('EXPLORE COACH LAYOUTS'),
          ),
        ],
      ),
    );
  }
}class TrainDetailsPage extends StatelessWidget {
  const TrainDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Train Details')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navy, blue],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('TRAIN INFORMATION',
                    style: TextStyle(color: Colors.white70)),
                SizedBox(height: 12),
                Text(
                  'Explore your train',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Coach composition and journey details',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CoachListPage(),
                ),
              );
            },
            icon: const Icon(Icons.event_seat),
            label: const Text('VIEW COACH COMPOSITION'),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const TrackPage(),
                ),
              );
            },
            icon: const Icon(Icons.location_searching),
            label: const Text('TRACK TRAIN'),
          ),
          const SizedBox(height: 20),
          const DemoNotice(),
        ],
      ),
    );
  }
}

class TrackPage extends StatelessWidget {
  const TrackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Train Status')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Icon(Icons.location_on, size: 55, color: blue),
          SizedBox(height: 15),
          Text(
            'Live train tracking',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: navy,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          DemoNotice(),
          SizedBox(height: 20),
          RouteStop(title: 'Starting station'),
          RouteStop(title: 'Intermediate station'),
          RouteStop(title: 'Next station'),
          RouteStop(title: 'Destination'),
        ],
      ),
    );
  }
}

class RouteStop extends StatelessWidget {
  final String title;

  const RouteStop({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.circle_outlined, color: blue),
      title: Text(title),
      subtitle: const Text('Route information unavailable'),
    );
  }
}

class CoachListPage extends StatelessWidget {
  const CoachListPage({super.key});

  static const List<String> coaches = [
    'H1',
    'A1',
    'A2',
    'B1',
    'B2',
    'B3',
    'S1',
    'S2',
    'S3',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coach Composition')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Select a coach',
            style: TextStyle(
              color: navy,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text('Tap a coach to view its berth layout.'),
          const SizedBox(height: 18),
          ...coaches.map((coach) {
            return InkWell(
              onTap: () {
                final type = coach.startsWith('A')
                    ? '2A'
                    : coach.startsWith('B')
                        ? '3A'
                        : 'SL';

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BerthPage(
                      coach: coach,
                      type: type,
                    ),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 11),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2EAF5)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.train, color: blue, size: 28),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        'Coach $coach',
                        style: const TextStyle(
                          color: navy,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Text(
                      'VIEW BERTHS',
                      style: TextStyle(
                        color: blue,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: blue),
                  ],
                ),
              ),
            );
          }),
          const DemoNotice(),
        ],
      ),
    );
  }
}

class BerthPage extends StatelessWidget {
  final String coach;
  final String type;

  const BerthPage({
    super.key,
    required this.coach,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final isThreeAC = type == '3A';

    return Scaffold(
      appBar: AppBar(title: Text('Coach $coach • Berth Layout')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(
            isThreeAC ? '3AC Berth Layout' : '2AC Berth Layout',
            style: const TextStyle(
              color: navy,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Illustrative standard berth arrangement.',
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Text(
                  'WINDOW',
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 15),
                if (isThreeAC) ...[
                  _berthRow(['1 LB', '2 MB', '3 UB']),
                  const SizedBox(height: 24),
                  _berthRow(['4 LB', '5 MB', '6 UB']),
                  const SizedBox(height: 24),
                  _sideBerths('7 SL', '8 SU'),
                ] else ...[
                  _berthRow(['1 LB', '2 UB']),
                  const SizedBox(height: 24),
                  _berthRow(['3 LB', '4 UB']),
                  const SizedBox(height: 24),
                  _sideBerths('5 SL', '6 SU'),
                ],
                const SizedBox(height: 20),
                const Divider(),
                const Text(
                  'LB = Lower Berth\n'
                  'MB = Middle Berth\n'
                  'UB = Upper Berth\n'
                  'SL = Side Lower\n'
                  'SU = Side Upper',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 11,
                    height: 1.8,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const DemoNotice(),
        ],
      ),
    );
  }

  Widget _berthRow(List<String> labels) {
    return Row(
      children: labels.map((label) {
        return Expanded(
          child: Container(
            height: 75,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFE5EFFF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: blue),
            ),
            child: Center(
              child: Text(
                label,
                style: const TextStyle(
                  color: navy,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _sideBerths(String first, String second) {
    return Row(
      children: [
        const Expanded(
          flex: 3,
          child: Center(
            child: Text(
              'AISLE',
              style: TextStyle(
                color: Colors.blueGrey,
                letterSpacing: 2,
                fontSize: 10,
              ),
            ),
          ),
        ),
        Expanded(
          child: Column(
            children: [
              _sideBox(first),
              const SizedBox(height: 10),
              _sideBox(second),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sideBox(String label) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: const Color(0xFFD9E9FF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: blue),
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: navy,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class PnrPage extends StatefulWidget {
  const PnrPage({super.key});

  @override
  State<PnrPage> createState() => _PnrPageState();
}

class _PnrPageState extends State<PnrPage> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const PageHeading(title: 'PNR Status'),
          const Text('Enter your 10-digit PNR number.'),
          const SizedBox(height: 18),
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            maxLength: 10,
            decoration: InputDecoration(
              hintText: 'Enter PNR number',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.length != 10) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Enter a valid 10-digit PNR number.'),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Live PNR checking is not connected yet.',
                    ),
                  ),
                );
              }
            },
            child: const Text('CHECK PNR'),
          ),
          const SizedBox(height: 20),
          const DemoNotice(),
        ],
      ),
    );
  }
}

class StationPage extends StatelessWidget {
  const StationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const PageHeading(title: 'Station Live Board'),
          const Text('Search for a railway station.'),
          const SizedBox(height: 18),
          TextField(
            decoration: InputDecoration(
              hintText: 'Enter station name or code',
              prefixIcon: const Icon(Icons.search, color: blue),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const DemoNotice(),
        ],
      ),
    );
  }
}

class SavedPage extends StatelessWidget {
  const SavedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeading(title: 'Saved Trains'),
            SizedBox(height: 18),
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.bookmark_border,
                    color: blue,
                    size: 55,
                  ),
                  SizedBox(height: 12),
                  Text('No saved trains yet.'),
                  Text(
                    'Your favourite trains will appear here.',
                    style: TextStyle(color: Colors.blueGrey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PageHeading extends StatelessWidget {
  final String title;

  const PageHeading({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: const TextStyle(
          color: navy,
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class DemoNotice extends StatelessWidget {
  const DemoNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F1FF),
        borderRadius: BorderRadius.circular(13),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: blue, size: 19),
          SizedBox(width: 9),
          Expanded(
            child: Text(
              'Demo interface only. Live train tracking, verified '
              'timetables, PNR results and actual coach formations '
              'require an authorised railway data service.',
              style: TextStyle(
                color: navy,
                fontSize: 11,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
