import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'constant.dart';

class GetMyNews extends StatefulWidget {
  final dio = Dio();
  final String query;
  final Color color;
  GetMyNews({super.key, required this.query, required this.color});
  @override
  State<GetMyNews> createState() => _GetMyNewsState();
}

class _GetMyNewsState extends State<GetMyNews> {
  bool isLoading = true;
  List newsList = [];
  String searchQuery = '';
  List searchList = [];
  TextEditingController searchController = TextEditingController();
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    getNews(widget.query);
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(child: CircularProgressIndicator())
        : Column(
      children: [
        searchUi(),
        Expanded(
          child: NewsListView(
            newsList: searchQuery.isEmpty ? newsList : searchList,
          ),
        ),
      ],
    );
  }

  searchUi() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: searchController,
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search),
          hintText: 'ابحث هنا...',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onChanged: (value) {
          setState(() {
            updateSearch(value);
          });
        },
      ),
    );
  }

  updateSearch(String value) {
    searchQuery = value.toLowerCase();
    searchList = newsList.where((item) {
      final title = (item['title'] ?? '').toLowerCase();
      final description = (item['description'] ?? '').toLowerCase();
      return title.contains(searchQuery) || description.contains(searchQuery);
    }).toList();
  }

  Future<void> getNews(String query) async {
    String apiKey = 'b02593961d1a323bf9df712c7fb6f343';
    String url;
    try {
      if (query == 'فلسطين') {
        url =
        'https://gnews.io/api/v4/search?q=فلسطين&lang=ar&apikey=$apiKey';
      } else {
        url =
        'https://gnews.io/api/v4/top-headlines?country=eg&category=$query&lang=ar&apikey=$apiKey';
      }

      var response = await widget.dio.get(url);
      if (response.statusCode == 200) {
        setState(() {
          newsList = response.data['articles'] ?? [];
          searchList = newsList;
          isLoading = false;
        });
      } else {
        // print('Error: ${response.statusCode}');
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void didUpdateWidget(covariant GetMyNews oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.query != widget.query) {
      setState(() {
        isLoading = true;
      });
      getNews(widget.query);
    }
  }
}
