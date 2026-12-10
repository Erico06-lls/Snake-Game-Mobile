import 'dart:math' as math;
import 'dart:math' show Point;

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

class GameControls extends PositionComponent with TapCallbacks {
  GameControls({
    required Vector2 size,
    required this.onDirectionChanged,
  }) : super(size: size);

  final void Function(Point<int> direction) onDirectionChanged;

  double get buttonSize {
    final availableSize = math.max(0.0,math.min(size.x, size.y) - 16,);
    return math.min(76.0, availableSize / 3.3).toDouble();
  }
  double get gap => buttonSize * 0.14;

  bool _isTouching = false;
  double _pressProgress = 0;

  final Paint _buttonPaint = Paint()
    ..color = const Color(0xFF3A5A40);
  final Paint _pressedButtonPaint = Paint()
  ..color = const Color(0xFF8BD96B);

  String? _pressedDirection;

  Rect _buttonRect(double centerX, double centerY) {
    return Rect.fromCenter(
      center: Offset(centerX, centerY),
      width: buttonSize,
      height: buttonSize,
    );
  }
  Rect _touchRect(double centerX, double centerY) {
    return _buttonRect(centerX, centerY).inflate(12);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final centerX = size.x / 2;
    final centerY = size.y / 2;
    final offset = buttonSize + gap;

    _drawButton(canvas, centerX, centerY - offset, 'up');
    _drawButton(canvas, centerX - offset, centerY, 'left');
    _drawButton(canvas, centerX + offset, centerY, 'right');
    _drawButton(canvas, centerX, centerY + offset, 'down');
  }

  void _drawArrow(
    Canvas canvas,
    double centerX,
    double centerY,
    String direction,
  ) {
    final path = Path();

    switch (direction) {
      case 'up':
        path
          ..moveTo(0, 11)
          ..lineTo(0, -11)
          ..moveTo(-9, -2)
          ..lineTo(0, -11)
          ..lineTo(9, -2);
        break;
      case 'down':
        path
          ..moveTo(0, -11)
          ..lineTo(0, 11)
          ..moveTo(-9, 2)
          ..lineTo(0, 11)
          ..lineTo(9, 2);
        break;
      case 'left':
        path
          ..moveTo(11, 0)
          ..lineTo(-11, 0)
          ..moveTo(-2, -9)
          ..lineTo(-11, 0)
          ..lineTo(-2, 9);
        break;
      case 'right':
        path
          ..moveTo(-11, 0)
          ..lineTo(11, 0)
          ..moveTo(2, -9)
          ..lineTo(11, 0)
          ..lineTo(2, 9);
        break;
    }

    final arrowPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    
    canvas.save();
    canvas.translate(centerX, centerY);
    canvas.drawPath(path, arrowPaint);
    canvas.restore();
  }

  void _drawButton(
    Canvas canvas,
    double centerX,
    double centerY,
    String direction,
  ) {
    final rect = _buttonRect(centerX, centerY);
    final isPressed = _pressedDirection == direction;
    final progress = isPressed ? _pressProgress : 0.0;

    final animatedRect = rect.deflate(4 * progress);
    final radius = const Radius.circular(18);

    // Ombre du bouton
    if (progress < 0.9) {
      final shadowRect = animatedRect.shift(
        Offset(0, 3 * (1 - progress)),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(shadowRect, radius),
        Paint()
          ..color = Colors.black.withValues(
            alpha: 0.35 * (1 - progress),
          ),
      );
    }

    // Couleur du bouton
    final buttonColor = Color.lerp(
      _buttonPaint.color,
      _pressedButtonPaint.color,
      progress,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(animatedRect, radius),
      Paint()..color = buttonColor!,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(animatedRect, radius),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.12)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
    _drawArrow(canvas, centerX, centerY, direction);
  }

  @override
  void onTapDown(TapDownEvent event) {
    final local = event.localPosition;
    final point = Offset(local.x, local.y);

    final centerX = size.x / 2;
    final centerY = size.y / 2;
    final offset = buttonSize + gap;

    String? direction;
    Point<int>? movement;

    if (_touchRect(centerX, centerY - offset).contains(point)) {
      direction = 'up';
      movement = const Point<int>(0, -1);
    } else if (_touchRect(centerX - offset, centerY).contains(point)) {
      direction = 'left';
      movement = const Point<int>(-1, 0);
    } else if (_touchRect(centerX + offset, centerY).contains(point)) {
      direction = 'right';
      movement = const Point<int>(1, 0);
    } else if (_touchRect(centerX, centerY + offset).contains(point)) {
      direction = 'down';
      movement = const Point<int>(0, 1);
    }

    if (movement != null) {
      _isTouching = true;
      _pressedDirection = direction;
      onDirectionChanged(movement);
    }
  }

  @override
  void onTapUp(TapUpEvent event) {
    _isTouching = false;
  }

  @override
  void update(double dt){
    super.update(dt);

    final target = _isTouching ? 1.0 : 0.0;

    _pressProgress += (target - _pressProgress) * (dt * 16).clamp(0.0, 1.0);

    if(!_isTouching && _pressProgress < 0.01){
      _pressProgress = 0;
      _pressedDirection = null;
    }
  }

  @override
  void onTapCancel(TapCancelEvent event) {
    _isTouching = false;
  }
}