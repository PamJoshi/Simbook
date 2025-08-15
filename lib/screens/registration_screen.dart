import 'package:flutter/material.dart';
import 'simbook_drawer.dart';
import '../database_helper.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  // Dropdown values
  final List<String> _simProviders = ['Jio', 'Airtel', 'VI', 'BSNL', 'MTNL'];
  final List<String> _idProofTypes = [
    'Aadhaar Card',
    'PAN Card',
    'Voter ID',
    'Passport',
    'Driving License',
  ];

  // Form fields
  String? _selectedSimProvider;
  DateTime? _selectedDate;
  bool _sameAddress = false;
  String? _selectedIdProofType;
  bool _sameAddressProofType = false;

  // FIXED: Add missing critical controllers
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _middleNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _simNumberController = TextEditingController();
  final TextEditingController _altPhoneController = TextEditingController();
  
  final TextEditingController _idProofNumberController =
      TextEditingController();
  final TextEditingController _addressProofNumberController =
      TextEditingController();
  final TextEditingController _currentAddressController =
      TextEditingController();
  final TextEditingController _permanentAddressController =
      TextEditingController();

  // Add controllers for country code
  final TextEditingController _countryCodeController = TextEditingController(
    text: '+91',
  );
  final TextEditingController _altCountryCodeController = TextEditingController(
    text: '+91',
  );

  // Animation controller for card
  late final AnimationController _cardAnimController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  );

  @override
  void initState() {
    super.initState();
    _cardAnimController.forward();
  }

  @override
  void dispose() {
    _cardAnimController.dispose();
    // FIXED: Dispose all controllers to prevent memory leaks
    _firstNameController.dispose();
    _middleNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _simNumberController.dispose();
    _altPhoneController.dispose();
    _idProofNumberController.dispose();
    _addressProofNumberController.dispose();
    _currentAddressController.dispose();
    _permanentAddressController.dispose();
    _countryCodeController.dispose();
    _altCountryCodeController.dispose();
    super.dispose();
  }

  // Helper for date picker
  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(), // Restrict to today or earlier
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _handleSameAddress(bool? value) {
    setState(() {
      _sameAddress = value ?? false;
      if (_sameAddress) {
        _permanentAddressController.text = _currentAddressController.text;
      }
    });
  }

  void _handleCurrentAddressChanged(String value) {
    if (_sameAddress) {
      _permanentAddressController.text = value;
    }
  }

  // No-op handler for ID proof number changes
  void _handleIdProofNumberChanged(String value) {}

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
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white, // All fields white
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue.shade700, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        labelStyle: TextStyle(color: Colors.blue.shade700),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          elevation: 2,
        ),
      ),
      cardTheme: CardTheme(
        color: Colors.white,
        elevation: 4,
        shadowColor: Colors.blue.withOpacity(0.10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFFE3E8F0),
        thickness: 1.2,
        space: 32,
      ),
    );

    return Theme(
      data: theme,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.blue.shade700),
          title: Text(
            'SIM Registration',
            style: theme.textTheme.titleLarge?.copyWith(
              color: Colors.blue.shade700,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(
                Icons.bug_report,
                size: 22,
                color: Colors.blue.shade700,
              ),
              tooltip: 'Fill test data',
              onPressed: () {
                setState(() {
                  // FIXED: Add test data for all new controllers
                  _selectedSimProvider = _simProviders.first;
                  _selectedDate = DateTime(2025, 8, 2);
                  _selectedIdProofType = _idProofTypes.first;
                  _firstNameController.text = 'John';
                  _middleNameController.text = 'Kumar';
                  _lastNameController.text = 'Doe';
                  _phoneController.text = '9876543210';
                  _simNumberController.text = 'SIM123456789';
                  _altPhoneController.text = '9876543211';
                  _idProofNumberController.text = 'A123456789';
                  _addressProofNumberController.text = 'ADDR987654';
                  _currentAddressController.text =
                      '123 Test Street, Test City, Test State';
                  _permanentAddressController.text =
                      '123 Test Street, Test City, Test State';
                  _countryCodeController.text = '+91';
                  _altCountryCodeController.text = '+91';
                  _sameAddress = true;
                });
              },
            ),
          ],
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.blue.shade700, Colors.blue.shade50],
              stops: [0.0, 0.3], // Very shallow blue accent
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 0),
              child: Column(
                children: [
                  // Modern blue header with icon
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Column(
                      children: [
                        AnimatedScale(
                          scale: 1.0,
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeOutBack,
                          child: Icon(
                            Icons.sim_card,
                            size: 56,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        AnimatedOpacity(
                          opacity: 1.0,
                          duration: const Duration(milliseconds: 700),
                          child: Text(
                            'SIM Registration',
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
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 0,
                      ),
                      elevation: 8,
                      shadowColor: Colors.blue.withOpacity(0.15),
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(
                          color: Colors.blue.shade50,
                          width: 1.5,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 28.0,
                          horizontal: 24.0,
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AnimatedDefaultTextStyle(
                                style: theme.textTheme.titleMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade700,
                                ),
                                duration: const Duration(milliseconds: 400),
                                child: const Text('SIM Details'),
                              ),
                              const Divider(),
                              DropdownButtonFormField<String>(
                                decoration: InputDecoration(
                                  labelText: 'Company Name',
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.blue.shade700,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  prefixIcon: Icon(
                                    Icons.business,
                                    color: Colors.blue.shade700,
                                  ),
                                ),
                                items:
                                    _simProviders
                                        .map(
                                          (provider) => DropdownMenuItem(
                                            value: provider,
                                            child: Text(provider),
                                          ),
                                        )
                                        .toList(),
                                value: _selectedSimProvider,
                                onChanged:
                                    (value) => setState(
                                      () => _selectedSimProvider = value,
                                    ),
                                validator:
                                    (value) =>
                                        value == null
                                            ? 'Please select a company'
                                            : null,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  SizedBox(
                                    width: 60,
                                    child: TextFormField(
                                      controller: _countryCodeController,
                                      decoration: const InputDecoration(
                                        labelText: 'Code',
                                      ),
                                      keyboardType: TextInputType.phone,
                                      maxLength: 4,
                                      validator: (value) {
                                        if (value == null || value.isEmpty)
                                          return 'Code';
                                        if (!RegExp(
                                          r'^\+\d{1,3} ?$',
                                        ).hasMatch(value))
                                          return 'Invalid';
                                        return null;
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextFormField(
                                      decoration: const InputDecoration(
                                        labelText: 'Mobile Number',
                                      ),
                                      keyboardType: TextInputType.number,
                                      maxLength: 10,
                                      validator: (value) {
                                        if (value == null || value.isEmpty)
                                          return 'Enter mobile number';
                                        if (!RegExp(
                                          r'^\d{10} ?$',
                                        ).hasMatch(value))
                                          return 'Enter 10-digit number';
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      decoration: InputDecoration(
                                        labelText: 'Date',
                                        suffixIcon: Icon(
                                          Icons.calendar_today,
                                          color: Colors.blue.shade700,
                                        ),
                                      ),
                                      readOnly: true,
                                      onTap: () => _pickDate(context),
                                      validator: (value) {
                                        if (value == null || value.isEmpty)
                                          return 'Select date';
                                        return null;
                                      },
                                      controller: TextEditingController(
                                        text:
                                            _selectedDate == null
                                                ? ''
                                                : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                                      ),
                                      onSaved: (value) {
                                        if (value != null && value.isNotEmpty) {
                                          final parts = value.split('/');
                                          if (parts.length == 3) {
                                            _selectedDate = DateTime(
                                              int.parse(parts[2]),
                                              int.parse(parts[1]),
                                              int.parse(parts[0]),
                                            );
                                          }
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              Divider(),
                              // Section: Customer Details
                              const SizedBox(height: 18),
                              AnimatedDefaultTextStyle(
                                style: theme.textTheme.titleMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade700,
                                ),
                                duration: const Duration(milliseconds: 400),
                                child: const Text('Customer Details'),
                              ),
                              const Divider(),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: _firstNameController,
                                      decoration: const InputDecoration(
                                        labelText: 'First Name',
                                      ),
                                      validator:
                                          (value) =>
                                              value == null || value.isEmpty
                                                  ? 'Required'
                                                  : null,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _middleNameController,
                                      decoration: const InputDecoration(
                                        labelText: 'Middle Name (optional)',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _lastNameController,
                                      decoration: const InputDecoration(
                                        labelText: 'Last Name (optional)',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              Divider(),
                              // Section: Address
                              const SizedBox(height: 18),
                              AnimatedDefaultTextStyle(
                                style: theme.textTheme.titleMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade700,
                                ),
                                duration: const Duration(milliseconds: 400),
                                child: const Text('Address'),
                              ),
                              const Divider(),
                              TextFormField(
                                decoration: const InputDecoration(
                                  labelText: 'Current Address',
                                ),
                                maxLines: 2,
                                controller: _currentAddressController,
                                validator:
                                    (value) =>
                                        value == null || value.isEmpty
                                            ? 'Required'
                                            : null,
                                onChanged: _handleCurrentAddressChanged,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      decoration: const InputDecoration(
                                        labelText: 'Permanent Address',
                                      ),
                                      maxLines: 2,
                                      controller: _permanentAddressController,
                                      validator:
                                          (value) =>
                                              value == null || value.isEmpty
                                                  ? 'Required'
                                                  : null,
                                    ),
                                  ),
                                  Checkbox(
                                    value: _sameAddress,
                                    onChanged: _handleSameAddress,
                                    activeColor: Colors.blue.shade700,
                                  ),
                                  const Text('Same as Current'),
                                ],
                              ),
                              const SizedBox(height: 18),
                              Divider(),
                              // Section: Proofs
                              const SizedBox(height: 18),
                              AnimatedDefaultTextStyle(
                                style: theme.textTheme.titleMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade700,
                                ),
                                duration: const Duration(milliseconds: 400),
                                child: const Text('Proofs'),
                              ),
                              const Divider(),
                              DropdownButtonFormField<String>(
                                decoration: InputDecoration(
                                  labelText: 'ID Proof Type',
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.blue.shade700,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  prefixIcon: Icon(
                                    Icons.badge,
                                    color: Colors.blue.shade700,
                                  ),
                                ),
                                items:
                                    _idProofTypes
                                        .map(
                                          (type) => DropdownMenuItem(
                                            value: type,
                                            child: Text(type),
                                          ),
                                        )
                                        .toList(),
                                value: _selectedIdProofType,
                                onChanged:
                                    (value) => setState(
                                      () => _selectedIdProofType = value,
                                    ),
                                validator:
                                    (value) =>
                                        value == null
                                            ? 'Please select ID proof type'
                                            : null,
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                decoration: const InputDecoration(
                                  labelText: 'ID Proof Number',
                                ),
                                controller: _idProofNumberController,
                                validator:
                                    (value) =>
                                        value == null || value.isEmpty
                                            ? 'Required'
                                            : null,
                                onChanged: _handleIdProofNumberChanged,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  SizedBox(
                                    width: 60,
                                    child: TextFormField(
                                      controller: _altCountryCodeController,
                                      decoration: const InputDecoration(
                                        labelText: 'Code',
                                      ),
                                      keyboardType: TextInputType.phone,
                                      maxLength: 4,
                                      validator: (value) {
                                        if (value == null || value.isEmpty)
                                          return null;
                                        if (!RegExp(
                                          r'^\+\d{1,3} ?$',
                                        ).hasMatch(value))
                                          return 'Invalid';
                                        return null;
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _altPhoneController,
                                      decoration: const InputDecoration(
                                        labelText:
                                            'Alternate Mobile Number (optional)',
                                      ),
                                      keyboardType: TextInputType.number,
                                      maxLength: 10,
                                      validator: (value) {
                                        if (value == null || value.isEmpty)
                                          return null;
                                        if (!RegExp(
                                          r'^\d{10} ?$',
                                        ).hasMatch(value))
                                          return 'Enter 10-digit number';
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: IgnorePointer(
                                      ignoring: _sameAddressProofType,
                                      child: DropdownButtonFormField<String>(
                                        decoration: const InputDecoration(
                                          labelText: 'Address Proof Type',
                                        ),
                                        items:
                                            _idProofTypes
                                                .map(
                                                  (type) => DropdownMenuItem(
                                                    value: type,
                                                    child: Text(type),
                                                  ),
                                                )
                                                .toList(),
                                        value:
                                            _sameAddressProofType
                                                ? _selectedIdProofType
                                                : null,
                                        onChanged: (value) {
                                          setState(() {
                                            if (!_sameAddressProofType) {
                                              // Only update if not using 'Same as ID Proof'
                                            }
                                          });
                                        },
                                        validator:
                                            (value) =>
                                                value == null
                                                    ? 'Please select address proof type'
                                                    : null,
                                      ),
                                    ),
                                  ),
                                  Checkbox(
                                    value: _sameAddressProofType,
                                    onChanged: (value) {
                                      setState(() {
                                        _sameAddressProofType = value ?? false;
                                        if (_sameAddressProofType) {
                                          _addressProofNumberController.text =
                                              _idProofNumberController.text;
                                        }
                                      });
                                    },
                                    activeColor: Colors.blue.shade700,
                                  ),
                                  const Text('Same as ID Proof'),
                                ],
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                decoration: const InputDecoration(
                                  labelText: 'Address Proof Number',
                                ),
                                controller: _addressProofNumberController,
                                onChanged: (value) {},
                                validator:
                                    (value) =>
                                        value == null || value.isEmpty
                                            ? 'Required'
                                            : null,
                                onSaved: (value) {},
                                enabled: !_sameAddressProofType,
                              ),
                              const SizedBox(height: 18),
                              Divider(),
                              // Section: Local Reference (optional)
                              const SizedBox(height: 18),
                              AnimatedDefaultTextStyle(
                                style: theme.textTheme.titleMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade700,
                                ),
                                duration: const Duration(milliseconds: 400),
                                child: const Text('Local Reference (optional)'),
                              ),
                              const Divider(),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      decoration: const InputDecoration(
                                        labelText:
                                            'Local Ref First Name (optional)',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextFormField(
                                      decoration: const InputDecoration(
                                        labelText:
                                            'Local Ref Middle Name (optional)',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextFormField(
                                      decoration: const InputDecoration(
                                        labelText:
                                            'Local Ref Last Name (optional)',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                decoration: const InputDecoration(
                                  labelText:
                                      'Local Reference Address (optional)',
                                ),
                                maxLines: 2,
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                decoration: const InputDecoration(
                                  labelText:
                                      'Local Reference Mobile Number (optional)',
                                ),
                                keyboardType: TextInputType.number,
                                maxLength: 10,
                                validator: (value) {
                                  if (value == null || value.isEmpty)
                                    return null;
                                  if (!RegExp(r'^\d{10} ?$').hasMatch(value))
                                    return 'Enter 10-digit number';
                                  return null;
                                },
                              ),
                              const SizedBox(height: 28),
                              TweenAnimationBuilder<double>(
                                tween: Tween(begin: 1.0, end: 1.0),
                                duration: const Duration(milliseconds: 200),
                                builder: (context, scale, child) {
                                  return Transform.scale(
                                    scale: scale,
                                    child: child,
                                  );
                                },
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      if (_formKey.currentState!.validate()) {
                                        _formKey.currentState!.save();
                                        
                                        // DEBUG: Log form validation
                                        print('=== REGISTRATION DEBUG ===');
                                        print('Form validated successfully');
                                        print('Selected SIM Provider: $_selectedSimProvider');
                                        print('Selected Date: $_selectedDate');
                                        print('Selected ID Proof Type: $_selectedIdProofType');
                                        print('ID Proof Number: ${_idProofNumberController.text}');
                                        print('Current Address: ${_currentAddressController.text}');
                                        print('Permanent Address: ${_permanentAddressController.text}');
                                        print('Address Proof Number: ${_addressProofNumberController.text}');
                                        
                                        // FIXED: Collect all required fields from controllers
                                        final fullName = [
                                          _firstNameController.text.trim(),
                                          _middleNameController.text.trim(),
                                          _lastNameController.text.trim(),
                                        ].where((name) => name.isNotEmpty).join(' ');
                                        
                                        final fullPhone = '${_countryCodeController.text}${_phoneController.text}';
                                        final fullAltPhone = _altPhoneController.text.isNotEmpty
                                            ? '${_altCountryCodeController.text}${_altPhoneController.text}'
                                            : '';
                                        
                                        // FIXED: Now collecting data from all controllers
                                        print('=== COLLECTED DATA FIELDS ===');
                                        print('Customer Name: $fullName');
                                        print('Phone Number: $fullPhone');
                                        print('SIM Number: ${_simNumberController.text}');
                                        print('Alt Phone: $fullAltPhone');
                                        print('=============================');
                                        
                                        final customer = Customer(
                                          name: fullName,
                                          phone: fullPhone,
                                          simNumber: _simNumberController.text,
                                          simProvider: _selectedSimProvider ?? '',
                                          registrationDate: _selectedDate != null
                                              ? _selectedDate!.toIso8601String()
                                              : '',
                                          idProofType: _selectedIdProofType ?? '',
                                          idProofNumber: _idProofNumberController.text,
                                          addressProofType: _selectedIdProofType ?? '', // Using same as ID proof for now
                                          addressProofNumber: _addressProofNumberController.text,
                                          currentAddress: _currentAddressController.text,
                                          permanentAddress: _permanentAddressController.text,
                                          altPhone: fullAltPhone,
                                        );
                                        
                                        print('=== CUSTOMER OBJECT CREATED ===');
                                        print('Customer: ${customer.toMap()}');
                                        print('==============================');
                                        
                                        try {
                                          await DatabaseHelper.instance.insertCustomer(customer);
                                          print('Database insert successful');
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(
                                              content: Text('Registration saved!'),
                                            ),
                                          );
                                        } catch (e) {
                                          print('Database insert failed: $e');
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Error saving registration: $e'),
                                              backgroundColor: Colors.red,
                                            ),
                                          );
                                        }
                                      } else {
                                        print('=== FORM VALIDATION FAILED ===');
                                        print('Form validation errors detected');
                                        print('==============================');
                                      }
                                    },
                                    child: const Text('Submit'),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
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
