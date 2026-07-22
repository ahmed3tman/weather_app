import 'package:flutter/material.dart';
import '../../../../core/utils/responsive.dart';

/// Error view presenting diagnostic errors and offering a retry option.
class ErrorView extends StatelessWidget {
  final String errorMessage;
  final VoidCallback onRetry;

  const ErrorView({
    super.key,
    required this.errorMessage,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(context.scale(24)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: Colors.redAccent,
              size: context.scale(64),
            ),
            SizedBox(height: context.scale(16)),
            Text(
              errorMessage,
              style: TextStyle(
                fontSize: context.scale(16),
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.scale(24)),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh, color: Colors.black87),
              label: const Text(
                'Retry',
                style: TextStyle(color: Colors.black87),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: context.scale(24),
                  vertical: context.scale(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
