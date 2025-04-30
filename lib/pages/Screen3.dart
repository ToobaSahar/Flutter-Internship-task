import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cleaner/pages/Screen4.dart';

class EliminateDuplicatesPage extends StatelessWidget {
  const EliminateDuplicatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    double scaleW(double value) => (value / 390) * screenWidth;
    double scaleH(double value) => (value / 844) * screenHeight;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: scaleW(24),
            vertical: scaleH(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: scaleH(16)),
              Text(
                "Eliminate Duplicates",
                style: TextStyle(
                  fontSize: scaleW(22),
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: scaleH(8)),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '180%',
                      style: TextStyle(
                        color: Color(0xFF4F83E9),
                        fontSize: scaleW(17.5),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: ' duplicate content remove in\naverage',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: scaleW(13.5),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: scaleH(32)),
              Expanded( // replaces fixed height with flexible vertical spacing
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1.2, // can tweak this for wider or taller graphs
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.center,
                          children: [
                            CustomPaint(
                              size: Size(constraints.maxWidth, constraints.maxHeight),
                              painter: CurvedGraphPainter(scaleW, scaleH),
                            ),
                            Positioned(
                              left: scaleW(-6), // moved left
                              top: scaleH(-18), // moved further up
                              child: Text(
                                '180%',
                                style: TextStyle(
                                  color: Color(0xFF828282),
                                  fontSize: scaleW(14),
                                ),
                              ),
                            ),

                            Positioned(
                              left: scaleW(-8), // slightly left
                              bottom: scaleH(-25), // slightly lower
                              child: Text(
                                "Now",
                                style: TextStyle(color: Color(0xFF828282)),
                              ),
                            ),
                            Positioned(
                              right: scaleW(-2), // barely touched
                              bottom: scaleH(-25), // slightly lower
                              child: Text(
                                "Goal",
                                style: TextStyle(color: Color(0xFF4F83E9)),
                              ),
                            ),

                            Positioned(
                              right: scaleW(39),
                              bottom: scaleH(65),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: scaleW(12),
                                  vertical: scaleH(4),
                                ),
                                decoration: BoxDecoration(
                                  color: Color(0xFFDBDBDB),
                                  borderRadius: BorderRadius.circular(scaleW(20)),
                                ),
                                child: Text(
                                  "0",
                                  style: TextStyle(fontSize: scaleW(13.5)),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),

              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SaveHoursPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF4F83E9),
                  minimumSize: Size(double.infinity, scaleH(55)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(scaleW(17)),
                  ),
                ),
                child: Text(
                  "Next",
                  style: TextStyle(fontSize: scaleW(16), color: Colors.white),
                ),
              ),
              SizedBox(height: scaleH(16)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(active: false, width: screenWidth),
                  SizedBox(width: scaleW(6)),
                  _buildDot(active: true, width: screenWidth),
                  SizedBox(width: scaleW(6)),
                  _buildDot(active: false, width: screenWidth),
                ],
              ),
              SizedBox(height: scaleH(24)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot({required bool active, required double width}) {
    return Container(
      width: active ? width * 0.03 : width * 0.015,
      height: width * 0.015,
      decoration: BoxDecoration(
        color: active ? Color(0xFF4F83E9) : Color(0xFFDBDBDB),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class CurvedGraphPainter extends CustomPainter {
  final double Function(double) scaleW;
  final double Function(double) scaleH;

  CurvedGraphPainter(this.scaleW, this.scaleH);

  @override
  void paint(Canvas canvas, Size size) {
    final axisPaint = Paint()
      ..color = Color(0xFFA3A3A3)
      ..strokeWidth = 1;

    canvas.drawLine(
      Offset(0, size.height),
      Offset(size.width, size.height),
      axisPaint,
    );
    canvas.drawLine(
      Offset(0, 0),
      Offset(0, size.height),
      axisPaint,
    );

    final gridPaint = Paint()
      ..color = Color(0xFFDBDBDB)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    double stepY = size.height / 6;
    for (int i = 1; i <= 5; i++) {
      double y = stepY * i;
      _drawDashedLine(canvas, Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final fullPath = Path();
    fullPath.moveTo(0, scaleH(10));
    fullPath.cubicTo(
      size.width * 0.4, 0,
      size.width * 0.6, scaleH(220),
      size.width, size.height - scaleH(30),
    );

    final grayPaint = Paint()
      ..color = Color(0xFFDBDBDB)
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke;
    canvas.drawPath(fullPath, grayPaint);

    final metrics = fullPath.computeMetrics().first;
    double progressPercent = 0.3;
    final bluePath = metrics.extractPath(0, metrics.length * progressPercent);

    final bluePaint = Paint()
      ..color = Color(0xFF4F83E9)
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke;
    canvas.drawPath(bluePath, bluePaint);

    Tangent? blueTangent = metrics.getTangentForOffset(metrics.length * progressPercent);
    if (blueTangent != null) {
      canvas.drawCircle(blueTangent.position, scaleW(8), Paint()..color = Color(0xFF4F83E9));
    }

    Tangent? grayTangent = metrics.getTangentForOffset(metrics.length * 0.87);
    if (grayTangent != null) {
      // Outer grey stroke
      canvas.drawCircle(
        grayTangent.position,
        scaleW(8),
        Paint()
          ..color = Color(0xFFDBDBDB)
          ..strokeWidth = 2
          ..style = PaintingStyle.stroke,
      );

// Inner white fill
      canvas.drawCircle(
        grayTangent.position,
        scaleW(5),
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.fill,
      );

    }
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const double dashWidth = 5;
    const double dashSpace = 4;
    double startX = start.dx;

    while (startX < end.dx) {
      canvas.drawLine(
        Offset(startX, start.dy),
        Offset(startX + dashWidth, start.dy),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
