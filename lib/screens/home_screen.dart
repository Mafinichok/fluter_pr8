import 'package:flutter/material.dart';
import '../app_state_provider.dart';
import 'profile_screen.dart';
import 'my_plants_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print('HomeScreen: didChangeDependencies вызван');

    // Получаем состояние при изменении зависимостей
    final appState = AppStateProvider.of(context);
    print('Текущее имя пользователя: ${appState.user.name}');
  }

  @override
  Widget build(BuildContext context) {
    // Получаем состояние через InheritedWidget
    final appState = AppStateProvider.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Главный экран'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Имя пользователя:',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            // Прямой доступ к данным из состояния
            Text(
              appState.user.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(200, 50),
              ),
              child: const Text('Профиль'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MyPlantsScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(200, 50),
              ),
              child: const Text('Мои растения'),
            ),
          ],
        ),
      ),
    );
  }
}