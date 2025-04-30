// lib/widgets/feature_card.dart

import 'package:flutter/material.dart';

class FeatureCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String imageAsset;
  final Color background;
  final Color iconBackground;
  final Gradient? iconGradient; // <-- ADD THIS

  const FeatureCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    required this.background,
    required this.iconBackground,
    this.iconGradient, // <-- ADD THIS
  });

  @override
  State<FeatureCard> createState() => _FeatureCardState();
}


class _FeatureCardState extends State<FeatureCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
      lowerBound: 0.95,
      upperBound: 1.0,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(_) => _controller.reverse();
  void _onTapUp(_) => _controller.forward();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${widget.title} tapped')),
        );
      },
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _controller.forward,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          height: 140,  // Reduced height of the container
          padding: const EdgeInsets.all(10),  // Adjusted padding to balance space
          decoration: BoxDecoration(
            color: widget.background,
            borderRadius: BorderRadius.circular(16),
            /*boxShadow: [
              BoxShadow(
                color: widget.iconBackground.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],*/
          ),
          child: Stack(
            children: [
              // Top-left image
              Positioned(
                top: 0,
                left: 0,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: widget.iconGradient, // <-- Use gradient if given
                    color: widget.iconGradient == null ? widget.iconBackground : null, // fallback to color
                    /*boxShadow: widget.iconGradient == null
                        ? [
                      BoxShadow(
                        color: widget.iconBackground.withOpacity(0.6),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ]
                        : [],*/

                  ),

                  child: Image.asset(
                    widget.imageAsset,  // Display image instead of icon
                    width: 24,
                    height: 24,
                    color: Colors.white,
                  ),
                ),
              ),

              // Top-right reflection image
              Positioned(
                top: 8,
                right: 8,
                child: Image.asset(
                  widget.imageAsset,
                  width: 26,
                  height: 26,
                  color: widget.iconBackground.withOpacity(0.2),
                ),
              ),

              // Bottom-right faint image (existing)
              Positioned(
                bottom: 8,
                right: 8,
                child: Image.asset(
                  widget.imageAsset,
                  width: 28,
                  height: 28,
                  color: widget.iconBackground.withOpacity(0.2),
                ),
              ),

              // Centered Text
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.only(top: 36),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        widget.subtitle,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}