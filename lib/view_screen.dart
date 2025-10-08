import 'package:flutter/material.dart';

import 'get_news.dart';
class ViewScreen extends StatefulWidget {
  const ViewScreen({super.key});
  @override
  State<ViewScreen> createState() => _ViewScreenState();
}
class _ViewScreenState extends State<ViewScreen> {
  int bottomIndex = 2;

  final List<Map<String, dynamic>> screenTabs = [
    {
      'title': 'أخبار الرياضة',
      'query': 'sports',
      'color': Colors.deepOrange,
      'icon': Icons.sports_soccer,
    },
    {
      'title': 'أخبار البيزنس',
      'query': 'business',
      'color': Colors.blue,
      'icon': Icons.science,
    },
    {
      'title': 'أخبار فلسطين',
      'query': 'فلسطين',
      'color': Colors.green,
      'icon': Icons.flag,
    },
  ];
  @override
  Widget build(BuildContext context) {
    final currentTab = screenTabs[bottomIndex];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: currentTab['color'],
        centerTitle: true,
        title: Text(currentTab['title']),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: bottomIndex,
        selectedItemColor: currentTab['color'],
        unselectedItemColor: Colors.grey,
        onTap: (index){
          setState(() {
            bottomIndex = index;
          });
        },
        items:
        screenTabs.map(
              (tab) => BottomNavigationBarItem(
            icon: Icon(tab['icon']),
            label: tab['title'].replaceAll('أخبار ', ''),
            backgroundColor: tab['color'],
          ),
        ).toList(),

      ),
      body: GetMyNews(
        query: currentTab['query'],
        color: currentTab['color'],
      ),

    );
  }
}
