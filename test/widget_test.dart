import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_perfil_dev/main.dart';

void main() {
  testWidgets('Renderiza perfil, alterna tema, favoritas y navega al resumen', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MiPerfilDevApp()));

    expect(find.text('Mi Perfil Dev'), findsOneWidget);
    expect(find.text('Juan Camilo Villa Osorio'), findsOneWidget);
    expect(find.text('Desarrollador Flutter'), findsOneWidget);
    expect(find.text('3 favoritas'), findsOneWidget);

    await tester.tap(find.byTooltip('Cambiar a tema oscuro'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Cambiar a tema claro'), findsOneWidget);

    final favoriteButton = find.byTooltip('Marcar Git y GitHub como favorita');
    await tester.scrollUntilVisible(favoriteButton, 200);
    await tester.pumpAndSettle();
    await tester.tap(favoriteButton);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Quitar Git y GitHub de favoritas'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('4 favoritas'), -200);
    expect(find.text('4 favoritas'), findsOneWidget);

    await tester.tap(find.text('Ver resumen'));
    await tester.pumpAndSettle();
    expect(find.text('Resumen del Perfil'), findsOneWidget);
    expect(find.text('4 de 8'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Git y GitHub'), 200);
    expect(find.text('Git y GitHub'), findsOneWidget);

    final backButton = find.text('Volver al perfil');
    await tester.scrollUntilVisible(backButton, 200);
    await tester.pumpAndSettle();
    await tester.tap(backButton);
    await tester.pumpAndSettle();
    expect(find.text('Mi Perfil Dev'), findsOneWidget);
  });
}
