import 'package:flutter/material.dart';

void main() => runApp(const GatiqoApp());

const navy = Color(0xFF102A56);
const blue = Color(0xFF2864D7);
const pale = Color(0xFFF3F6FC);
const ink = Color(0xFF18243A);

class GatiqoApp extends StatelessWidget {
  const GatiqoApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'GATIQO',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: pale,
      colorScheme: ColorScheme.fromSeed(seedColor: blue, brightness: Brightness.light),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: navy, elevation: 0),
    ),
    home: const MainShell(),
  );
}

class Train {
  final String number, name, from, to, time;
  final List<String> coaches;
  const Train(this.number, this.name, this.from, this.to, this.time, this.coaches);
}

const trains = [
  Train('15626', 'Deoghar Express', 'AGTL', 'DGG', '06:20 → 10:45', ['H1','A1','B1','B2','B3','B4','S1','S2','S3','S4','S5','GS','SLR']),
  Train('15625', 'Deoghar Express', 'DGG', 'AGTL', '17:10 → 21:30', ['A1','B1','B2','B3','S1','S2','S3','S4','GS','SLR']),
  Train('15909', 'Avadh Assam Express', 'DBRG', 'Lालगढ़', '09:10 → 14:35', ['A1','B1','B2','B3','B4','M1','S1','S2','S3','S4','GS','SLR']),
  Train('12067', 'Jan Shatabdi Express', 'GHY', 'JTTN', '06:30 → 12:00', ['C1','C2','C3','D1','D2','D3','E1','EOG']),
];

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override State<MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int tab = 0;
  final pages = const [HomePage(), SearchPage(), SavedPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: pages[tab]),
    bottomNavigationBar: NavigationBar(
      selectedIndex: tab,
      onDestinationSelected: (v) => setState(() => tab = v),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
        NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark), label: 'Saved'),
        NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
      ],
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    Row(children: [Container(width: 42,height: 42,decoration: BoxDecoration(color: navy,borderRadius: BorderRadius.circular(14)),child: const Icon(Icons.train,color: Colors.white)), const SizedBox(width: 12), const Column(crossAxisAlignment: CrossAxisAlignment.start,children: [Text('GATIQO',style: TextStyle(fontSize: 22,fontWeight: FontWeight.w900,color: navy,letterSpacing: 1.2)),Text('Your journey, in view',style: TextStyle(color: Colors.black54,fontSize: 12))]), const Spacer(), const CircleAvatar(backgroundColor: Colors.white,child: Icon(Icons.notifications_none,color: navy))]),
    const SizedBox(height: 24),
    Container(padding: const EdgeInsets.all(20),decoration: BoxDecoration(gradient: const LinearGradient(colors:[navy,Color(0xFF3678E8)]),borderRadius: BorderRadius.circular(24)),child: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
      const Text('Where are you going?',style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold)),
      const SizedBox(height: 8), const Text('Search trains, check coaches and explore berths.',style: TextStyle(color: Colors.white70)),
      const SizedBox(height: 18), FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: Colors.white,foregroundColor: navy),onPressed: ()=>Navigator.of(context).push(MaterialPageRoute(builder: (_)=>const SearchPage())),icon: const Icon(Icons.search),label: const Text('Find a train')),
    ])),
    const SizedBox(height: 24),
    const Text('Quick access',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: ink)),
    const SizedBox(height: 12),
    Row(children: [Expanded(child: _quick(Icons.radar,'Live status','Demo mode')),const SizedBox(width: 10),Expanded(child: _quick(Icons.confirmation_number_outlined,'PNR status','Connect data'))]),
    const SizedBox(height: 10), Row(children: [Expanded(child: _quick(Icons.departure_board,'Station board','Coming soon')),const SizedBox(width: 10),Expanded(child: _quick(Icons.airline_seat_recline_extra,'Coach explorer','Berth layouts'))]),
    const SizedBox(height: 24), const Text('Try a sample train',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: ink)),
    const SizedBox(height: 10), ...trains.take(2).map((t)=>TrainTile(train:t)),
    const SizedBox(height: 12), const Text('Prototype note: running status, PNR and station information are sample UI only. Connect an authorised railway data provider before relying on live information.',style: TextStyle(fontSize: 12,color: Colors.black54)),
  ]);
  static Widget _quick(IconData icon,String title,String sub)=>Container(padding: const EdgeInsets.all(14),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Icon(icon,color:blue),const SizedBox(height:10),Text(title,style:const TextStyle(fontWeight:FontWeight.bold,color:ink)),Text(sub,style:const TextStyle(fontSize:11,color:Colors.black54))]));
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  @override State<SearchPage> createState()=>_SearchPageState();
}
class _SearchPageState extends State<SearchPage> {
  final controller=TextEditingController();
  String query='';
  @override void dispose(){controller.dispose();super.dispose();}
  @override Widget build(BuildContext context) {
    final matches=trains.where((t)=>('${t.number} ${t.name} ${t.from} ${t.to}').toLowerCase().contains(query.toLowerCase())).toList();
    return ListView(padding:const EdgeInsets.all(20),children:[
      const Text('Find your train',style:TextStyle(fontSize:26,fontWeight:FontWeight.w900,color:navy)),
      const SizedBox(height:6),const Text('Search by train number, name or station.',style:TextStyle(color:Colors.black54)),
      const SizedBox(height:18),TextField(controller:controller,onChanged:(v)=>setState(()=>query=v),decoration:InputDecoration(prefixIcon:const Icon(Icons.search),hintText:'e.g. 15626 or Deoghar Express',filled:true,fillColor:Colors.white,border:OutlineInputBorder(borderRadius:BorderRadius.circular(16),borderSide:BorderSide.none))),
      const SizedBox(height:18),...matches.map((t)=>TrainTile(train:t)),
      if(matches.isEmpty) const Padding(padding:EdgeInsets.all(24),child:Text('No sample train found. Try 15626, 15625 or 12067.')),
    ]);
  }
}

class TrainTile extends StatelessWidget {
  final Train train;
  const TrainTile({super.key,required this.train});
  @override Widget build(BuildContext context)=>Card(color:Colors.white,elevation:0,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(18)),child:ListTile(contentPadding:const EdgeInsets.symmetric(horizontal:16,vertical:8),leading:Container(width:44,height:44,decoration:BoxDecoration(color:const Color(0xFFEAF0FF),borderRadius:BorderRadius.circular(14)),child:const Icon(Icons.train,color:blue)),title:Text('${train.number} · ${train.name}',style:const TextStyle(fontWeight:FontWeight.bold,color:ink)),subtitle:Text('${train.from}  →  ${train.to}   •   ${train.time}'),trailing:const Icon(Icons.chevron_right),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>TrainDetailPage(train:train))));
}

class TrainDetailPage extends StatelessWidget {
  final Train train;
  const TrainDetailPage({super.key,required this.train});
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(train.number)),body:ListView(padding:const EdgeInsets.all(20),children:[
    Text(train.name,style:const TextStyle(fontSize:24,fontWeight:FontWeight.w900,color:navy)),
    const SizedBox(height:6),Text('${train.from}  →  ${train.to}  •  ${train.time}'),
    const SizedBox(height:22),const Text('Coach composition · sample',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),
    const SizedBox(height:10),Wrap(spacing:8,runSpacing:8,children:train.coaches.map((c)=>ActionChip(label:Text(c),onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>CoachPage(code:c))))).toList()),
    const SizedBox(height:18),const Text('Coach composition shown here is illustrative sample data, not a verified formation for this train. Replace it with a trusted train-specific source before public release.',style:TextStyle(color:Colors.deepOrange,fontSize:12)),
  ]));
}

class CoachPage extends StatelessWidget {
  final String code;
  const CoachPage({super.key,required this.code});
  @override Widget build(BuildContext context){
    final type=code.startsWith('A')?'2A':code.startsWith('B')?'3A':code.startsWith('S')?'SL':code.startsWith('H')?'1A':code.startsWith('C')?'CC':code.startsWith('D')?'2S':code.startsWith('E')?'EC':'Non-passenger / other';
    return Scaffold(appBar:AppBar(title:Text('$code · $type')),body:ListView(padding:const EdgeInsets.all(18),children:[
      Text('$code coach',style:const TextStyle(fontSize:24,fontWeight:FontWeight.w900,color:navy)),
      const SizedBox(height:6),Text('Coach category: $type'),
      const SizedBox(height:18),
      if(type=='3A'||type=='SL') const BerthBay(isThreeTier:true)
      else if(type=='2A') const BerthBay(isThreeTier:false)
      else if(type=='Non-passenger / other') const Text('This coach may be a luggage, brake, generator or other non-passenger vehicle. Berth selection is not available.')
      else CoachInfo(type:type),
      const SizedBox(height:14),const Text('Layout preview is a standardised prototype. Confirm coach-specific numbering and configuration against current official railway information before use.',style:TextStyle(fontSize:12,color:Colors.black54)),
    ]));
  }
}

class BerthBay extends StatefulWidget {
  final bool isThreeTier;
  const BerthBay({super.key,required this.isThreeTier});
  @override State<BerthBay> createState()=>_BerthBayState();
}
class _BerthBayState extends State<BerthBay>{
  final Set<int> selected={};
  Widget berth(int n,String label)=>InkWell(onTap:()=>setState(()=>selected.contains(n)?selected.remove(n):selected.add(n)),child:Container(height:58,decoration:BoxDecoration(color:selected.contains(n)?blue:const Color(0xFFEAF0FF),borderRadius:BorderRadius.circular(10),border:Border.all(color:selected.contains(n)?blue:const Color(0xFFCAD8F5))),child:Center(child:Column(mainAxisSize:MainAxisSize.min,children:[Text('$n',style:TextStyle(fontWeight:FontWeight.w900,color:selected.contains(n)?Colors.white:navy)),Text(label,style:TextStyle(fontSize:10,color:selected.contains(n)?Colors.white:navy))]))));
  @override Widget build(BuildContext context){
    final count=widget.isThreeTier?8:6;
    return Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(20)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text(widget.isThreeTier?'3-tier bay · 8 berths':'2-tier bay · 6 berths',style:const TextStyle(fontWeight:FontWeight.bold,color:navy)),
      const SizedBox(height:14),
      Row(crossAxisAlignment:CrossAxisAlignment.center,children:[
        Expanded(flex:6,child:Column(children:[
          Row(children:List.generate(widget.isThreeTier?3:2,(i)=>Expanded(child:Padding(padding:const EdgeInsets.all(3),child:berth(i+1,widget.isThreeTier?['LB','MB','UB'][i]:(i==0?'LB':'UB')))))),
          const SizedBox(height:12),
          Row(children:List.generate(widget.isThreeTier?3:2,(i)=>Expanded(child:Padding(padding:const EdgeInsets.all(3),child:berth((widget.isThreeTier?4:3)+i,widget.isThreeTier?['LB','MB','UB'][i]:(i==0?'LB':'UB')))))),
        ])),
        const SizedBox(width:12),
        Container(width:30,height:148,decoration:BoxDecoration(color:pale,borderRadius:BorderRadius.circular(8)),child:const RotatedBox(quarterTurns:1,child:Center(child:Text('AISLE',style:TextStyle(fontSize:9,color:Colors.black45,letterSpacing:1))))),
        const SizedBox(width:8),
        Expanded(flex:2,child:Column(children:[
          berth(widget.isThreeTier?7:5,'SL'),
          const SizedBox(height:12),
          berth(widget.isThreeTier?8:6,'SU'),
        ])),
      ]),
      const SizedBox(height:12),Text('$count berths in this bay · ${selected.length} selected',style:const TextStyle(fontSize:12,color:Colors.black54)),
      if(selected.isNotEmpty)Text('Selected: ${selected.toList()..sort()}',style:const TextStyle(color:blue,fontWeight:FontWeight.bold)),
    ]));
  }
}

class CoachInfo extends StatelessWidget{
  final String type;
  const CoachInfo({super.key,required this.type});
  @override Widget build(BuildContext context)=>Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('$type layout preview',style:const TextStyle(fontWeight:FontWeight.bold,color:navy)),const SizedBox(height:8),Text(type=='1A'?'First AC uses cabins and coupes. Exact compartment and berth numbering varies by rake.':type=='EC'||type=='CC'||type=='2S'?'Chair-car seating layout will be added with verified seat maps and coach-specific numbering.':'This class needs a verified class-specific berth map before displaying numbered seats.'),const SizedBox(height:10),const Icon(Icons.airline_seat_recline_extra,size:42,color:blue)]));
}

class SavedPage extends StatelessWidget{
  const SavedPage({super.key});
  @override Widget build(BuildContext context)=>const Center(child:Text('Your saved trains will appear here.',style:TextStyle(color:ink)));
}
class ProfilePage extends StatelessWidget{
  const ProfilePage({super.key});
  @override Widget build(BuildContext context)=>const Center(child:Text('GATIQO · Beta prototype',style:TextStyle(color:ink,fontWeight:FontWeight.bold)));
}
