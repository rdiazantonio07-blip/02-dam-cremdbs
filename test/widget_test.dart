import 'package:directorio_usuarios/main.dart';
import 'package:directorio_usuarios/screens/home_screen.dart';
import 'package:directorio_usuarios/screens/splash_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('El splash abre Home después de 4 segundos', (tester) async {
    await tester.pumpWidget(const DirectorioUsuariosApp());

    await tester.pump(const Duration(milliseconds: 3999));
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);

    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(SplashScreen), findsNothing);
  });
}
