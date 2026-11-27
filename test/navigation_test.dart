import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_5/main.dart';
import 'package:flutter_application_5/order_confirmation_page.dart';
import 'package:flutter_application_5/order_page.dart';
import 'package:flutter_application_5/product_detail_page.dart';

Future<void> openCheckout(WidgetTester tester, String title) async {
  await tester.pumpWidget(const MainApp());
  await tester.tap(find.text(title));
  await tester.pumpAndSettle();
  expect(find.text(title), findsNWidgets(2));
  expect(
    find.text(title.replaceFirst('Товар', 'Описание товара')),
    findsOneWidget,
  );
  await tester.tap(find.text('Купить'));
  await tester.pumpAndSettle();
  expect(find.byType(OrderPage), findsOneWidget);
  expect(find.text(title), findsOneWidget);
}

void main() {
  testWidgets('Purchase keeps the product and clears the stack on return', (
    tester,
  ) async {
    await openCheckout(tester, 'Товар 3');
    await tester.tap(find.text('Электронный кошелёк'));
    await tester.pump();
    final wallet = tester.widget<ListTile>(
      find.widgetWithText(ListTile, 'Электронный кошелёк'),
    );
    expect(wallet.selected, isTrue);
    await tester.tap(find.text('Оплатить'));
    await tester.pumpAndSettle();
    expect(find.byType(OrderConfirmationPage), findsOneWidget);
    expect(find.text('Заказ успешно оформлен'), findsOneWidget);
    expect(find.text('Товар 3'), findsOneWidget);
    expect(
      tester.widget<Icon>(find.byIcon(Icons.check_circle)).color,
      Colors.green,
    );
    expect(find.byType(OrderPage, skipOffstage: false), findsNothing);
    await tester.tap(find.text('Вернуться в каталог'));
    await tester.pumpAndSettle();
    expect(find.byType(ProductListPage), findsOneWidget);
    expect(find.byType(ProductDetailPage, skipOffstage: false), findsNothing);
    expect(
      find.byType(OrderConfirmationPage, skipOffstage: false),
      findsNothing,
    );
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    expect(navigator.canPop(), isFalse);
    // После очистки стека можно начать новый заказ с другим товаром.
    await tester.tap(find.text('Товар 1'));
    await tester.pumpAndSettle();
    expect(find.text('Описание товара 1'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Back before payment returns to the selected product', (
    tester,
  ) async {
    await openCheckout(tester, 'Товар 2');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailPage), findsOneWidget);
    expect(find.text('Товар 2'), findsNWidgets(2));
    expect(find.text('Описание товара 2'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Confirmation fits a small screen with large text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(2)),
          child: child!,
        ),
        home: const OrderConfirmationPage(productTitle: 'Товар 6'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Вернуться в каталог'));
    expect(find.text('Вернуться в каталог').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
