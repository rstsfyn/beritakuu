import 'package:flutter/material.dart';
import '../components/news_card.dart';
import '../components/news_list_tile.dart';
import '../data/dummy_news.dart';
import '../models/news_model.dart';
import 'news_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> categories = [
    'Music',
    'Otomotive',
    'Business',
    'Entertainment',
    'Sports',
  ];

  String selectedCategory = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final filteredNews = selectedCategory.isEmpty
        ? dummyNewsList
            .where((news) => news.title
                .toLowerCase()
                .contains(_searchController.text.toLowerCase()))
            .toList()
        : dummyNewsList
            .where((news) => news.category == selectedCategory)
            .toList();

    return WillPopScope(
      onWillPop: () async {
        if (selectedCategory.isNotEmpty) {
          setState(() {
            selectedCategory = '';
          });
          return false;
        }
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF9F9F9),
        appBar: selectedCategory.isNotEmpty
            ? AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Category News",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "View All",
                        style: TextStyle(color: Colors.black87),
                      ),
                    ),
                  ],
                ),
              )
            : null,
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: selectedCategory.isEmpty
              ? _buildHomeGrid(filteredNews)
              : _buildCategoryList(filteredNews),
        ),
      ),
    );
  }

  Widget _buildHomeGrid(List<NewsModel> filteredNews) {
    return Padding(
      key: const ValueKey('grid'),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Search...',
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildCategoryChips(),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              itemCount: filteredNews.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 250,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final item = filteredNews[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailNewsPage(news: item),
                      ),
                    );
                  },
                  child: NewsCard(news: item),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList(List<NewsModel> filteredNews) {
    return Padding(
      key: const ValueKey('list'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          _buildCategoryChips(),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: filteredNews.length,
              itemBuilder: (context, index) {
                final item = filteredNews[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailNewsPage(news: item),
                      ),
                    );
                  },
                  child: NewsListTile(news: item),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((cat) {
          final isSelected = selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(cat),
              selected: isSelected,
              selectedColor: Colors.black,
              backgroundColor: Colors.grey[200],
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.w600,
              ),
              onSelected: (_) {
                setState(() {
                  selectedCategory = isSelected ? '' : cat;
                  _searchController.clear();
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
