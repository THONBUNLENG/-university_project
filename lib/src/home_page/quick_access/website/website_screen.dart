import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../constants/app_color.dart';
import '../../../../constants/string_extension.dart';
import '../../../../widget_cus/text_widget.dart';

class WebViewScreen extends StatefulWidget {
  final String url;

  const WebViewScreen({super.key, required this.url});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController controller;
  double loadingProgress = 0;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (mounted) {
              setState(() => loadingProgress = progress / 100);
            }
          },
          onPageStarted: (url) {
            if (mounted) {
              setState(() => loadingProgress = 0);
            }
          },
          onPageFinished: (url) {
            if (mounted) {
              setState(() => loadingProgress = 1.0);
            }
          },
          onNavigationRequest: (NavigationRequest request) {
            if (!request.url.startsWith('http')) {
              _handleExternalResource(request.url);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url.trim()));
  }

  Future<void> _handleExternalResource(String url) async {
    try {
      final Uri uri = Uri.parse(url);
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not launch $url: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (await controller.canGoBack()) {
          controller.goBack();
        } else {
          if (context.mounted) Navigator.pop(context);
        }
      },
      child: Scaffold(
        backgroundColor: isDark ? AppColor.backgroundColor : Colors.white,
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(gradient: BrandGradient.luxury),
          ),
          toolbarHeight: 85,
          elevation: 0,
          centerTitle: true,
          leadingWidth: 40,
          leading: BackButton(
            color: AppColor.lightGold,
            onPressed: () => Navigator.pop(context),
          ),
          title: _buildAppTitle(),
          actions: [
            _buildActionButton(
              icon: Icons.share_outlined,
              onPressed: () => SharePlus.instance.share(
                ShareParams(
                  text: ('BELTEI INTERNATIONAL UNIVERSITY: ${widget.url}'),
                ),
              ),
            ),
            _buildActionButton(
              icon: Icons.open_in_browser_rounded,
              onPressed: () => launchUrl(
                Uri.parse(widget.url),
                mode: LaunchMode.externalApplication,
              ),
            ),
            _buildMoreMenu(),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              if (loadingProgress < 1.0)
                LinearProgressIndicator(
                  value: loadingProgress,
                  backgroundColor: AppColor.accentGold.withValues(alpha: 0.1),
                  color: AppColor.accentGold,
                  minHeight: 2.5,
                ),
              Expanded(child: WebViewWidget(controller: controller)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppTitle() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextWidget(
              'សាកលវិទ្យាល័យ ប៊ែលធី អន្ដរជាតិ',
              fontSize: 15,
              color: AppColor.lightGold,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 1),
            TextWidget(
              'BELTEI INTERNATIONAL UNIVERSITY',
              fontSize: 9,
              fontWeight: FontWeight.w900,
              color: AppColor.lightGold.withValues(alpha: 0.9),
              letterSpacing: 1.0,
            ),
            const SizedBox(height: 1),
            TextWidget(
              '贝     尔     泰     国     际     大     学',
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: AppColor.lightGold.withValues(alpha: 0.9),
              letterSpacing: 1.5,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 35),
      icon: Icon(icon, color: AppColor.lightGold, size: 19),
      onPressed: onPressed,
    );
  }

  Widget _buildMoreMenu() {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert, color: AppColor.lightGold, size: 20),
      offset: const Offset(0, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      onSelected: (value) async {
        if (value == 'refresh') {
          controller.reload();
        } else if (value == 'copy') {
          final String? currentUrl = await controller.currentUrl();
          if (currentUrl != null) {
            await Clipboard.setData(ClipboardData(text: currentUrl));
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Link copied to clipboard".tr),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: AppColor.primaryColor,
                ),
              );
            }
          }
        }
      },
      itemBuilder: (context) => [
        _buildPopupItem('refresh', Icons.refresh, 'Refresh'),
        _buildPopupItem('copy', Icons.copy, 'Copy Link'),
      ],
    );
  }

  PopupMenuItem<String> _buildPopupItem(
    String value,
    IconData icon,
    String text,
  ) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColor.primaryColor),
          const SizedBox(width: 12),
          TextWidget(text.tr, fontSize: 13),
        ],
      ),
    );
  }
}
