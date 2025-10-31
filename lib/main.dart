import 'package:flutter/material.dart';
import 'profile.dart';
import 'Contacts.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Bottomnavigation",
      home: const MyHomePage(),
    );
  }
}
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex=0;
  final List<Widget> _pages= [
    Home(),
    Profile(),
    Contacts(),
  ];
void _onItemTapped(int index){
  setState(() {
    _selectedIndex=index;
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: Text("ExploreEase - Travel Guide"),centerTitle: true,backgroundColor: Colors.orange[200],),
body: _pages[_selectedIndex],
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.purple[100],
              ),
                child: Column(
                  children: [

                     Container(
                       decoration: BoxDecoration(
                         borderRadius: BorderRadius.circular(100),
                         color: Colors.white,
                       ),
                         child: Image(image: AssetImage("assets/images/waqas.jpg"),fit:BoxFit.cover,height: 100,width: 100,)),

                    Text("Hi I Am Header!"),
                  ],
                )),
ListTile(
leading: Icon(Icons.home),
  iconColor: Colors.black,
  title: Text("home"),
  onTap: (){
    Navigator.push(context, MaterialPageRoute(builder: (context)=>Home()));

  },

),
            ListTile(
leading: Icon(Icons.public),
  iconColor: Colors.black,
  title: Text("Popular destinations"),
  onTap: (){
    Navigator.push(context, MaterialPageRoute(builder: (context)=>Profile()));
  },
),
            ListTile(
leading: Icon(Icons.settings),
  iconColor: Colors.black,
  title: Text("Settings"),
onTap: (){
  Navigator.push(context, MaterialPageRoute(builder: (context)=>Contacts()));
},
),
            ListTile(
leading: Icon(Icons.info),
  iconColor: Colors.black,
  title: Text("About"),
onTap: (){
  Navigator.push(context, MaterialPageRoute(builder: (context)=>Contacts()));
  Navigator.pop(context);
},
),
          ],
        ),

      ),
bottomNavigationBar: BottomNavigationBar(
    currentIndex:_selectedIndex,
    onTap:_onItemTapped,
  selectedItemColor: Colors.black,
  unselectedItemColor: Colors.grey[300],
  selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
  unselectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
  type: BottomNavigationBarType.fixed,
  // iconSize: 30,
  // elevation: 100,
  // selectedFontSize: 20,
  // unselectedFontSize: 15,

  showUnselectedLabels: true,
  showSelectedLabels: true,
  backgroundColor: Colors.orange[200],
    items: [
  BottomNavigationBarItem(
    icon: Icon(Icons.home),
    label: "Home"
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.favorite),
    label: "Favourites"
  ), BottomNavigationBarItem(
    icon: Icon(Icons.search),
    label: "Explore"
  ),
]),
    );

  }
}
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                )
              ]
            ),
            child:Column(
              // crossAxisAlignment:CrossAxisAlignment.start,
              children: [
                Container(
                  child: Image(image: AssetImage("assets/images/waqas.jpg"),fit:BoxFit.cover,height: 200,
                ),
                ),
              Text("Eiffle Tower" ,style: TextStyle(fontSize: 20),),
                Text("A popular destination in Paris"),
                ElevatedButton(onPressed: (){}, child:Text("View Details"))
]
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                )
              ]
            ),
            child:Column(
              // crossAxisAlignment:CrossAxisAlignment.start,
              children: [
                Container(
                  child: Image(image: AssetImage("assets/images/waqas.jpg"),fit:BoxFit.cover,height: 200,
                ),
                ),
              Text("Eiffle Tower" ,style: TextStyle(fontSize: 20),),
                Text("A popular destination in Paris"),
                ElevatedButton(onPressed: (){}, child:Text("View Details"))
]
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                )
              ]
            ),
            child:Column(
              // crossAxisAlignment:CrossAxisAlignment.start,
              children: [
                Container(
                  child: Image(image: AssetImage("assets/images/waqas.jpg"),fit:BoxFit.cover,height: 200,
                ),
                ),
              Text("Eiffle Tower" ,style: TextStyle(fontSize: 20),),
                Text("A popular destination in Paris"),
                ElevatedButton(onPressed: (){}, child:Text("View Details"))
]
            ),
          )
]
      )

    );

  }
}



