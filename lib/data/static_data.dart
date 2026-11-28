import 'package:flutter/material.dart';
import '../models/book.dart';
import '../models/genre.dart';
import '../models/user.dart';

/// Static, local-only dataset for the Book Store app.
class StaticData {
  StaticData._();

  /// Genres offered in the store.
  static const List<Genre> genres = [
    Genre(name: 'Fiction', icon: Icons.auto_stories),
    Genre(name: 'Mystery', icon: Icons.search),
    Genre(name: 'Romance', icon: Icons.favorite),
    Genre(name: 'Sci-Fi', icon: Icons.rocket_launch),
    Genre(name: 'Biography', icon: Icons.person_outline),
    Genre(name: 'Children', icon: Icons.child_care),
  ];

  /// Demo user accounts available out of the box.
  static final List<User> demoUsers = [
    const User(
      name: 'Demo Reader',
      email: 'demo@bookstore.test',
      password: 'demo1234',
      gender: 'Female',
      phone: '+1 555-0199',
      imagePath: 'assets/images/avatar1.png',
    ),
  ];

  /// Available avatar options for user profile selection.
  static const List<String> availableAvatars = [
    'assets/images/avatar1.png',
    'assets/images/avatar2.png',
    'assets/images/avatar3.png',
    'assets/images/avatar4.png',
    'assets/images/avatar5.png',
    'assets/images/avatar6.png',
    'assets/images/avatar7.png',
    'assets/images/avatar8.png',
  ];

  /// Recommended book IDs displayed on the home slider.
  static const List<String> recommendedBookIds = ['1', '2', '4', '5'];

  /// Full static library of books with hard-coded posters.
  static final List<Book> allBooks = [
    Book(
      id: '1',
      title: 'The Great Gatsby',
      genre: 'Fiction',
      price: 15.99,
      description:
          'Set in the Jazz Age on Long Island, the novel depicts narrator Nick Carraway\'s interactions with mysterious millionaire Jay Gatsby and Gatsby\'s obsession to reunite with his former lover, Daisy Buchanan.',
      postedAt: DateTime(2026, 10, 15, 14, 30),
      posterName: 'Sarah Jenkins',
      posterPhone: '+1 234-567-8901',
      posterAvatar: 'assets/images/avatar1.png',
      cover: 'assets/images/book1.jpg',
    ),
    Book(
      id: '2',
      title: 'Silent Echoes',
      genre: 'Mystery',
      price: 12.50,
      description:
          'A quiet lakeside town is shaken when an unsolved case from twenty years ago suddenly resurfaces with cryptic new clues. Detective Evelyn Cross must untangle layers of long-buried secrets.',
      postedAt: DateTime(2026, 10, 18, 9, 15),
      posterName: 'David Kim',
      posterPhone: '+1 345-678-9012',
      posterAvatar: 'assets/images/avatar2.png',
      cover: 'assets/images/book2.jpg',
    ),
    Book(
      id: '3',
      title: 'Love Under the Stars',
      genre: 'Romance',
      price: 14.00,
      description:
          'When an astronomer and an urban architect meet by chance during a meteor shower festival, their clashing lifestyles find harmony under the midnight sky.',
      postedAt: DateTime(2026, 10, 20, 18, 45),
      posterName: 'Emma Watson',
      posterPhone: '+1 456-789-0123',
      posterAvatar: 'assets/images/avatar3.png',
      cover: 'assets/images/book3.jpg',
    ),
    Book(
      id: '4',
      title: 'Beyond the Cosmos',
      genre: 'Sci-Fi',
      price: 18.75,
      description:
          'Humanity\'s first deep-space exploration vessel discovers an ancient artifact orbiting a dying star, holding the blueprint for interdimensional travel and dangerous cosmic truths.',
      postedAt: DateTime(2026, 10, 22, 11, 0),
      posterName: 'Alex Rivera',
      posterPhone: '+1 567-890-1234',
      posterAvatar: 'assets/images/avatar4.png',
      cover: 'assets/images/book4.jpg',
    ),
    Book(
      id: '5',
      title: 'The Innovator\'s Mind',
      genre: 'Biography',
      price: 22.00,
      description:
          'An intimate and inspiring chronicle of the visionary thinkers, engineers, and rebels who transformed renewable energy and computing over the past century.',
      postedAt: DateTime(2026, 10, 24, 16, 20),
      posterName: 'Michael Chang',
      posterPhone: '+1 678-901-2345',
      posterAvatar: 'assets/images/avatar5.png',
      cover: 'assets/images/book5.jpg',
    ),
    Book(
      id: '6',
      title: 'The Secret Forest',
      genre: 'Children',
      price: 9.99,
      description:
          'Join Oliver the rabbit and his magical woodland companions on an adventurous quest to return the fallen star back to the night sky.',
      postedAt: DateTime(2026, 10, 25, 8, 30),
      posterName: 'Jessica Taylor',
      posterPhone: '+1 789-012-3456',
      posterAvatar: 'assets/images/avatar6.png',
      cover: 'assets/images/book6.jpg',
    ),
    Book(
      id: '7',
      title: 'Whispers in the Dark',
      genre: 'Mystery',
      price: 11.49,
      description:
          'An isolated manor on the Scottish cliffs harbors an eccentric family and a succession of midnight disappearances that defy rational explanation.',
      postedAt: DateTime(2026, 10, 27, 21, 10),
      posterName: 'Robert Brown',
      posterPhone: '+1 890-123-4567',
      posterAvatar: 'assets/images/avatar7.png',
      cover: 'assets/images/book7.jpg',
    ),
    Book(
      id: '8',
      title: 'Galactic Frontiers',
      genre: 'Sci-Fi',
      price: 16.99,
      description:
          'A gritty tale of asteroid miners, rebel factions, and high-stakes survival at the outer rim of colonized space.',
      postedAt: DateTime(2026, 10, 29, 13, 0),
      posterName: 'Laura Miller',
      posterPhone: '+1 901-234-5678',
      posterAvatar: 'assets/images/avatar8.png',
      cover: 'assets/images/book8.jpg',
    ),
  ];
}
