import 'dart:math' as math;
import 'package:cat_breed/utils/theme/theme.dart';
import 'package:flutter/material.dart';


class CustomSpinner extends StatefulWidget {
  final Color spinnerColor;
  const CustomSpinner(
      {super.key, this.spinnerColor = AppTheme.blackRM});

  @override
  State<CustomSpinner> createState() => _CustomSpinnerState();
}

class _CustomSpinnerState extends State<CustomSpinner>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(); // Endless rotation
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 64, height: 64, child: _buildSpinner());
  }

  Widget _buildSpinner() {
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) {
          return _buildRotation();
        },
      ),
    );
  }

  Widget _buildRotation() {
    return Stack(
      alignment: Alignment.center,
      children: List.generate(12, (i) {
        final double angle = (i * 30) * (math.pi / 180);
        return Transform.rotate(
          angle: angle,
          child: Transform.translate(
            offset: const Offset(0, -15),
            child: Opacity(
              opacity: (1 - (_controller.value - (i / 12)) % 1).clamp(0.25, 1),
              child: Container(
                width: 4,
                height: 12,
                decoration: BoxDecoration(
                  color: widget.spinnerColor,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 3,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
