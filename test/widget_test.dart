import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:publica_app/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('agrega una tarea y la marca como hecha', (tester) async {
    await tester.pumpWidget(const PendientesApp());
    await tester.pumpAndSettle();
    expect(find.text('No hay tareas. ¡Agrega una!'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('campoTarea')), 'Comprar pan');
    await tester.tap(find.byKey(const Key('botonAgregar')));
    await tester.pumpAndSettle();

    expect(find.text('Comprar pan'), findsOneWidget);
    expect(find.text('1 pendiente(s) de 1'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(find.text('0 pendiente(s) de 1'), findsOneWidget);
  });

  testWidgets('no permite tareas vacías (hallazgo H1)', (tester) async {
    await tester.pumpWidget(const PendientesApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('campoTarea')), '   ');
    await tester.tap(find.byKey(const Key('botonAgregar')));
    await tester.pump();

    expect(find.text('Escribe una tarea antes de agregarla'), findsOneWidget);
    expect(find.text('0 pendiente(s) de 0'), findsOneWidget);
  });

  testWidgets('datos corruptos no rompen la app (hallazgo H2)', (tester) async {
    SharedPreferences.setMockInitialValues({'tareas_v1': '{basura'});
    await tester.pumpWidget(const PendientesApp());
    await tester.pumpAndSettle();
    expect(find.text('No hay tareas. ¡Agrega una!'), findsOneWidget);
  });
}
