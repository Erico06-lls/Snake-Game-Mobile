import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import 'game_over_page.dart';
import '../game/difficulty.dart';
import '../game/snake_game.dart';

class SnakeGameScreen extends StatefulWidget {
  final int initialBestScore;
  final Difficulty difficulty;

  const SnakeGameScreen({
    super.key,
    this.initialBestScore = 0,
    this.difficulty = Difficulty.normal,
  });
  
  @override
  State<SnakeGameScreen> createState() => _SnakeGameScreenState();
}

class _SnakeGameScreenState extends State<SnakeGameScreen> {
  late final SnakeGame game;

  @override
  void initState() {
    super.initState();

    game = SnakeGame(
      bestScore: widget.initialBestScore,
      difficulty: widget.difficulty,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: GameWidget<SnakeGame>(
          game: game,
          overlayBuilderMap: {
            'GameOver': (context, game) {
              return GameOverPage(
                score: game.score,
                onTryAgain: game.restart,
                onMenu: () {
                  Navigator.of(context).pop(game.bestScore);
                },
              );
            },
          },
        ),
      ),
    );
  }
}
