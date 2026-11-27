import 'package:flutter/material.dart';

import 'order_confirmation_page.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key, required this.productTitle});

  final String productTitle;

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  bool _payByCard = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Заказ и оплата')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Ваш заказ:', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(widget.productTitle),
          const SizedBox(height: 24),
          Text('Способ оплаты', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.credit_card),
            title: const Text('Банковская карта'),
            selected: _payByCard,
            trailing: Icon(
              _payByCard ? Icons.radio_button_checked : Icons.radio_button_off,
            ),
            onTap: () => setState(() => _payByCard = true),
          ),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: const Text('Электронный кошелёк'),
            selected: !_payByCard,
            trailing: Icon(
              !_payByCard ? Icons.radio_button_checked : Icons.radio_button_off,
            ),
            onTap: () => setState(() => _payByCard = false),
          ),
          const SizedBox(height: 24),
          Text(
            'Учебный заказ: оплата имитируется, деньги не списываются.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              // Заменяем экран оплаты, чтобы к нему нельзя было вернуться назад.
              Navigator.pushReplacement<void, void>(
                context,
                MaterialPageRoute<void>(
                  builder: (_) =>
                      OrderConfirmationPage(productTitle: widget.productTitle),
                ),
              );
            },
            child: const Text('Оплатить'),
          ),
        ],
      ),
    );
  }
}
