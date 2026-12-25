import 'package:material_ui/material_ui.dart';

import 'gallery.dart';
import 'navbar_playground.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modern Navbar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Geist', colorSchemeSeed: Colors.blue),
      home: const HomePage(),
    );
  }
}

/// Switches between the playground and a page of ready-made examples.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _page == 0 ? const NavbarPlayground() : const GalleryPage(),
      bottomNavigationBar: Theme(
        data: ThemeData(brightness: Brightness.dark, fontFamily: 'Geist'),
        child: NavigationBar(
          backgroundColor: const Color(0xFF121212),
          height: 60,
          selectedIndex: _page,
          onDestinationSelected: (page) => setState(() => _page = page),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.tune), label: 'Playground'),
            NavigationDestination(
              icon: Icon(Icons.grid_view),
              label: 'Examples',
            ),
          ],
        ),
      ),
    );
  }
}
