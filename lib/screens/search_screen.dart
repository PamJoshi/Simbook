import 'package:flutter/material.dart';
import 'simbook_drawer.dart';
import '../database_helper.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _idNumberController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  List<Customer> _results = [];
  bool _loading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _idNumberController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    setState(() => _loading = true);
    final name = _nameController.text.trim();
    final idNumber = _idNumberController.text.trim();
    final date = _dateController.text.trim();
    
    print('=== SEARCH DEBUG ===');
    print('Search parameters:');
    print('  Name: "$name"');
    print('  ID Number: "$idNumber"');
    print('  Date: "$date"');
    
    List<Customer> results;
    try {
      if (name.isEmpty && idNumber.isEmpty && date.isEmpty) {
        print('Performing full customer list retrieval...');
        results = await DatabaseHelper.instance.getCustomers();
      } else {
        print('Performing filtered search...');
        results = await DatabaseHelper.instance.searchCustomers(
          name: name,
          idNumber: idNumber,
          date: date,
        );
      }
      
      print('Search completed. Results found: ${results.length}');
      for (int i = 0; i < results.length; i++) {
        final customer = results[i];
        print('Result $i: ${customer.toMap()}');
      }
      
    } catch (e) {
      print('Search failed with error: $e');
      results = [];
    }
    
    setState(() {
      _results = results;
      _loading = false;
    });
    print('===================');
  }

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
            'Search',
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
                            Icons.search,
                            size: 56,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        AnimatedOpacity(
                          opacity: 1.0,
                          duration: const Duration(milliseconds: 700),
                          child: Text(
                            'Search',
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
                            child: const Text('Search SIM Records'),
                          ),
                          const Divider(),
                          TextFormField(
                            controller: _nameController,
                            decoration: const InputDecoration(
                              labelText: 'Name',
                              prefixIcon: Icon(Icons.person),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _idNumberController,
                            decoration: const InputDecoration(
                              labelText: 'ID Number',
                              prefixIcon: Icon(Icons.badge),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _dateController,
                            decoration: const InputDecoration(
                              labelText: 'Registration Date',
                              prefixIcon: Icon(Icons.date_range),
                            ),
                          ),
                          const SizedBox(height: 12),
                          // Reference Name search removed (not in schema)
                          const SizedBox(height: 18),
                          ElevatedButton.icon(
                            onPressed: _loading ? null : _search,
                            icon: const Icon(Icons.search),
                            label:
                                _loading
                                    ? Text('Searching...')
                                    : Text('Search'),
                          ),
                          const SizedBox(height: 18),
                          Divider(),
                          _loading
                              ? Center(child: CircularProgressIndicator())
                              : _results.isEmpty
                              ? Center(
                                child: Text(
                                  'No results to display.',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              )
                              : ListView.separated(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: _results.length,
                                separatorBuilder: (_, __) => Divider(),
                                itemBuilder: (context, index) {
                                  final c = _results[index];
                                  return ListTile(
                                    title: Text(c.name),
                                    subtitle: Text(
                                      'ID:  A0${c.idProofNumber}\nDate: ${c.registrationDate}',
                                    ),
                                    trailing: Text(c.simProvider),
                                  );
                                },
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
