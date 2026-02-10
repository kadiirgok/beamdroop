import 'package:flutter/material.dart';
import '../utils/extensions.dart';

/// Widget to display transfer progress with circular indicator
class TransferProgressIndicator extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final int? bytesTransferred;
  final int? totalBytes;

  const TransferProgressIndicator({
    super.key,
    required this.progress,
    this.bytesTransferred,
    this.totalBytes,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 120,
          height: 120,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background circle
              SizedBox(
                width: 120,
                height: 120,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 12,
                  backgroundColor: Colors.grey[800],
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Colors.blueAccent,
                  ),
                ),
              ),
              // Percentage text
              Text(
                progress.toPercentageString(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Bytes transferred
        if (bytesTransferred != null && totalBytes != null)
          Text(
            '${bytesTransferred!.formatBytes()} / ${totalBytes!.formatBytes()}',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[400],
            ),
          ),
      ],
    );
  }
}
