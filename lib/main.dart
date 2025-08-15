import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:flame/effects.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(GameWidget(game: CharacterSelectGame()));
}

class CharacterSelectGame extends FlameGame {
  final List<String> characters = [
    'sprites/player1.png',
    'sprites/player2.png',
    'sprites/player3.png',
    'sprites/player4.png',
  ];

  int? selectedIndex;

  @override
  Future<void> onLoad() async {
camera.viewfinder.visibleGameSize = Vector2(800, 600);
camera.viewfinder.position = Vector2(400, 300); // نص الشاشة


    add(CharacterSelection(
      characters: characters,
      onSelect: (index) {
        selectedIndex = index;
      },
    ));
  }
}

class CharacterSelection extends PositionComponent {
  final List<String> characters;
  final Function(int) onSelect;

  CharacterSelection({required this.characters, required this.onSelect});

  @override
  Future<void> onLoad() async {
    final double spacing = 150;
    for (int i = 0; i < characters.length; i++) {
      final sprite = await Sprite.load(characters[i]);
      final char = SelectableCharacter(sprite, i, onSelect)
        ..position = Vector2(100 + i * spacing, 300)
        ..size = Vector2(100, 100);
      add(char);
    }
  }
}

class SelectableCharacter extends SpriteComponent with TapCallbacks {
  final int index;
  final Function(int) onSelect;
  bool isSelected = false;

  SelectableCharacter(Sprite sprite, this.index, this.onSelect) {
    this.sprite = sprite;
  }

  @override
  void onTapDown(TapDownEvent event) {
    isSelected = true;
    onSelect(index);

    add(
      ScaleEffect.to(Vector2.all(1.2), EffectController(duration: 0.2))
        ..onComplete = () {
          add(ScaleEffect.to(Vector2.all(1.0), EffectController(duration: 0.2)));
        },
    );
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (isSelected) {
      final glowPaint = Paint()
        ..color = Colors.yellow.withOpacity(0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5;
      canvas.drawRect(size.toRect(), glowPaint);
    }
  }
}
