import 'dart:collection';
import 'dart:math' as math;
import 'dart:math' show Point;

import 'package:flutter/material.dart';

class Food {
  Point<int>? position;

  void setPosition(Point<int> newPosition) {
    position = newPosition;
  }

  void spawn({
    required int columns,
    required int rows,
    required Queue<Point<int>> snakeBody,
  }) {
    position = null;
    if (columns <= 0 || rows <= 0) return;
    if (snakeBody.length >= columns * rows) return;
    final random = math.Random();
    Point<int> newPosition;

    do {
      newPosition = Point<int>(
        random.nextInt(columns),
        random.nextInt(rows),
      );
    } while (snakeBody.contains(newPosition));

    position = newPosition;
  }

  void render(
    Canvas canvas, {
    required Rect gridRect,
    required double cellSize,
  }) {
    final foodPosition = position;

    if (foodPosition == null || cellSize <= 0) return;

    final center = Offset(
      gridRect.left + (foodPosition.x + 0.5) * cellSize,
      gridRect.top + (foodPosition.y + 0.5) * cellSize,
    );

    final radius = cellSize * 0.32;

    final applePaint = Paint()
      ..color = const Color(0xFFE53935);

    canvas.drawCircle(
      center.translate(-radius * 0.25, 0),
      radius * 0.78,
      applePaint,
    );

    canvas.drawCircle(
      center.translate(radius * 0.25, 0),
      radius * 0.78,
      applePaint,
    );

    final leafPaint = Paint()
      ..color = const Color(0xFF8BD96B);

    final leafPath = Path()
      ..moveTo(center.dx, center.dy - radius * 0.75)
      ..quadraticBezierTo(
        center.dx + radius * 0.8,
        center.dy - radius * 1.5,
        center.dx + radius * 0.9,
        center.dy - radius * 0.65,
      )
      ..quadraticBezierTo(
        center.dx + radius * 0.35,
        center.dy - radius * 0.45,
        center.dx,
        center.dy - radius * 0.75,
      );

    canvas.drawPath(leafPath, leafPaint);
  }
}