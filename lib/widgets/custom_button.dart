import 'package:flutter/material.dart';

enum CustomButtonType { primary, outlined, google }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final CustomButtonType type;
  final bool isLoading;
  final double? width;
  final double height;
  final IconData? icon;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = CustomButtonType.primary,
    this.isLoading = false,
    this.width,
    this.height = 52.0,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onPressed != null && !isLoading;

    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: _getBoxDecoration(isEnabled),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          borderRadius: BorderRadius.circular(14.0),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Center(
              child: isLoading
                  ? SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          type == CustomButtonType.primary
                              ? Colors.white
                              : const Color(0xFF2563EB),
                        ),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (type == CustomButtonType.google) ...[
                          CustomPaint(
                            size: const Size(20, 20),
                            painter: GoogleLogoPainter(),
                          ),
                          const SizedBox(width: 12),
                        ] else if (icon != null) ...[
                          Icon(icon, color: _getTextColor(isEnabled), size: 20),
                          const SizedBox(width: 8),
                        ],
                        Text(
                          text,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16.0,
                            fontWeight: FontWeight.w600,
                            color: _getTextColor(isEnabled),
                            letterSpacing: 0.2,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _getBoxDecoration(bool isEnabled) {
    if (!isEnabled && type == CustomButtonType.primary) {
      return BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(14.0),
      );
    }

    switch (type) {
      case CustomButtonType.primary:
        return BoxDecoration(
          borderRadius: BorderRadius.circular(14.0),
          gradient: const LinearGradient(
            colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2563EB).withValues(alpha: 0.25),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        );
      case CustomButtonType.outlined:
        return BoxDecoration(
          borderRadius: BorderRadius.circular(14.0),
          border: Border.all(
            color: isEnabled ? const Color(0xFF2563EB) : Colors.grey.shade300,
            width: 1.5,
          ),
          color: Colors.transparent,
        );
      case CustomButtonType.google:
        return BoxDecoration(
          borderRadius: BorderRadius.circular(14.0),
          border: Border.all(color: const Color(0xFFE5E7EB), width: 1.0),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        );
    }
  }

  Color _getTextColor(bool isEnabled) {
    if (!isEnabled) {
      return Colors.grey.shade500;
    }
    switch (type) {
      case CustomButtonType.primary:
        return Colors.white;
      case CustomButtonType.outlined:
        return const Color(0xFF2563EB);
      case CustomButtonType.google:
        return const Color(0xFF1F2937); // Dark gray
    }
  }
}

// CustomPainter to draw Google logo without relying on asset file availability
class GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cx = w / 2;
    final double cy = h / 2;
    final double r = w / 2;

    final Paint paint = Paint()..style = PaintingStyle.fill;

    // Red sector (Top)
    paint.color = const Color(0xFFEA4335);
    final Path redPath = Path()
      ..moveTo(cx, cy)
      ..lineTo(cx + r, cy)
      ..arcTo(
        Rect.fromCircle(center: Offset(cx, cy), radius: r),
        0,
        -1.3,
        false,
      )
      ..lineTo(cx, cy)
      ..close();
    canvas.drawPath(redPath, paint);

    // Yellow sector (Left)
    paint.color = const Color(0xFFFBBC05);
    final Path yellowPath = Path()
      ..moveTo(cx, cy)
      ..arcTo(
        Rect.fromCircle(center: Offset(cx, cy), radius: r),
        -1.3,
        -1.84,
        false,
      )
      ..lineTo(cx, cy)
      ..close();
    canvas.drawPath(yellowPath, paint);

    // Green sector (Bottom)
    paint.color = const Color(0xFF34A853);
    final Path greenPath = Path()
      ..moveTo(cx, cy)
      ..arcTo(
        Rect.fromCircle(center: Offset(cx, cy), radius: r),
        1.7,
        1.44,
        false,
      )
      ..lineTo(cx, cy)
      ..close();
    canvas.drawPath(greenPath, paint);

    // Blue sector (Right/Horizontal bar)
    paint.color = const Color(0xFF4285F4);
    final Path bluePath = Path()
      ..moveTo(cx, cy)
      ..arcTo(Rect.fromCircle(center: Offset(cx, cy), radius: r), 0, 1.7, false)
      ..lineTo(cx, cy)
      ..close();
    canvas.drawPath(bluePath, paint);

    // Inner cutout
    final Paint cutoutPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), r * 0.6, cutoutPaint);

    // Draw the horizontal bar of 'G'
    final Paint blueBarPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill;
    final Rect horizontalBar = Rect.fromLTRB(
      cx,
      cy - (r * 0.2),
      cx + r,
      cy + (r * 0.2),
    );
    canvas.drawRect(horizontalBar, blueBarPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
