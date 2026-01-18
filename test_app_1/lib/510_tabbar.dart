import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TabbarPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return TabbarPageState();
  }
}

class TabbarPageState extends State<TabbarPage> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("TABBAR"),
          centerTitle: true,
          backgroundColor: Colors.teal,
          bottom: TabBar(
            indicatorWeight: 4,
            indicatorColor: Colors.purpleAccent,
            tabs: [
              Tab(icon: Icon(Icons.home, color: Colors.white)),
              Tab(icon: Icon(Icons.chat, color: Colors.white)),
              Tab(icon: Icon(Icons.history, color: Colors.white)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // HomePage(),
            HomePage(),
            ChatPage(),
            HistoryPage(),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(backgroundColor: Colors.purpleAccent, body: Text("Fuck"));
  }
}

class ChatPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(body: Text("chat"));
  }
}

class HistoryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(body: Text("History"));
  }
}

class TabBarHome extends StatelessWidget {
  const TabBarHome({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            "Beautiful TabBar",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6A5AE0), Color(0xFFB983FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 100),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white.withOpacity(0.3)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const TabBar(
                  indicator: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF9B7CFF), Color(0xFF7A4FFF)],
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(25)),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white70,
                  tabs: [
                    Tab(text: "Home", icon: Icon(Icons.home_rounded)),
                    Tab(text: "Tasks", icon: Icon(Icons.check_circle_rounded)),
                    Tab(text: "Settings", icon: Icon(Icons.settings_rounded)),
                  ],
                ),
              ),
              const Expanded(
                child: TabBarView(
                  children: [
                    Center(
                      child: Text(
                        "🏠 Home Page",
                        style: TextStyle(fontSize: 22, color: Colors.white),
                      ),
                    ),
                    Center(
                      child: Text(
                        "📝 Tasks Page",
                        style: TextStyle(fontSize: 22, color: Colors.white),
                      ),
                    ),
                    Center(
                      child: Text(
                        "⚙️ Settings Page",
                        style: TextStyle(fontSize: 22, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
