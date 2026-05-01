import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';

class InvoiceDetailScreen extends StatelessWidget {
  final Map<String, dynamic> transactionData;

  const InvoiceDetailScreen({super.key, required this.transactionData});

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    final Color tealTheme = isDark
        ? const Color(0xFF247E87)
        : const Color(0xFF2D9DA8);
    final Color scaffoldBg = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF5F7F9);
    final Color cardBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color footerBg = isDark ? const Color(0xFF1A1A1A) : Colors.white;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: tealTheme,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title:  TextWidget(
          'Invoice',
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 24.0,
              ),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: cardBg,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: isDark ? 0.3 : 0.08,
                          ),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                      border: Border.all(
                        color: isDark ? Colors.white10 : Colors.black12,
                        width: 0.5,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        'assets/images/img/img5.jpg',
                        fit: BoxFit.fitWidth,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 400,
                            color: cardBg,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.image_not_supported_outlined,
                                  size: 60,
                                  color: isDark
                                      ? Colors.white24
                                      : Colors.grey.shade300,
                                ),
                                const SizedBox(height: 16),
                                TextWidget(
                                  'Invoice preview unavailable',
                                  color: isDark ? Colors.white38 : Colors.grey,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          _buildActionButtons(isDark, tealTheme, footerBg),
        ],
      ),
    );
  }

  Widget _buildActionButtons(bool isDark, Color tealTheme, Color footerBg) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 35),
      decoration: BoxDecoration(
        color: footerBg,
        border: isDark
            ? const Border(top: BorderSide(color: Colors.white10))
            : null,
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.share_outlined, color: tealTheme),
              label: TextWidget(
                'Share',
                color: tealTheme,
                fontWeight: FontWeight.w700,
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: BorderSide(color: tealTheme, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(
                Icons.file_download_outlined,
                color: Colors.white,
              ),
              label: TextWidget(
                'Download',
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: tealTheme,
                padding: const EdgeInsets.symmetric(vertical: 14),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
