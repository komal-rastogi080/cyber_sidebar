import 'package:flutter/material.dart';
import 'cyber_sidebar/theme.dart'; // Ensure CyberTheme is defined here
import 'cyber_sidebar/sidebar.dart';

void main() => runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MainScaffold()
));

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Breakpoint for Desktop vs Mobile layout
        bool isDesktop = constraints.maxWidth >= 900;

        return Scaffold(
          // Mobile Drawer logic with Builder to provide proper context
          drawer: isDesktop ? null : Builder(
            builder: (innerContext) => CyberSidebar(
              isMobile: true,
              selectedIndex: _currentIndex,
              onTabChange: (int index) {
                setState(() => _currentIndex = index);
                Navigator.pop(innerContext); // Safely close the drawer
              },
              onLogout: () => print("Logout Sequence Initiated"),
            ),
          ),

          appBar: isDesktop ? null : AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: const Text("PUI TERMINAL", style: TextStyle(fontSize: 14)),
          ),

          body: Row(
            children: [
              // Permanent Sidebar for Desktop View
              if (isDesktop)
                CyberSidebar(
                  isMobile: false,
                  selectedIndex: _currentIndex,
                  onTabChange: (int index) => setState(() => _currentIndex = index),
                  onLogout: () => print("Logout Sequence Initiated"),
                ),

              // Central content area
              Expanded(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.2),
                  child: Center(
                    child: Text(
                      "SYSTEM_NODE_0$_currentIndex",
                      style: const TextStyle(fontSize: 24, letterSpacing: 4),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}