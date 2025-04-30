import 'package:flutter/material.dart';
import 'dart:math';

typedef InputCompleteCallback = void Function(List<int> input);

class CustomPatternLock extends StatefulWidget {
  final Color selectedColor;
  final Color notSelectedColor;
  final bool showInput;
  final bool fillPoints;
  final int dimension;
  final double relativePadding;
  final double pointRadius;
  final double lineWidth;
  final InputCompleteCallback onInputComplete;

  const CustomPatternLock({
    Key? key,
    required this.selectedColor,
    required this.notSelectedColor,
    required this.onInputComplete,
    this.showInput = true,
    this.fillPoints = false,
    this.dimension = 3,
    this.relativePadding = 0.5,
    this.pointRadius = 12.0,
    this.lineWidth = 8.0,
  }) : super(key: key);

  @override
  State<CustomPatternLock> createState() => _CustomPatternLockState();
}

class _CustomPatternLockState extends State<CustomPatternLock> with SingleTickerProviderStateMixin {
  List<int> _input = [];
  List<Offset> _points = [];
  Offset? _currentPoint;
  List<_FadingLine> _fadingLines = [];

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..addListener(() {
      setState(() {
        _fadingLines.removeWhere((line) => line.opacity <= 0);
        for (var line in _fadingLines) {
          line.opacity -= 0.02; // 🧠 decrease opacity per tick
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _initPoints();
  }

  void _initPoints() {
    _points.clear();
    final spacing = (1 - widget.relativePadding) / (widget.dimension - 1);

    for (int y = 0; y < widget.dimension; y++) {
      for (int x = 0; x < widget.dimension; x++) {
        _points.add(Offset(
          (widget.relativePadding / 2) + (spacing * x),
          (widget.relativePadding / 2) + (spacing * y),
        ));
      }
    }
  }

  void _handlePanStart(DragStartDetails details, Size size) {
    setState(() {
      _input.clear();
      _currentPoint = details.localPosition;
      _checkInput(details.localPosition, size);
    });
  }

  void _handlePanUpdate(DragUpdateDetails details, Size size) {
    setState(() {
      _currentPoint = details.localPosition;
      _checkInput(details.localPosition, size);
    });
  }

  void _handlePanEnd(DragEndDetails details) {
    widget.onInputComplete(_input);

    if (_input.length > 1) {
      for (int i = 0; i < _input.length - 1; i++) {
        _fadingLines.add(
          _FadingLine(
            start: _points[_input[i]],
            end: _points[_input[i + 1]],
          ),
        );
      }
    }

    _controller.repeat();

    setState(() {
      _input.clear();
      _currentPoint = null;
    });
  }

  void _checkInput(Offset localPosition, Size size) {
    for (int i = 0; i < _points.length; i++) {
      final point = Offset(
        _points[i].dx * size.width,
        _points[i].dy * size.height,
      );
      if (_input.contains(i)) continue;

      if ((localPosition - point).distance <= widget.pointRadius * 2) {
        _input.add(i);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        return GestureDetector(
          onPanStart: (details) => _handlePanStart(details, size),
          onPanUpdate: (details) => _handlePanUpdate(details, size),
          onPanEnd: _handlePanEnd,
          child: CustomPaint(
            size: size,
            painter: _PatternLockPainter(
              points: _points,
              input: _input,
              currentPoint: _currentPoint,
              selectedColor: widget.selectedColor,
              notSelectedColor: widget.notSelectedColor,
              showInput: widget.showInput,
              fillPoints: widget.fillPoints,
              pointRadius: widget.pointRadius,
              lineWidth: widget.lineWidth,
              fadingLines: _fadingLines,
            ),
          ),
        );
      },
    );
  }
}

class _FadingLine {
  Offset start;
  Offset end;
  double opacity;

  _FadingLine({
    required this.start,
    required this.end,
    this.opacity = 1.0,
  });
}

class _PatternLockPainter extends CustomPainter {
  final List<Offset> points;
  final List<int> input;
  final Offset? currentPoint;
  final Color selectedColor;
  final Color notSelectedColor;
  final bool showInput;
  final bool fillPoints;
  final double pointRadius;
  final double lineWidth;
  final List<_FadingLine> fadingLines;

  _PatternLockPainter({
    required this.points,
    required this.input,
    required this.currentPoint,
    required this.selectedColor,
    required this.notSelectedColor,
    required this.showInput,
    required this.fillPoints,
    required this.pointRadius,
    required this.lineWidth,
    required this.fadingLines,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paintFill = Paint()
      ..color = selectedColor
      ..style = PaintingStyle.fill;

    final paintNotSelected = Paint()
      ..color = notSelectedColor
      ..style = fillPoints ? PaintingStyle.fill : PaintingStyle.stroke
      ..strokeWidth = 2.0;

    for (var i = 0; i < points.length; i++) {
      final point = Offset(points[i].dx * size.width, points[i].dy * size.height);
      canvas.drawCircle(point, pointRadius, input.contains(i) ? paintFill : paintNotSelected);
    }

    if (input.isNotEmpty && showInput) {
      final paintLine = Paint()
        ..color = selectedColor
        ..strokeWidth = lineWidth
        ..strokeCap = StrokeCap.round;

      for (int i = 0; i < input.length - 1; i++) {
        final p1 = Offset(points[input[i]].dx * size.width, points[input[i]].dy * size.height);
        final p2 = Offset(points[input[i + 1]].dx * size.width, points[input[i + 1]].dy * size.height);
        canvas.drawLine(p1, p2, paintLine);
      }

      if (currentPoint != null) {
        final p1 = Offset(points[input.last].dx * size.width, points[input.last].dy * size.height);
        canvas.drawLine(p1, currentPoint!, paintLine);
      }
    }

    // Draw fading lines
    for (var line in fadingLines) {
      final fadePaint = Paint()
        ..color = selectedColor.withOpacity(line.opacity)
        ..strokeWidth = lineWidth
        ..strokeCap = StrokeCap.round;

      final p1 = Offset(line.start.dx * size.width, line.start.dy * size.height);
      final p2 = Offset(line.end.dx * size.width, line.end.dy * size.height);

      canvas.drawLine(p1, p2, fadePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
