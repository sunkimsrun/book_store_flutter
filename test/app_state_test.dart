import 'package:flutter_test/flutter_test.dart';
import 'package:my_project/data/static_data.dart';
import 'package:my_project/state/app_state.dart';

void main() {
  test('likes are isolated per account and restored on login', () {
    final state = AppState();
    addTearDown(state.dispose);
    final firstBook = StaticData.allBooks[0];
    final secondBook = StaticData.allBooks[1];

    state.toggleLike(firstBook);
    state.signOut();
    expect(state.likedBooks, isEmpty);
    expect(state.isLiked(firstBook), isFalse);

    state.register(' Reader@Example.com ', 'password');
    expect(state.likedBooks, isEmpty);
    expect(state.isLiked(firstBook), isFalse);
    state.toggleLike(secondBook);
    expect(state.likedBooks, [secondBook]);

    expect(state.login('demo@bookstore.test', 'demo1234'), isTrue);
    expect(state.likedBooks, [firstBook]);
    expect(state.isLiked(secondBook), isFalse);

    expect(state.login('reader@example.com', 'password'), isTrue);
    expect(state.likedBooks, [secondBook]);
    state.updateProfile(name: 'Reader');
    expect(state.isLiked(secondBook), isTrue);
    state.toggleLike(secondBook);
    expect(state.likedBooks, isEmpty);

    expect(state.login('demo@bookstore.test', 'demo1234'), isTrue);
    expect(state.likedBooks, [firstBook]);
  });

  test('liking a book while signed out fails explicitly', () {
    final state = AppState();
    addTearDown(state.dispose);
    state.signOut();

    expect(
      () => state.toggleLike(StaticData.allBooks.first),
      throwsStateError,
    );
  });
}
