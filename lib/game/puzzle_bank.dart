import 'dart:math';

import '../services/firestore_service.dart';

class GamePuzzle {
  GamePuzzle(Iterable<int> numbers, {required this.leftNumberCount})
    : numbers = List<int>.unmodifiable(numbers);

  final List<int> numbers;
  final int leftNumberCount;
}

class PuzzleDeck {
  PuzzleDeck({Random? random, Set<String> solvedKeys = const {}})
    : _random = random ?? Random(),
      _solvedKeys = Set<String>.from(solvedKeys) {
    _refill();
  }

  final Random _random;
  final Set<String> _solvedKeys;
  List<_PuzzleTemplate> _remaining = [];

  static const List<_PuzzleTemplate> _templates = [
    // --- Originais (16) ---
    _PuzzleTemplate([6, 2, 1, 3], leftNumberCount: 2), // 6 - 2 = 1 + 3
    _PuzzleTemplate([9, 3, 4, 2], leftNumberCount: 2), // 9 - 3 = 4 + 2
    _PuzzleTemplate([8, 5, 6, 3], leftNumberCount: 2), // 8 - 5 = 6 - 3
    _PuzzleTemplate([7, 2, 4, 1], leftNumberCount: 2), // 7 - 2 = 4 + 1
    _PuzzleTemplate([8, 2, 3, 3], leftNumberCount: 2), // 8 - 2 = 3 + 3
    _PuzzleTemplate([9, 4, 6, 1], leftNumberCount: 2), // 9 - 4 = 6 - 1
    _PuzzleTemplate([7, 3, 2, 2], leftNumberCount: 2), // 7 - 3 = 2 + 2
    _PuzzleTemplate([9, 2, 5, 2], leftNumberCount: 2), // 9 - 2 = 5 + 2
    _PuzzleTemplate([
      1,
      2,
      3,
      6,
    ], leftNumberCount: 2), // 1 / 2 = 3 / 6 (fácil) ou 6 / 3 = 2 * 1
    _PuzzleTemplate([5, 2, 6, 1], leftNumberCount: 2), // 5 + 2 = 6 + 1
    _PuzzleTemplate([4, 2, 3, 1], leftNumberCount: 2), // 4 + 1 = 3 + 2
    _PuzzleTemplate([8, 4, 5, 1], leftNumberCount: 2), // 8 - 4 = 5 - 1
    _PuzzleTemplate([7, 4, 5, 2], leftNumberCount: 2), // 7 - 4 = 5 - 2
    _PuzzleTemplate([6, 3, 5, 2], leftNumberCount: 2), // 6 - 3 = 5 - 2
    _PuzzleTemplate([9, 6, 5, 2], leftNumberCount: 2), // 9 - 6 = 5 - 2
    _PuzzleTemplate([8, 3, 7, 2], leftNumberCount: 2), // 8 - 3 = 7 - 2
    // --- Apenas 1 número em um dos lados da igualdade (14) ---
    _PuzzleTemplate([9, 4, 3, 2], leftNumberCount: 1), // 9 = 4 + 3 + 2
    _PuzzleTemplate([8, 5, 2, 1], leftNumberCount: 1), // 8 = 5 + 2 + 1
    _PuzzleTemplate([7, 4, 2, 1], leftNumberCount: 1), // 7 = 4 + 2 + 1
    _PuzzleTemplate([9, 5, 3, 1], leftNumberCount: 1), // 9 = 5 + 3 + 1
    _PuzzleTemplate([6, 9, 2, 1], leftNumberCount: 1), // 6 = 9 - 2 - 1
    _PuzzleTemplate([5, 9, 3, 1], leftNumberCount: 1), // 5 = 9 - 3 - 1
    _PuzzleTemplate([4, 8, 3, 1], leftNumberCount: 1), // 4 = 8 - 3 - 1
    _PuzzleTemplate([8, 4, 2, 1], leftNumberCount: 1), // 8 = 4 * 2 * 1
    _PuzzleTemplate([6, 3, 2, 1], leftNumberCount: 1), // 6 = 3 * 2 * 1
    _PuzzleTemplate([9, 3, 3, 1], leftNumberCount: 1), // 9 = 3 * 3 * 1
    _PuzzleTemplate([8, 3, 2, 2], leftNumberCount: 1), // 8 = (3 * 2) + 2
    _PuzzleTemplate([7, 3, 2, 1], leftNumberCount: 1), // 7 = (3 * 2) + 1
    _PuzzleTemplate([9, 4, 2, 1], leftNumberCount: 1), // 9 = (4 * 2) + 1
    _PuzzleTemplate([5, 3, 2, 1], leftNumberCount: 1), // 5 = (3 * 2) - 1
    // --- Multiplicação e Divisão (14) ---
    _PuzzleTemplate([6, 2, 4, 3], leftNumberCount: 2), // 6 * 2 = 4 * 3
    _PuzzleTemplate([8, 2, 4, 4], leftNumberCount: 2), // 8 * 2 = 4 * 4
    _PuzzleTemplate([9, 2, 6, 3], leftNumberCount: 2), // 9 * 2 = 6 * 3
    _PuzzleTemplate([6, 1, 3, 2], leftNumberCount: 2), // 6 * 1 = 3 * 2
    _PuzzleTemplate([8, 1, 4, 2], leftNumberCount: 2), // 8 * 1 = 4 * 2
    _PuzzleTemplate([9, 1, 3, 3], leftNumberCount: 2), // 9 * 1 = 3 * 3
    _PuzzleTemplate([8, 4, 6, 3], leftNumberCount: 2), // 8 / 4 = 6 / 3
    _PuzzleTemplate([9, 3, 6, 2], leftNumberCount: 2), // 9 / 3 = 6 / 2
    _PuzzleTemplate([8, 2, 4, 1], leftNumberCount: 2), // 8 / 2 = 4 / 1
    _PuzzleTemplate([6, 3, 4, 2], leftNumberCount: 2), // 6 / 3 = 4 / 2
    _PuzzleTemplate(
      [6, 2, 9, 6],
      leftNumberCount: 2,
    ), // 6 / 2 = 9 / 3 (distinto: [2,3,6,9]) -> 6 - 3 = 9 / 3
    _PuzzleTemplate(
      [8, 4, 2, 2],
      leftNumberCount: 2,
    ), // 8 / 4 = 2 / 1 -> 8 / 2 = 4 / 1 (aqui: 8 / 2 = 2 + 2)
    _PuzzleTemplate([9, 3, 5, 2], leftNumberCount: 2), // 9 / 3 = 5 - 2
    _PuzzleTemplate([8, 2, 7, 3], leftNumberCount: 2), // 8 / 2 = 7 - 3
  ];

  bool get allSolved => _templates.every(
    (template) =>
        _solvedKeys.contains(FirestoreService.puzzleKey(template.numbers)),
  );

  void markSolved(List<int> numbers) {
    _solvedKeys.add(FirestoreService.puzzleKey(numbers));
    _remaining.removeWhere(
      (item) =>
          FirestoreService.puzzleKey(item.numbers) ==
          FirestoreService.puzzleKey(numbers),
    );
  }

  void _refill() {
    final unsolved = _templates
        .where(
          (template) => !_solvedKeys.contains(
            FirestoreService.puzzleKey(template.numbers),
          ),
        )
        .map((template) => template)
        .toList();

    _remaining = unsolved.isNotEmpty
        ? unsolved
        : List<_PuzzleTemplate>.from(_templates);

    _remaining.shuffle(_random);
  }

  GamePuzzle next() {
    if (_remaining.isEmpty) _refill();
    final template = _remaining.removeLast();
    return GamePuzzle(
      template.numbers,
      leftNumberCount: template.leftNumberCount,
    );
  }
}

class _PuzzleTemplate {
  const _PuzzleTemplate(this.numbers, {required this.leftNumberCount});

  final List<int> numbers;
  final int leftNumberCount;
}
