
import 'package:material_ui/material_ui.dart';

class MagicBackground extends StatelessWidget {
  const MagicBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Color(0xFF071525),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF071525),
            Color(0xFF0B1D30),
            Color(0xFF10283D),
            Color(0xFF071525),
          ],
          stops: [0.0, 0.35, 0.7, 1.0],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Soft teal glow - top right
          Positioned(
            top: -180,
            right: -140,
            child: Container(
              width: 450,
              height: 450,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Color(0x3335D6D0),
                    Color(0x1135D6D0),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Subtle blue glow - bottom left
          Positioned(
            bottom: -220,
            left: -160,
            child: Container(
              width: 500,
              height: 500,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Color(0x221B75A5),
                    Color(0x101B75A5),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Application content
          child,
        ],
      ),
    );
  }
}
