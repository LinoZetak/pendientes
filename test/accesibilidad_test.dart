import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:publica_app/main.dart';
import 'package:publica_app/ui/tareas_page.dart' show accionEliminar;
import 'package:shared_preferences/shared_preferences.dart';

/// Rúbrica (sección 7, "Cumplimiento ejemplar"): accesibilidad documentada y
/// verificada con las guías oficiales de Android e iOS que trae flutter_test.
void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> abrirConUnaTarea(WidgetTester tester) async {
    await tester.pumpWidget(const PendientesApp());
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('campoTarea')), 'Estudiar');
    await tester.tap(find.byKey(const Key('botonAgregar')));
    await tester.pumpAndSettle();
  }

  testWidgets('cumple las guías de accesibilidad de Android e iOS', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await abrirConUnaTarea(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    handle.dispose();
  });

  testWidgets('se puede eliminar sin deslizar (botón con etiqueta)', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await abrirConUnaTarea(tester);

    // TalkBack / VoiceOver: la fila ofrece la acción "Eliminar tarea".
    expect(
      tester.getSemantics(find.byType(MergeSemantics).first),
      isSemantics(customActions: [accionEliminar]),
    );

    // Botón visible (alternativa al gesto de deslizar).
    await tester.tap(find.byTooltip('Eliminar "Estudiar"'));
    await tester.pumpAndSettle();
    expect(find.text('0 pendiente(s) de 0'), findsOneWidget);
    handle.dispose();
  });
}
