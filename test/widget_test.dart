import 'package:directorio_usuarios/main.dart';
import 'package:directorio_usuarios/screens/home_screen.dart';
import 'package:directorio_usuarios/screens/splash_screen.dart';
import 'package:directorio_usuarios/widgets/user_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  testWidgets('El splash abre Inicio y muestra un usuario', (tester) async {
    final client = MockClient((request) async {
      expect(request.url.path, '/users');

      return http.Response('''
        {
          "users": [
            {
              "id": 1,
              "firstName": "Ana",
              "lastName": "Lopez",
              "age": 24,
              "email": "ana@example.com",
              "phone": "555-0100",
              "image": "https://example.com/avatar.png"
            }
          ]
        }
        ''', 200);
    });

    await http.runWithClient(() async {
      await tester.pumpWidget(const DirectorioUsuariosApp());
      await tester.pump(const Duration(milliseconds: 3999));
      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(HomeScreen), findsNothing);

      await tester.pump(const Duration(milliseconds: 1));
      await tester.pumpAndSettle();

      expect(find.byType(SplashScreen), findsNothing);
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.byType(UserCard), findsOneWidget);
      expect(find.text('Ana Lopez'), findsOneWidget);
    }, () => client);
  });
}
