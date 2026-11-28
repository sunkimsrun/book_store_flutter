// Home screen: main catalog containing genres, recommended slider, and all books list.
import 'package:flutter/material.dart';
import '../data/static_data.dart';
import '../models/book.dart';
import '../widgets/app_drawer.dart';
import '../widgets/book_card.dart';
import '../widgets/genre_chip.dart';
import '../widgets/recommended_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedGenre;
  String _searchQuery = '';
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final GlobalKey _allBooksSectionKey = GlobalKey();

  void _scrollToAllBooks() {
    final context = _allBooksSectionKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void _openBookDetail(Book book) {
    Navigator.pushNamed(
      context,
      '/book-detail',
      arguments: book,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    var filteredBooks = _selectedGenre == null
        ? List<Book>.from(StaticData.allBooks)
        : StaticData.allBooks
            .where(
                (b) => b.genre.toLowerCase() == _selectedGenre!.toLowerCase())
            .toList();
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      filteredBooks = filteredBooks
          .where((book) =>
              book.title.toLowerCase().contains(query) ||
              book.genre.toLowerCase().contains(query) ||
              book.posterName.toLowerCase().contains(query))
          .toList();
    }

    // Recommended books subset
    final recommendedBooks = StaticData.allBooks
        .where((b) => StaticData.recommendedBookIds.contains(b.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Store'),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu_rounded),
            tooltip: 'Open menu',
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor:
                  theme.colorScheme.primary.withValues(alpha: 0.08),
              shape: const CircleBorder(),
            ),
            icon: const Icon(Icons.person_outline_rounded),
            tooltip: 'My Account',
            onPressed: () {
              Navigator.pushNamed(context, '/account');
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      drawer: AppDrawer(
        onViewBookStore: _scrollToAllBooks,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1E354B), Color(0xFF455C62)],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.auto_stories_outlined,
                            color: Color(0xFFEAC3A3), size: 16),
                        SizedBox(width: 8),
                        Text(
                          'YOUR READING CORNER',
                          style: TextStyle(
                            color: Color(0xFFEAC3A3),
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.4,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Find your next great read',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'serif',
                        fontSize: 28,
                        height: 1.1,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Explore stories selected for curious readers.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() => _searchQuery = value.trim());
                      },
                      decoration: InputDecoration(
                        hintText: 'Search title, genre, or seller',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: _searchQuery.isEmpty
                            ? null
                            : IconButton(
                                tooltip: 'Clear search',
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _searchQuery = '');
                                },
                                icon: const Icon(Icons.close_rounded),
                              ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // 1. SECTION: Book Genre
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Book Genres',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF222222),
                    ),
                  ),
                  if (_selectedGenre != null)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _selectedGenre = null;
                        });
                      },
                      child: const Text('Clear Filter'),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: StaticData.genres.length,
                itemBuilder: (context, index) {
                  final genre = StaticData.genres[index];
                  final isSelected = _selectedGenre == genre.name;
                  return GenreChip(
                    genre: genre,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _selectedGenre = isSelected ? null : genre.name;
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // 2. SECTION: Recommended Books
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Text(
                    'Recommended Books',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF222222),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.auto_awesome,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 275,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: recommendedBooks.length,
                itemBuilder: (context, index) {
                  final book = recommendedBooks[index];
                  return RecommendedCard(
                    book: book,
                    onTap: () => _openBookDetail(book),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // 3. SECTION: All Books
            Padding(
              key: _allBooksSectionKey,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _selectedGenre != null
                        ? 'Books in "$_selectedGenre"'
                        : 'All Books',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF222222),
                    ),
                  ),
                  Text(
                    '${filteredBooks.length} available',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            if (filteredBooks.isEmpty)
              Padding(
                padding: const EdgeInsets.all(32),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.search_off,
                          size: 48, color: Colors.grey.shade400),
                      const SizedBox(height: 8),
                      Text(
                        'No books found. Try a different search or genre.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: filteredBooks.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final book = filteredBooks[index];
                  return BookCard(
                    book: book,
                    onTap: () => _openBookDetail(book),
                  );
                },
              ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
