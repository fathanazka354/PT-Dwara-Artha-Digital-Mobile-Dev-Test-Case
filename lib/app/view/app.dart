import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ticket_app/l10n/l10n.dart';
import 'package:ticket_app/ticket/providers/ticket_provider.dart';
import 'package:ticket_app/ticket/view/ticket_list_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TicketProvider(),
      child: MaterialApp(
        title: 'Ticket App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const TicketListPage(),
      ),
    );
  }
}
