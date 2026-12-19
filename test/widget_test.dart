
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:my_movie_list/main.dart';
import 'package:my_movie_list/controllers/film_controller.dart';
import 'package:my_movie_list/pages/home_page.dart';

void main() {
  setUp(() {
    Get.testMode = true;
    Get.put(FilmController());
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('MyMovieList dapat ditampilkan', (WidgetTester tester) async {
    await tester.pumpWidget(const MyMovieListApp());

    expect(find.byType(HomePage), findsOneWidget);
  });
}
