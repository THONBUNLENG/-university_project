import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/student/wallet/wallet_screen.dart';
import 'package:school_app/widget_cus/text_widget.dart';


class PinEntryScreen extends StatefulWidget {
  const PinEntryScreen({super.key});

  @override
  State<PinEntryScreen> createState() => _PinEntryScreenState();
}

class _PinEntryScreenState extends State<PinEntryScreen> {
  static const int _pinLength = 4;
  final List<String> _entered = [];
  final String _correctPin = "1234";

  void _onKey(String key) {
    if (key == 'C') {
      setState(() => _entered.clear());
    } else if (key == 'X') {
      if (_entered.isNotEmpty) setState(() => _entered.removeLast());
    } else {
      if (_entered.length < _pinLength) {
        setState(() => _entered.add(key));
        if (_entered.length == _pinLength) {
          String inputPin = _entered.join();
          if (inputPin == _correctPin) {
            Future.delayed(Duration(milliseconds: 300), () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const WalletScreen(
                    transactionData: {
                      'ref': 'INV-2026-088',
                      'date': '09 April 2026 • 10:30 AM',
                      'amount': '653.00 USD',
                      'statusLabel': 'Success',
                      'statusColor': Color(0xFF2D9DA8),
                    },
                  ),
                ),
              ).then((_) => setState(() => _entered.clear()));
            });
          } else {
            Future.delayed(const Duration(milliseconds: 300), () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Invalid code! (Try: 1234)'),
                  backgroundColor: Colors.redAccent,
                  duration: Duration(seconds: 2),
                ),
              );
              setState(() => _entered.clear());
            });
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: '',
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              color: const Color(0xFF1A2A3A),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              color: const Color(0xFF1A2A3A),
            ),
          ),
          Container(color: Colors.black.withValues(alpha: 0.6)),
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 10,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const Spacer(),
              TextWidget(
                  'Enter your PIN',
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 8),
                TextWidget(
                  'Please enter your 4-digit code.',
                  color: Colors.white70,
                  fontSize: 14,
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_pinLength, (i) {
                    final filled = i < _entered.length;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: filled
                            ? const Color(0xFF2DBFCD)
                            : Colors.transparent,
                        border: Border.all(
                          color: filled
                              ? const Color(0xFF2DBFCD)
                              : Colors.white60,
                          width: 2,
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 50),

                // Keypad
                _buildKeypad(),
                const Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildKeypad() {
    const keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['C', '0', 'X'],
    ];
    return Column(
      children: keys.map((row) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row
                .map(
                  (key) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: _KeyButton(label: key, onTap: () => _onKey(key)),
                  ),
                )
                .toList(),
          ),
        );
      }).toList(),
    );
  }
}

class _KeyButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _KeyButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isIcon = label == 'X' || label == 'C';
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 75,
        height: 75,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.15),
          border: Border.all(color: Colors.white24),
        ),
        child: Center(
          child: isIcon
              ? Icon(
                  label == 'X' ? Icons.backspace_outlined : Icons.clear,
                  color: Colors.white,
                  size: 24,
                )
              : Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                  ),
                ),
        ),
      ),
    );
  }
}
