import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Widget to display connection ID in large, copyable format
class ConnectionIdDisplay extends StatelessWidget {
  final String connectionId;

  const ConnectionIdDisplay({
    super.key,
    required this.connectionId,
  });

  void _copyToClipboard(BuildContext context) {
    Clipboard.setData(ClipboardData(text: connectionId));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Connection ID copied to clipboard!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _copyToClipboard(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.grey[850],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.blueAccent, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              connectionId,
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
                letterSpacing: 8,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(width: 16),
            const Icon(
              Icons.copy,
              color: Colors.grey,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}
