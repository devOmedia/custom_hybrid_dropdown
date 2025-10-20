import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nested Dropdown Demo',
      theme: ThemeData(useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedAccount;
  String? selectedLabel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nested Dropdown Demo')),
      body: Center(
        child: MenuAnchor(
          // Optional: tweak where the first menu appears
          alignmentOffset: const Offset(0, 8),
          style: MenuStyle(
            padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 8)),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          builder: (context, controller, child) {
            return FilledButton.tonal(
              onPressed: () => controller.isOpen ? controller.close() : controller.open(),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.sms),
                  const SizedBox(width: 8),
                  Text(selectedAccount ?? 'Twilio'),
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            );
          },

          // FIRST-LEVEL MENU
          menuChildren: [
            MenuItemButton(
              leadingIcon: const Icon(Icons.all_inbox),
              onPressed: () {},
              child: const Text('All Chats'),
            ),

            // TWILIO → SECOND-LEVEL MENU
            SubmenuButton(
              leadingIcon: const Icon(Icons.sms),
              child: const Text('Twilio'),
              menuChildren: [
                // ACCOUNTS submenu
                SubmenuButton(
                  leadingIcon: const Icon(Icons.account_circle),
                  child: const Text('Accounts'),
                  menuChildren: [
                    for (final phone in const [
                      '+447400459974',
                      '+19788787822',
                      '+447427831650',
                    ])
                      MenuItemButton(
                        leadingIcon: const Icon(Icons.radio_button_unchecked),
                        onPressed: () => setState(() => selectedAccount = phone),
                        child: Text(phone),
                      ),
                  ],
                ),

                // LABELS submenu
                SubmenuButton(
                  leadingIcon: const Icon(Icons.label),
                  child: const Text('Labels'),
                  menuChildren: [
                    for (final lbl in const ['VIP', 'Leads', 'Support', 'Billing'])
                      MenuItemButton(
                        onPressed: () => setState(() => selectedLabel = lbl),
                        child: Text(lbl),
                      ),
                  ],
                ),
              ],
            ),

            // Other top-level channels for realism
            SubmenuButton(
              leadingIcon:  Icon(Icons.whatshot),
              menuChildren: [
                MenuItemButton(child: const Text('All Accounts')),
                MenuItemButton(child: const Text('Business #1')),
              ],
              child: const Text('WhatsApp'),
            ),
            SubmenuButton(
              leadingIcon: const Icon(Icons.mail),
              menuChildren: [
                MenuItemButton(child: const Text('Support Inbox')),
                MenuItemButton(child: const Text('Sales Inbox')),
              ],
              child: const Text('Email'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: selectedAccount == null && selectedLabel == null
          ? null
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          'Selected → '
              '${selectedAccount != null ? "Account: $selectedAccount" : ""}'
              '${selectedAccount != null && selectedLabel != null ? " • " : ""}'
              '${selectedLabel != null ? "Label: $selectedLabel" : ""}',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
