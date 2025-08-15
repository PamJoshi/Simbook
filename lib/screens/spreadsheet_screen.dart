import 'package:flutter/material.dart';
import 'simbook_drawer.dart';

class SpreadSheetScreen extends StatelessWidget {
  const SpreadSheetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        brightness: Brightness.light,
        primary: Colors.blue.shade700,
        secondary: Colors.blueAccent,
        background: Colors.white,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: Colors.white,
      cardTheme: CardTheme(
        color: Colors.white,
        elevation: 4,
        shadowColor: Colors.blue.withOpacity(0.10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );

    return Theme(
      data: theme,
      child: Scaffold(
        drawer: const SimBookDrawer(),
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.blue.shade700),
          title: Text(
            'Spreadsheet',
            style: theme.textTheme.titleLarge?.copyWith(
              color: Colors.blue.shade700,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
          ),
          centerTitle: true,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.blue.shade700, Colors.blue.shade50],
              stops: [0.0, 0.3],
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 0),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Column(
                      children: [
                        AnimatedScale(
                          scale: 1.0,
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeOutBack,
                          child: Icon(
                            Icons.table_chart,
                            size: 56,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        AnimatedOpacity(
                          opacity: 1.0,
                          duration: const Duration(milliseconds: 700),
                          child: Text(
                            'Spreadsheet',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 0,
                    ),
                    elevation: 8,
                    shadowColor: Colors.blue.withOpacity(0.15),
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: BorderSide(color: Colors.blue.shade50, width: 1.5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 28.0,
                        horizontal: 24.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AnimatedDefaultTextStyle(
                            style: theme.textTheme.titleMedium!.copyWith(
                              color: Colors.blue.shade700,
                            ),
                            duration: const Duration(milliseconds: 400),
                            child: const Text('SIM Registration Spreadsheet'),
                          ),
                          const Divider(),
                          // Placeholder for spreadsheet table
                          Center(
                            child: Text(
                              'No data to display.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
