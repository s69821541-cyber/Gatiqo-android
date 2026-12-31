
import 'package:flutter/material.dart';

void main() {
  runApp(const GatiqoApp());
}

const Color navy = Color(0xFF102D59);
const Color blue = Color(0xFF2165C5);
const Color pale = Color(0xFFEAF2FF);
const Color background = Color(0xFFF5F7FB);

class Train {
  final String number, name, from, to, departure, arrival;
  final List<String> coaches;

  const Train({
    required this.number,
    required this.name,
    required this.from,
    required this.to,
    required this.departure,
    required this.arrival,
    required this.coaches,
  });
}

// DEMO DATA ONLY — not verified live railway formations.
const List<Train> sampleTrains = [
  Train(number: '15624', name: 'KYQ BG Express',
    from: 'Kamakhya', to: 'New Delhi',
    departure: '17:15', arrival: '11:30',
    coaches: ['L','S1','S2','S3','B1','B2','A1','H1','S4','EOG']),
  Train(number: '15909', name: 'Avadh Assam Express',
    from: 'Dibrugarh', to: 'Lalgarh',
    departure: '09:20', arrival: '16:45',
    coaches: ['L','S1','S2','B1','B2','B3','A1','S3','S4','EOG']),
  Train(number: '12505', name: 'North East Express',
    from: 'Kamakhya', to: 'Anand Vihar',
    departure: '12:40', arrival: '05:50',
    coaches: ['L','S1','S2','B1','B2','B3','A1','A2','H1','EOG']),
];

class GatiqoApp extends StatelessWidget {
  const GatiqoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GATIQO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          foregroundColor: navy,
          elevation: 0,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selected = 0;
  final Set<String> saved = {};

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onSearch: () => setState(() => selected = 1)),
      SearchScreen(onSaved: (number) {
        setState(() {
          if (saved.contains(number)) {
            saved.remove(number);
          } else {
            saved.add(number);
          }
        });
      }),
      const PnrScreen(),
      const StationScreen(),
      SavedScreen(saved: saved),
    ];

    return Scaffold(
      body: SafeArea(child: pages[selected]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (value) =>
            setState(() => selected = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(
            icon: Icon(Icons.confirmation_number_outlined), label: 'PNR'),
          NavigationDestination(
            icon: Icon(Icons.location_on_outlined), label: 'Stations'),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border), label: 'Saved'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final VoidCallback onSearch;
  const HomeScreen({super.key, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Row(
          children: [
            Icon(Icons.train, color: navy, size: 35),
            SizedBox(width: 10),
            Text('GATIQO',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
                color: navy,
              )),
          ],
        ),
        const SizedBox(height: 28),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [navy, blue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('TRAVEL SMARTER',
                style: TextStyle(color: Colors.white70,
                  letterSpacing: 2)),
              const SizedBox(height: 13),
              const Text('Your journey,\\nunder control.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 29,
                  height: 1.2,
                  fontWeight: FontWeight.bold,
                )),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onSearch,
                icon: const Icon(Icons.search),
                label: const Text('Find your train'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: navy,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text('Quick services',
          style: TextStyle(fontSize: 19,
            fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 13),
        const Row(
          children: [
            QuickTile(Icons.train, 'Tracking'),
            QuickTile(Icons.event_seat, 'Coach layout'),
            QuickTile(Icons.confirmation_number, 'PNR'),
          ],
        ),
        const SizedBox(height: 25),
        const Text('Popular trains',
          style: TextStyle(fontSize: 19,
            fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 12),
        ...sampleTrains.map((train) =>
            TrainCard(train: train)),
        const DemoNotice(),
      ],
    );
  }
}

class QuickTile extends StatelessWidget {
  final IconData icon;
  final String label;
  const QuickTile(this.icon, this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 7),
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          children: [
            Icon(icon, color: blue, size: 26),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
class SearchScreen extends StatefulWidget {
  final Function(String) onSaved;
  const SearchScreen({super.key, required this.onSaved});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final results = sampleTrains.where((t) =>
      t.name.toLowerCase().contains(query.toLowerCase()) ||
      t.number.contains(query) ||
      t.from.toLowerCase().contains(query.toLowerCase()) ||
      t.to.toLowerCase().contains(query.toLowerCase())
    ).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Find your train',
          style: TextStyle(fontSize: 25,
            fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 18),
        TextField(
          onChanged: (v) => setState(() => query = v),
          decoration: InputDecoration(
            hintText: 'Train name, number or station',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 18),
        ...results.map((t) => TrainCard(
          train: t,
          onSave: () => widget.onSaved(t.number),
        )),
        if (results.isEmpty)
          const Text('No matching sample trains found.'),
        const DemoNotice(),
      ],
    );
  }
}

class TrainCard extends StatelessWidget {
  final Train train;
  final VoidCallback? onSave;

  const TrainCard({super.key, required this.train, this.onSave});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        title: Text('${train.number} • ${train.name}',
          style: const TextStyle(fontWeight: FontWeight.bold,
            color: navy)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            '${train.from} → ${train.to}\n'
            '${train.departure}  •  ${train.arrival}',
          ),
        ),
        isThreeLine: true,
        trailing: const Icon(Icons.arrow_forward_ios, size: 17),
        onTap: () => Navigator.push(context,
          MaterialPageRoute(
            builder: (_) => TrainDetailsScreen(
              train: train, onSave: onSave),
          )),
      ),
    );
  }
}

class TrainDetailsScreen extends StatelessWidget {
  final Train train;
  final VoidCallback? onSave;

  const TrainDetailsScreen({
    super.key,
    required this.train,
    this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(train.number)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navy, blue]),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(train.name,
                  style: const TextStyle(color: Colors.white,
                    fontSize: 23, fontWeight: FontWeight.bold)),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TimePlace(train.departure, train.from),
                    const Icon(Icons.train, color: Colors.white,
                      size: 28),
                    TimePlace(train.arrival, train.to),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text('Coach composition',
            style: TextStyle(fontSize: 20,
              fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 9,
            runSpacing: 9,
            children: train.coaches.map((coach) =>
              ActionChip(
                label: Text(coach),
                backgroundColor: pale,
                labelStyle: const TextStyle(
                  color: navy, fontWeight: FontWeight.bold),
                onPressed: () => Navigator.push(context,
                  MaterialPageRoute(
                    builder: (_) => CoachScreen(coach: coach))),
              )).toList(),
          ),
          const SizedBox(height: 18),
          const Text(
            'Select a coach to explore its seating layout.',
            style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: onSave,
            icon: const Icon(Icons.bookmark_add_outlined),
            label: const Text('Save this train'),
          ),
          const DemoNotice(),
        ],
      ),
    );
  }
}

class TimePlace extends StatelessWidget {
  final String time, place;
  const TimePlace(this.time, this.place, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(time, style: const TextStyle(
          color: Colors.white, fontSize: 22,
          fontWeight: FontWeight.bold)),
        Text(place, style: const TextStyle(
          color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

class CoachScreen extends StatelessWidget {
  final String coach;
  const CoachScreen({super.key, required this.coach});

  @override
  Widget build(BuildContext context) {
    final type = coach.startsWith('A') ? '2A' :
      coach.startsWith('B') ? '3A' :
      coach.startsWith('S') ? 'SL' : 'Other';

    return Scaffold(
      appBar: AppBar(title: Text('$coach • $type')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text('$coach Coach Explorer',
            style: const TextStyle(fontSize: 23,
              color: navy, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Coach type: $type',
            style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 22),
          if (type == '3A' || type == 'SL')
            const ThreeTierBay()
          else if (type == '2A')
            const TwoTierBay()
          else
            const OtherCoachInfo(),
          const SizedBox(height: 18),
          const DemoNotice(),
        ],
      ),
    );
  }
}

class ThreeTierBay extends StatelessWidget {
  const ThreeTierBay({super.key});

  Widget berth(String number, String type) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(3),
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: pale,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: blue),
        ),
        child: Column(
          children: [
            Text(number, style: const TextStyle(
              color: navy, fontWeight: FontWeight.bold,
              fontSize: 18)),
            Text(type, style: const TextStyle(
              color: blue, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('3-Tier Sleeper Bay',
          style: TextStyle(fontWeight: FontWeight.bold,
            fontSize: 18, color: navy)),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 6,
              child: Column(
                children: [
                  Row(children: [
                    berth('1', 'LB'),
                    berth('2', 'MB'),
                    berth('3', 'UB'),
                  ]),
                  const SizedBox(height: 12),
                  Row(children: [
                    berth('4', 'LB'),
                    berth('5', 'MB'),
                    berth('6', 'UB'),
                  ]),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 18,
              height: 150,
              alignment: Alignment.center,
              child: const RotatedBox(
                quarterTurns: 3,
                child: Text('AISLE',
                  style: TextStyle(fontSize: 9,
                    color: Colors.black45)),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  berth('7', 'SL'),
                  const SizedBox(height: 12),
                  berth('8', 'SU'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text('Window side is beside the main bay.',
          style: TextStyle(color: Colors.black54,
            fontSize: 12)),
        const SizedBox(height: 15),
        const Text('Next bay',
          style: TextStyle(fontWeight: FontWeight.bold,
            color: navy)),
        Row(children: [
          berth('9', 'LB'),
          berth('10', 'MB'),
          berth('11', 'UB'),
        ]),
        Row(children: [
          berth('12', 'LB'),
          berth('13', 'MB'),
          berth('14', 'UB'),
        ]),
        Row(children: [
          berth('15', 'SL'),
          berth('16', 'SU'),
        ]),
      ],
    );
  }
}

class TwoTierBay extends StatelessWidget {
  const TwoTierBay({super.key});

  Widget berth(String number, String type) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: pale,
          border: Border.all(color: blue),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text('$number • $type',
          textAlign: TextAlign.center,
          style: const TextStyle(color: navy,
            fontWeight: FontWeight.bold)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('2AC • Two-tier berth preview',
          style: TextStyle(fontSize: 18,
            color: navy, fontWeight: FontWeight.bold)),
        Row(children: [
          berth('1', 'LB'), berth('2', 'UB'),
        ]),
        Row(children: [
          berth('3', 'LB'), berth('4', 'UB'),
        ]),
        const Divider(),
        Row(children: [
          berth('5', 'SL'), berth('6', 'SU'),
        ]),
      ],
    );
  }
}

class OtherCoachInfo extends StatelessWidget {
  const OtherCoachInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Text(
        'This coach type needs its own verified seating or '
        'accommodation layout. A berth diagram is not available '
        'in this prototype.',
        style: TextStyle(fontSize: 15, height: 1.5),
      ),
    );
  }
}
class PnrScreen extends StatefulWidget {
  const PnrScreen({super.key});

  @override
  State<PnrScreen> createState() => _PnrScreenState();
}

class _PnrScreenState extends State<PnrScreen> {
  final controller = TextEditingController();
  String? searchedPnr;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('PNR Status',
          style: TextStyle(fontSize: 25,
            fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 10),
        const Text('Check your reservation details.',
          style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 22),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          maxLength: 10,
          decoration: InputDecoration(
            hintText: 'Enter 10-digit PNR number',
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () {
              if (controller.text.trim().length != 10) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Enter a 10-digit PNR number'),
                  ),
                );
                return;
              }
              setState(() => searchedPnr = controller.text.trim());
            },
            child: const Text('Check PNR'),
          ),
        ),
        if (searchedPnr != null) ...[
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'Demo mode: PNR $searchedPnr was entered. '
              'Connect an authorised railway data provider '
              'to retrieve actual reservation status.',
              style: const TextStyle(height: 1.5),
            ),
          ),
        ],
        const DemoNotice(),
      ],
    );
  }
}

class StationScreen extends StatefulWidget {
  const StationScreen({super.key});

  @override
  State<StationScreen> createState() => _StationScreenState();
}

class _StationScreenState extends State<StationScreen> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Station board',
          style: TextStyle(fontSize: 25,
            fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 10),
        const Text('Find arrivals and departures.',
          style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 20),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: 'Enter station name or code',
            prefixIcon: const Icon(Icons.location_on_outlined),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 14),
        FilledButton(
          onPressed: () {
            if (controller.text.trim().isEmpty) return;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Live station information needs a railway data connection.',
                ),
              ),
            );
          },
          child: const Text('Search station'),
        ),
        const SizedBox(height: 20),
        const DemoNotice(),
      ],
    );
  }
}

class SavedScreen extends StatelessWidget {
  final Set<String> saved;

  const SavedScreen({super.key, required this.saved});

  @override
  Widget build(BuildContext context) {
    final items = sampleTrains.where(
      (t) => saved.contains(t.number),
    ).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Saved journeys',
          style: TextStyle(fontSize: 25,
            fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 18),
        if (items.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(30),
              child: Column(
                children: [
                  Icon(Icons.bookmark_border,
                    size: 55, color: blue),
                  SizedBox(height: 12),
                  Text('No saved trains yet.',
                    style: TextStyle(fontSize: 17,
                      fontWeight: FontWeight.w600)),
                  Text('Open a train and tap Save this train.'),
                ],
              ),
            ),
          ),
        ...items.map((t) => TrainCard(train: t)),
        const DemoNotice(),
      ],
    );
  }
}

class DemoNotice extends StatelessWidget {
  const DemoNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 22, bottom: 15),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4DD),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: Colors.orange),
          SizedBox(width: 9),
          Expanded(
            child: Text(
              'GATIQO preview uses sample information. '
              'Live train running status, official coach '
              'composition and real PNR results are not '
              'connected yet.',
              style: TextStyle(fontSize: 12, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
