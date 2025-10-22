import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';
import '../controllers/time_entry_controller.dart';
import 'history_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final timeCtrl = context.read<TimeEntryController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const HistoryView()));
            },
            icon: const Icon(Icons.history),
          ),
          IconButton(
            onPressed: () {
              auth.logout();
              Navigator.of(context).pushReplacementNamed('/');
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                final userId = auth.currentUser?.id;
                if (userId == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Usuário não autenticado')),
                  );
                  return;
                }
                final messenger = ScaffoldMessenger.of(context);
                final ok = await timeCtrl.registerTimeEntry(userId);
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      ok ? 'Ponto registrado' : timeCtrl.error ?? 'Erro',
                    ),
                  ),
                );
              },
              child: const Text('Registrar Ponto'),
            ),
            const SizedBox(height: 20),
            StreamBuilder(
              stream: timeCtrl.getLast(auth.currentUser?.id ?? ''),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data == null) {
                  return const Text('Nenhum registro');
                }
                final doc = snapshot.data!;
                final ts = doc['timestamp'];
                return Text('Último: ${ts?.toDate() ?? '---'}');
              },
            ),
          ],
        ),
      ),
    );
  }
}
