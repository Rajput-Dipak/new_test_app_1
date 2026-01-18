import 'package:flutter/material.dart';


class SilverAppbarExample extends StatelessWidget {
  const SilverAppbarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 1️⃣ SliverAppBar section
          SliverAppBar(
            pinned: true,           // keeps the app bar visible at the top
            floating: false,         // app bar appears only when scrolled to top
            snap: false,             // used only with floating = true
            expandedHeight: 250.0,   // total height when fully expanded
            backgroundColor: Colors.purple,


            flexibleSpace: FlexibleSpaceBar(
              title: const Text('SliverAppBar Example'),
              centerTitle: true,
              background: Image.asset(
                'assets/gibley1.png',
                fit: BoxFit.cover,
              ),
            ),

            // Optional actions on the right side
            actions: [
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {},
              ),
              //Text("hello ")
            ],
          ),


          SliverToBoxAdapter(
            child: Text("Text 1"),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(left: 338.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Icon(Icons.add)
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 333,
                width: 444,

                decoration: BoxDecoration(
                    color: Colors.deepPurple.shade300,
                  borderRadius: BorderRadius.circular(22)
                ),
              ),
            ),
          ),
          // 2️⃣ SliverList section
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) => Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text('List Item #$index'),
                  subtitle: const Text('This is  a detailed description.'),
                ),
              ),
              childCount: 29,
            ),
          ),


          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 333,
                width: 444,

                decoration: BoxDecoration(
                    color: Colors.purpleAccent.shade400,
                    borderRadius: BorderRadius.circular(22)
                ),
              ),
            ),
          ),


          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 333,
                width: 444,

                decoration: BoxDecoration(
                    color: Colors.deepPurple.shade300,
                    borderRadius: BorderRadius.circular(22)
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}