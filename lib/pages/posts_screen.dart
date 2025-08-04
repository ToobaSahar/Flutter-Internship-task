import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  List<dynamic> _posts = [];
  List<dynamic> _filteredPosts = [];
  bool _isLoading = true;
  String _searchQuery = '';
  int? _selectedUserId;
  String? _selectedTag;

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  List<String> extractKeywords(String text, {int maxKeywords = 3}) {
    final words = text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s]'), '')
        .split(RegExp(r'\s+'))
        .where((word) => word.length > 3)
        .toList();

    final freqMap = <String, int>{};
    for (var word in words) {
      freqMap[word] = (freqMap[word] ?? 0) + 1;
    }

    final sortedWords = freqMap.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return sortedWords.take(maxKeywords).map((e) => e.key).toList();
  }

  Future<void> fetchPosts() async {
    try {
      final proxyUrl = Uri.parse(
        'https://corsproxy.io/?https://jsonplaceholder.typicode.com/posts',
      );

      final response = await http.get(proxyUrl);
      print('🌐 Response status: ${response.statusCode}');
      print('🌐 Body: ${response.body.substring(0, 100)}'); // Print partial for debug

      if (response.statusCode == 200) {
        final List<dynamic> inner = jsonDecode(response.body);

        for (var post in inner) {
          final tags = extractKeywords(post['title'] + ' ' + post['body']);
          post['tags'] = List<String>.from(tags); // ✅ Enforce type
        }


        setState(() {
          _posts = inner;
          _filteredPosts = inner;
          _isLoading = false;
        });
      } else {
        print('❌ Failed with status code: ${response.statusCode}');
        throw Exception('HTTP ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Fetch error: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterPosts(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilters();
  }

  void _applyFilters() {
    setState(() {
      _filteredPosts = _posts.where((post) {
        final title = post['title'].toString().toLowerCase();
        final body = post['body'].toString().toLowerCase();
        final tags = List<String>.from(post['tags'] ?? []);

        final matchesSearch = _searchQuery.isEmpty ||
            title.contains(_searchQuery) ||
            body.contains(_searchQuery);
        final matchesUserId = _selectedUserId == null || post['userId'] == _selectedUserId;
        final matchesTag = _selectedTag == null || tags.contains(_selectedTag);

        return matchesSearch && matchesUserId && matchesTag;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey userIdKey = GlobalKey();
    final GlobalKey tagKey = GlobalKey();

    final userIds = _posts.map((p) => p['userId'] as int).toSet().toList()..sort();
    final allTags = _posts.expand((p) => p['tags'] as List<String>).toSet().toList()..sort();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Posts', style: TextStyle(color: Colors.black)),
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 1,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            child: TextField(
              onChanged: _filterPosts,
              decoration: InputDecoration(
                hintText: 'Search posts...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),

          // User Dropdown
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
            child: Builder(builder: (context) {
              return GestureDetector(
                key: userIdKey,
                onTap: () async {
                  final RenderBox button =
                  userIdKey.currentContext!.findRenderObject()
                  as RenderBox;
                  final RenderBox overlay =
                  Overlay.of(context).context.findRenderObject()
                  as RenderBox;
                  final Offset offset = button.localToGlobal(
                      Offset.zero, ancestor: overlay);

                  final selected = await showMenu<int?>(
                    context: context,
                    position:
                    RelativeRect.fromLTRB(offset.dx, offset.dy, 0, 0),
                    items: [
                      const PopupMenuItem<int?>(
                          value: null, child: Text('All Users')),
                      ...userIds.map((id) => PopupMenuItem<int?>(
                          value: id, child: Text('User $id'))),
                    ],
                  );

                  setState(() {
                    _selectedUserId = selected;
                    _applyFilters();
                  });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedUserId != null
                          ? 'User $_selectedUserId'
                          : 'All Users',
                      style: const TextStyle(fontSize: 14),
                    ),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
              );
            }),
          ),

          // Tag Dropdown
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
            child: Builder(builder: (context) {
              return GestureDetector(
                key: tagKey,
                onTap: () async {
                  final RenderBox button =
                  tagKey.currentContext!.findRenderObject()
                  as RenderBox;
                  final RenderBox overlay =
                  Overlay.of(context).context.findRenderObject()
                  as RenderBox;
                  final Offset offset = button.localToGlobal(
                      Offset.zero, ancestor: overlay);

                  final selected = await showMenu<String?>(
                    context: context,
                    position:
                    RelativeRect.fromLTRB(offset.dx, offset.dy, 0, 0),
                    items: [
                      const PopupMenuItem<String?>(
                          value: null, child: Text('All Tags')),
                      ...allTags.map((tag) => PopupMenuItem<String?>(
                          value: tag, child: Text(tag))),
                    ],
                  );

                  setState(() {
                    _selectedTag = selected;
                    _applyFilters();
                  });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedTag ?? 'All Tags',
                      style: const TextStyle(fontSize: 14),
                    ),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
              );
            }),
          ),

          // Posts List
          Expanded(
            child: _filteredPosts.isEmpty
                ? const Center(child: Text('No posts found.'))
                : ListView.separated(
              padding: const EdgeInsets.all(12),
              separatorBuilder: (_, __) =>
              const SizedBox(height: 10),
              itemCount: _filteredPosts.length,
              itemBuilder: (context, index) {
                final post = _filteredPosts[index];
                final tags = List<String>.from(post['tags'] ?? []);

                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: Colors.black12),
                  ),
                  color: Colors.white,
                  shadowColor: Colors.black38,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post['title'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          post['body'],
                          style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black87),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'User ID: ${post['userId']}',
                          style: const TextStyle(
                              fontSize: 12, color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          children: tags
                              .map((tag) => Chip(
                            label: Text(tag),
                            backgroundColor:
                            Colors.blue.shade50,
                          ))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
