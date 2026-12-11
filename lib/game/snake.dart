import 'dart:collection';
import 'dart:math' show Point;

import 'package:flutter/material.dart';

class Snake {
  final Queue<Point<int>> body = Queue<Point<int>>();

  int get length => body.length;
  Point<int> direction = const Point<int>(1, 0);

  bool move({required int columns, required int rows, bool grow = false,}) {
    if (body.isEmpty) return false;
    final head = body.first;
    final nextHead = Point<int>(
      head.x + direction.x,
      head.y + direction.y,
    );
    // Collision avec les murs
    if (nextHead.x < 0 ||
        nextHead.x >= columns ||
        nextHead.y < 0 ||
        nextHead.y >= rows) {
      return false;
    }

    // Colllision avec le corps du serpent
    var index = 0;
    for (final segment in body){
      if(!grow && index == body.length - 1) {
        index++;
        continue;
      }
      if(nextHead == segment) {
        return false;
      }
      index++;
    }
    body.addFirst(nextHead);
    if (!grow) {
      body.removeLast();
    }
    return true;
  }

  bool changeDirection(Point<int> newDirection) {
    final isValid = newDirection.x.abs() + newDirection.y.abs() == 1;
    if (!isValid) return false;

    if (newDirection.x == -direction.x &&
        newDirection.y == -direction.y) {
      return false;
    }

    direction = newDirection;
    return true;
  }

  void reset(int columns, int rows) {
    direction = const Point<int>(1, 0);
    body.clear();
    if (columns < 3 || rows < 1) return;

    final headX = columns ~/ 2;
    final headY = rows ~/ 2;

    body.addFirst(Point<int>(headX, headY));
    body.addLast(Point<int>(headX - 1, headY));
    body.addLast(Point<int>(headX - 2, headY));
  }
 
  void render(
    Canvas canvas, {
    required Rect gridRect,
    required double cellSize,
  }) {
    if (body.isEmpty || cellSize <= 0) return;

    final bodyPaint = Paint()
      ..color = const Color(0xFF419B50);

    final headPaint = Paint()
      ..color = const Color(0xFF8BD96B);

    final radius = Radius.circular(cellSize * 0.22);

    var index = 0;

    for (final segment in body) {
      final cellRect = Rect.fromLTWH(
        gridRect.left + segment.x * cellSize,
        gridRect.top + segment.y * cellSize,
        cellSize,
        cellSize,
      );

      final rect = cellRect.deflate(cellSize * 0.06);

      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, radius),
        index == 0 ? headPaint : bodyPaint,
      );

      index++;
    }

    final head = body.first;

    final headCenter = Offset(
      gridRect.left + (head.x + 0.5) * cellSize,
      gridRect.top + (head.y + 0.5) * cellSize,
    );

    final eyePaint = Paint()..color = const Color(0xFF17251A);
    final eyeRadius = cellSize * 0.075;
    final eyeOffset = cellSize * 0.19;

    Offset eye1;
    Offset eye2;

    if (direction.x == 1) {
      eye1 = headCenter + Offset(eyeOffset, -eyeOffset);
      eye2 = headCenter + Offset(eyeOffset, eyeOffset);
    } else if (direction.x == -1) {
      eye1 = headCenter + Offset(-eyeOffset, -eyeOffset);
      eye2 = headCenter + Offset(-eyeOffset, eyeOffset);
    } else if (direction.y == -1) {
      eye1 = headCenter + Offset(-eyeOffset, -eyeOffset);
      eye2 = headCenter + Offset(eyeOffset, -eyeOffset);
    } else {
      eye1 = headCenter + Offset(-eyeOffset, eyeOffset);
      eye2 = headCenter + Offset(eyeOffset, eyeOffset);
    }

    canvas.drawCircle(eye1, eyeRadius, eyePaint);
    canvas.drawCircle(eye2, eyeRadius, eyePaint);
  }
}