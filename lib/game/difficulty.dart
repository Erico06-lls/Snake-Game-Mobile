enum Difficulty {
  easy,
  normal,
  hard,
}

extension DifficultyExtension on Difficulty {
  double get moveInterval {
    switch (this) {
      case Difficulty.easy:
        return 0.25;

      case Difficulty.normal:
        return 0.18;

      case Difficulty.hard:
        return 0.12;
    }
  }

  String get label {
    switch (this) {
      case Difficulty.easy:
        return 'EASY';

      case Difficulty.normal:
        return 'NORMAL';

      case Difficulty.hard:
        return 'HARD';
    }
  }
}