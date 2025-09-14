import 'package:flutter/material.dart';

class RadioTab extends StatefulWidget {
  @override
  _IslamicScreenState createState() => _IslamicScreenState();
}

class _IslamicScreenState extends State<RadioTab> {
  int selectedTab = 0;

  List<String> radioStations = [
    "assets/images/radio1.png",
    "assets/images/radio4.png",
    "assets/images/radio3.png",
    "assets/images/radio4.png"
  ];

  List<String> reciters = [
    "assets/images/reciter1.png",
    "assets/images/reciter4.png",
    "assets/images/reciter3.png",
    "assets/images/reciter4.png"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 40,
            margin: EdgeInsets.symmetric(horizontal: 30),
            decoration: BoxDecoration(
              color: Color(0xB3202020),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                _buildTabButton("Radio", 0),
                _buildTabButton("Reciters", 1),
              ],
            ),
          ),

          Expanded(
            child: AnimatedSwitcher(
              duration: Duration(milliseconds: 500),
              child: selectedTab == 0 ? _buildList(radioStations) : _buildList(reciters),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title, int index) {
    bool isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? Color(0xFFD9B279) : Color(0xB3202020),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.black : Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList(List<String> items) {
    return ListView.separated(
      separatorBuilder: (context,items)=>SizedBox(height: 10,),
      key: ValueKey(items),
      padding: EdgeInsets.all(20),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return _buildCard(items[index]);
      },
    );
  }

  Widget _buildCard(String imagePath) {
    return Image.asset(
      imagePath,
      fit: BoxFit.fill,
    );
  }
}
