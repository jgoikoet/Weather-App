import 'package:flutter/material.dart';
import 'package:mobile_1/app_bar/app_bar.dart';
import 'package:mobile_1/gps/gps_data_set.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home:  const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> with SingleTickerProviderStateMixin {
  
  late TabController _tabController;
  late Map<String, dynamic> location = {};
  late GpsGetInfo gpsInfo;
  Column currentlyColumn = Column();
  Column todayColumn = Column();
  Column weekColumn = Column();

  Future <void> getLocation () async{
    final newLocation = await gpsInfo.getData();
    location = Map<String, dynamic>.from(newLocation);
    setState(() {});
  }
  @override
  void initState() {
    super.initState();
    gpsInfo = GpsGetInfo(homePage: this);
    getLocation();
    _tabController = TabController(length: 3, vsync: this);
  }

  void gpsGetInfo(){
    gpsInfo = GpsGetInfo(homePage: this);
    getLocation();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: MyAppBar(homeState: this,),
      ),
      body: Stack(
      children:[
      Positioned.fill(
        
        child: Image.asset(
        'assets/images/nube5.jpg',
        fit: BoxFit.cover,
        ),
      ),
      
       Padding(
         padding: EdgeInsets.only(bottom: kBottomNavigationBarHeight + 10),
      child: location['gpsOk'] == null
      ? const Center(child: CircularProgressIndicator())
      : TabBarView(
        controller: _tabController,
        children: [
          Center(child: SingleChildScrollView(child: currentlyColumn)),
          Center(child: SingleChildScrollView(child: todayColumn)),
          Center(child: SingleChildScrollView(child: weekColumn)),
        ],
      
      ),)]),
      bottomNavigationBar: BottomAppBar(
        color: Colors.orange.withAlpha(0),
        shape: CircularNotchedRectangle(),
        notchMargin: 8.0,
      child: TabBar(
          controller: _tabController,
          tabs: [
            const Tab(icon: Icon(Icons.sunny), text: "Currently"),
            const Tab(icon: Icon(Icons.access_time), text: "Hours"),
            const Tab(icon: Icon(Icons.calendar_month_rounded), text: "Weekly"),
          ],
          indicatorColor: Colors.orange, // Selected Label
          labelColor: Colors.orange, // Selected Label's color
          unselectedLabelColor: Colors.white, // Not Selected Label`s color
        ),
    ));
  }

  void stateSetter(Column current, Column today, Column week)
  {
    currentlyColumn = current;
    todayColumn = today;
    weekColumn = week;
    setState(() {});
  }

}

