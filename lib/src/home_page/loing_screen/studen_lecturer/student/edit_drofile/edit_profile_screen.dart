import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // Controllers
  final _firstNameKhController = TextEditingController(text: 'វ៉ែត');
  final _lastNameKhController = TextEditingController(text: 'វិស្វករ');
  final _firstNameEnController = TextEditingController(text: 'Veth');
  final _lastNameEnController = TextEditingController(text: 'Visakor');
  final _emailController = TextEditingController(text: 'veth.visakor@student.edu.kh');
  final _phoneController = TextEditingController(text: '012 345 678');
  final _dobController = TextEditingController(text: '01-01-2003');
  final _addressController = TextEditingController(text: 'ភ្នំពេញ, កម្ពុជា');

  String _selectedGender = 'ប្រុស';
  final List<String> _genders = ['ប្រុស', 'ស្រី'];

  @override
  void dispose() {
    _firstNameKhController.dispose();
    _lastNameKhController.dispose();
    _firstNameEnController.dispose();
    _lastNameEnController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2003, 1, 1),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF1E7A6E)),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        _dobController.text =
        '${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}';
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    // TODO: Call API to save profile
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _isLoading = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('រក្សាទុករួចរាល់!'),
          backgroundColor: Color(0xFF1E7A6E),
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E7A6E),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'កែប្រែព័ត៌មាន',
          style: TextStyle(
              color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600),
        ),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : _save,
            child: const Text(
              'រក្សាទុក',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Avatar section
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 52,
                    backgroundColor: const Color(0xFFE8F7F3),
                    child: const Text(
                      'វ',
                      style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E7A6E)),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        // TODO: Pick image
                      },
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E7A6E),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(Icons.camera_alt,
                            color: Colors.white, size: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'ចុចដើម្បីផ្លាស់ប្ដូររូបភាព',
                style: TextStyle(fontSize: 11, color: Color(0xFF888888)),
              ),
            ),
            const SizedBox(height: 20),

            // ==================== Section: ព័ត៌មានជាភាសាខ្មែរ ====================
            _SectionHeader(label: 'ព័ត៌មានជាភាសាខ្មែរ'),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _InputField(
                    label: 'នាមត្រកូល',
                    controller: _lastNameKhController,
                    validator: _required,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _InputField(
                    label: 'នាម',
                    controller: _firstNameKhController,
                    validator: _required,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ==================== Section: ព័ត៌មានជាភាសាអង់គ្លេស ====================
            _SectionHeader(label: 'ព័ត៌មានជាភាសាអង់គ្លេស'),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _InputField(
                    label: 'Last Name',
                    controller: _lastNameEnController,
                    validator: _required,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _InputField(
                    label: 'First Name',
                    controller: _firstNameEnController,
                    validator: _required,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ==================== Section: ព័ត៌មានទូទៅ ====================
            _SectionHeader(label: 'ព័ត៌មានទូទៅ'),
            const SizedBox(height: 10),

            // Gender
            _FieldLabel(label: 'ភេទ'),
            const SizedBox(height: 6),
            Row(
              children: _genders.map((g) {
                final isSelected = _selectedGender == g;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedGender = g),
                    child: Container(
                      margin: EdgeInsets.only(
                          right: g == _genders.first ? 8 : 0),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF1E7A6E)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF1E7A6E)
                              : const Color(0xFFE0E0E0),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            g == 'ប្រុស' ? Icons.male : Icons.female,
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF888888),
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            g,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF444444),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 10),

            // Date of Birth
            _FieldLabel(label: 'ថ្ងៃខែឆ្នាំកំណើត'),
            const SizedBox(height: 6),
            GestureDetector(
              onTap: _pickDate,
              child: AbsorbPointer(
                child: _InputField(
                  label: '',
                  controller: _dobController,
                  suffixIcon: const Icon(Icons.calendar_today,
                      size: 16, color: Color(0xFF888888)),
                  validator: _required,
                ),
              ),
            ),
            const SizedBox(height: 10),

            // ==================== Section: ព័ត៌មានទំនាក់ទំនង ====================
            _SectionHeader(label: 'ព័ត៌មានទំនាក់ទំនង'),
            const SizedBox(height: 10),

            _InputField(
              label: 'អ៊ីមែល',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.email_outlined,
                  size: 16, color: Color(0xFF888888)),
              validator: (v) {
                if (v == null || v.isEmpty) return 'សូមបំពេញ';
                if (!v.contains('@')) return 'អ៊ីមែលមិនត្រឹមត្រូវ';
                return null;
              },
            ),
            const SizedBox(height: 10),

            _InputField(
              label: 'លេខទូរស័ព្ទ',
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              prefixIcon: const Icon(Icons.phone_outlined,
                  size: 16, color: Color(0xFF888888)),
              validator: _required,
            ),
            const SizedBox(height: 10),

            _InputField(
              label: 'អាសយដ្ឋាន',
              controller: _addressController,
              maxLines: 2,
              prefixIcon: const Icon(Icons.location_on_outlined,
                  size: 16, color: Color(0xFF888888)),
              validator: _required,
            ),
            const SizedBox(height: 10),

            // ==================== Read-only student info ====================
            _SectionHeader(label: 'ព័ត៌មានសិស្ស (មិនអាចកែ)'),
            const SizedBox(height: 10),

            _ReadOnlyField(label: 'លេខសំគាល់', value: 'STU-2024-0042'),
            const SizedBox(height: 8),
            _ReadOnlyField(label: 'ថ្នាក់', value: 'វិស្វករជំនាញ ឆ្នាំ ៣'),
            const SizedBox(height: 8),
            _ReadOnlyField(label: 'ក្រុម', value: 'ក្រុម A'),
            const SizedBox(height: 8),
            _ReadOnlyField(label: 'ជំនាញ', value: 'Software Engineering'),
            const SizedBox(height: 28),

            // Save button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E7A6E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: _isLoading
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2),
                )
                    : const Text(
                  'រក្សាទុក',
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  String? _required(String? v) {
    if (v == null || v.isEmpty) return 'សូមបំពេញ';
    return null;
  }
}

// ============================================================
// SHARED WIDGETS
// ============================================================

class _SectionHeader extends StatelessWidget {
  final String label;
  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 2),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 16,
            decoration: BoxDecoration(
              color: const Color(0xFF1E7A6E),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) => Text(
    label,
    style: const TextStyle(fontSize: 12, color: Color(0xFF555555), fontWeight: FontWeight.w500),
  );
}

class _InputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int maxLines;
  final String? Function(String?)? validator;

  const _InputField({
    required this.label,
    required this.controller,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          _FieldLabel(label: label),
          const SizedBox(height: 6),
        ],
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          validator: validator,
          style: const TextStyle(fontSize: 13, color: Color(0xFF1A1A1A)),
          decoration: InputDecoration(
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: Colors.white,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 0.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 0.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFF1E7A6E), width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFB91C1C), width: 1),
            ),
          ),
        ),
      ],
    );
  }
}

class _ReadOnlyField extends StatelessWidget {
  final String label;
  final String value;
  const _ReadOnlyField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE8E8E8), width: 0.5),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF444444)),
          ),
        ],
      ),
    );
  }
}