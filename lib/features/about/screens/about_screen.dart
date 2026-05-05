import 'package:about_app/features/about/controllers/about_controller.dart';
import 'package:about_app/features/about/screens/people_page.dart';
import 'package:about_app/features/about/screens/rom_info_page.dart';
import 'package:flutter/material.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final controller = AboutController();
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    controller.load();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      PeoplePage(controller: controller),
      RomInfoPage(controller: controller),
    ];
    return Scaffold(
      body: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final error = controller.error;
            debugPrint('error: $error');

            if (error != null && error.isNotEmpty) {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Configuration Error'),
                  content: Text(error),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Close'),
                    ),
                  ],
                ),
              );

              controller.error = null;
            }
          });

          return pages[currentIndex];
        },
      ),
      bottomNavigationBar: NavigationBar(
        elevation: 3,
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() => currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.people_alt_outlined),
            selectedIcon: Icon(Icons.people_alt_rounded),
            label: 'Team',
          ),
          NavigationDestination(
            icon: Icon(Icons.phone_android_outlined),
            selectedIcon: Icon(Icons.phone_android_rounded),
            label: 'ROM',
          ),
        ],
      ),
    );
  }
}
