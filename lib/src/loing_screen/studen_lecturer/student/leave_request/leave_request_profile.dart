import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import '../../../../../constants/app_color.dart';
import '../../../../../constants/string_extension.dart';
import '../../../../../widget_cus/loading_widget.dart';
import 'request_submitted.dart';

class LeaveRequestForm extends StatefulWidget {
  const LeaveRequestForm({super.key});

  @override
  State<LeaveRequestForm> createState() => _LeaveRequestFormState();
}

class _LeaveRequestFormState extends State<LeaveRequestForm> {
  final ImagePicker _picker = ImagePicker();
  File? _image;
  String selectedLeaveType = 'Sick Leave';
  final TextEditingController reasonController = TextEditingController();

  Future<void> _pickImage() async {
    try {
      final ImageSource? source = await showModalBottomSheet<ImageSource>(
        context: context,
        builder: (context) => SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(
                  Icons.camera_alt,
                  color: AppColor.backgroundColor,
                ),
                title: Text('Take a picture'.tr),
                onTap: () => Navigator.pop(context, ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(
                  Icons.photo_library,
                  color: AppColor.backgroundColor,
                ),
                title: Text('Select from album'.tr),
                onTap: () => Navigator.pop(context, ImageSource.gallery),
              ),
            ],
          ),
        ),
      );
      if (source == null) return;

      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 50,
      );

      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${"unable_to_open_camera_or_album".tr}: $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColor.black : AppColor.white,
      appBar: AppBar(
        leading: BackButton(color: Colors.white),
        backgroundColor: AppColor.backgroundColor,
        title: TextWidget(
          "Leave Request".tr,
          color: AppColor.white,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _section("student".tr),
                _buildStudentCard(
                  isDark: isDark,
                  name: "Mon Phanith",
                  skill: "Computer Science (CS Gen 21)".tr,
                  gmail: "he.wenlin@example.com",
                ),
                const SizedBox(height: 24),

                _section("leave_type".tr),
                _card(_buildDropdown(), isDark),
                const SizedBox(height: 24),

                _section("date_range".tr),
                _card(_buildDateField(), isDark),
                const SizedBox(height: 24),

                _section("reason".tr),
                const SizedBox(height: 8),
                const SizedBox(height: 8),
                _card(_buildTextArea(isDark), isDark),
                const SizedBox(height: 24),

                _section("attachments".tr),
                _card(_buildAttachment(isDark), isDark),
              ],
            ),
          ),
          _submitButton(),
        ],
      ),
    );
  }

  Widget _section(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: TextWidget(
      title,
      style: const TextStyle(
        color: AppColor.black,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  Widget _card(Widget child, bool isDark) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: isDark ? AppColor.surfaceColor : AppColor.surface,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: isDark ? AppColor.glassBorder : Colors.grey.shade300,
      ),
    ),
    child: child,
  );

  Widget _buildStudentCard({
    required bool isDark,
    required String name,
    required String skill,
    required String gmail,
  }) {
    final Color tealTheme = isDark
        ? const Color(0xFF00737E)
        : const Color(0xFF008996);
    final Color surfaceColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.4)
                : Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: isDark ? Colors.white10 : Colors.white,
              shape: BoxShape.circle,
            ),
            child: CachedNetworkImage(
              imageUrl:
                  "https://st.depositphotos.com/1597387/1984/i/450/depositphotos_19841901-stock-photo-asian-young-business-man-close.jpg",
              imageBuilder: (context, imageProvider) =>
                  CircleAvatar(radius: 38, backgroundImage: imageProvider),
              placeholder: (context, url) => const CircleAvatar(
                radius: 38,
                backgroundColor: Colors.white24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : Colors.black87,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.school_rounded, size: 14, color: tealTheme),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        skill,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isDark ? Colors.white70 : Colors.grey[700],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.alternate_email_rounded,
                      size: 14,
                      color: isDark ? Colors.white38 : Colors.grey[500],
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        gmail,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? Colors.white38 : Colors.blueGrey[400],
                          decoration: TextDecoration.underline,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown() => DropdownButtonHideUnderline(
    child: DropdownButton<String>(
      value: selectedLeaveType,
      isExpanded: true,
      icon: const Icon(
        Icons.keyboard_arrow_down,
        color: AppColor.backgroundColor,
      ),
      items: [
        'Sick Leave',
        'Casual Leave',
        'Emergency Leave',
      ].map((e) => DropdownMenuItem(value: e, child: Text(e.tr))).toList(),
      onChanged: (v) => setState(() => selectedLeaveType = v!),
    ),
  );

  Widget _buildDateField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    String displayText;

    if (_startDate != null && _endDate != null) {
      displayText =
          "${_startDate!.month}/${_startDate!.day}/${_startDate!.year} - ${_endDate!.month}/${_endDate!.day}/${_endDate!.year}";
    } else {
      displayText = "Select start and end dates".tr;
    }
    return InkWell(
      onTap: _pickDateRange,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? Colors.grey[600]! : Colors.grey.shade400,
          ),
          color: isDark ? AppColor.surfaceColor : AppColor.surface,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              displayText,
              style: TextStyle(
                color: displayText == "Select start and end dates"
                    ? Colors.grey
                    : isDark
                    ? Colors.white
                    : Colors.black,
              ),
            ),
            const Icon(
              Icons.calendar_today_outlined,
              color: AppColor.backgroundColor,
            ),
          ],
        ),
      ),
    );
  }

  DateTime? _startDate;
  DateTime? _endDate;

  Future<void> _pickDateRange() async {
    final _ = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      initialDateRange: _startDate != null && _endDate != null
          ? DateTimeRange(start: _startDate!, end: _endDate!)
          : null,
      builder: (context, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Theme(
          data: isDark ? ThemeData.dark() : ThemeData.light(),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _startDate = picked.start;
        _endDate = picked.end;
      });
    }
  }

  Widget _buildTextArea(bool isDark) => TextField(
    controller: reasonController,
    maxLines: 5,
    style: TextStyle(color: isDark ? Colors.white : Colors.black),
    decoration: InputDecoration.collapsed(
      filled: true,
      fillColor: isDark ? AppColor.surfaceColor : AppColor.surface,

      hintText: "Please provide reason".tr,
      hintStyle: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600]),
    ),
  );

  Widget _buildAttachment(bool isDark) {
    return InkWell(
      onTap: _pickImage,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? AppColor.surfaceColor : Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark
                ? Colors.white10
                : Colors.black.withValues(alpha: 0.05),
          ),
        ),
        child: Row(
          children: [
            Icon(
              _image == null
                  ? Icons.add_photo_alternate_rounded
                  : Icons.check_circle_rounded,
              color: _image == null ? AppColor.backgroundColor : Colors.green,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _image == null ? "Add Attachment".tr : "Image selected".tr,
                style: TextStyle(
                  color: isDark ? Colors.white : AppColor.primaryColor,
                  fontWeight: _image == null
                      ? FontWeight.normal
                      : FontWeight.bold,
                  fontSize: 15,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: isDark ? Colors.grey[500] : Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  Widget _submitButton() => Container(
    padding: const EdgeInsets.all(16),
    child: SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () async {
          LoadingService.show(context, message: "Submitting request...".tr);

          await Future.delayed(const Duration(seconds: 0, milliseconds: 500));

          if (!mounted) {
            LoadingService.hide();
            return;
          }

          await LoadingService.showSuccess(context);

          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const RequestSubmittedScreen()),
            );
          }
        },
        child: Text(
          "Submit Request".tr,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    ),
  );
}
