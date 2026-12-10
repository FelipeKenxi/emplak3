import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart' show rootBundle;

import '../services/firestore_service.dart';
import 'game_difficulty.dart';

class GamePuzzle {
  GamePuzzle({
    required this.plate,
    required Iterable<int> numbers,
    required this.leftNumberCount,
    this.difficultyRank,
    this.solutionLeft = const [],
    this.solutionRight = const [],
  }) : numbers = List<int>.unmodifiable(numbers);

  final String plate;
  final List<int> numbers;
  final int leftNumberCount;
  final int? difficultyRank;
  final List<String> solutionLeft;
  final List<String> solutionRight;

  bool get hasStoredSolution =>
      solutionLeft.isNotEmpty && solutionRight.isNotEmpty;

  factory GamePuzzle.fromJson(Map<String, dynamic> json) {
    return GamePuzzle(
      plate: json['placa'] as String,
      numbers: List<int>.from(json['numeros'] as List),
      leftNumberCount: (json['posicao_igual'] as num).toInt(),
      difficultyRank: (json['dificuldade'] as num?)?.toInt(),
      solutionLeft: List<String>.from(json['lado_esquerdo'] ?? const []),
      solutionRight: List<String>.from(json['lado_direito'] ?? const []),
    );
  }
}

class PuzzleDeck {
  PuzzleDeck._({
    required this.difficulty,
    required this.selectionConfig,
    required this.currentScore,
    required Map<SolutionTier, List<GamePuzzle>> pools,
    Set<String> solvedKeys = const {},
    Random? random,
  }) : _pools = pools,
       _solvedKeys = Set<String>.from(solvedKeys),
       _random = random ?? Random();

  final GameDifficulty difficulty;
  final SolutionSelectionConfig selectionConfig;
  final int currentScore;
  final Map<SolutionTier, List<GamePuzzle>> _pools;
  final Set<String> _solvedKeys;
  final Random _random;

  static final Map<SolutionTier, List<GamePuzzle>> _cache = {};

  static Future<List<GamePuzzle>> _loadTier(SolutionTier tier) async {
    if (_cache.containsKey(tier)) return _cache[tier]!;
    final raw = await rootBundle.loadString(tier.assetPath);
    final decoded = jsonDecode(raw) as List<dynamic>;
    final list = decoded
        .map((item) => GamePuzzle.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
    _cache[tier] = list;
    return list;
  }

  static Future<PuzzleDeck> create({
    required GameDifficulty difficulty,
    required SolutionSelectionConfig selectionConfig,
    required int currentScore,
    Set<String> solvedKeys = const {},
  }) async {
    final pools = <SolutionTier, List<GamePuzzle>>{};

    if (!difficulty.supportsSolutionOverlay) {
      // Avançado e Difícil: carrega Fácil + Intermediário filtrando operadores permitidos
      final allowed = difficulty.availableOperators.toSet();
      bool isCompatible(GamePuzzle p) {
        final ops = [
          ...p.solutionLeft,
          ...p.solutionRight,
        ].where((t) => int.tryParse(t) == null);
        return ops.every(allowed.contains);
      }

      final easyList = (await _loadTier(SolutionTier.easy))
          .where(isCompatible)
          .toList();
      final interList = (await _loadTier(SolutionTier.intermediate))
          .where(isCompatible)
          .toList();

      if (easyList.isNotEmpty) pools[SolutionTier.easy] = easyList;
      if (interList.isNotEmpty) pools[SolutionTier.intermediate] = interList;
    } else if (!selectionConfig.isDynamic) {
      // Seleção Manual
      pools[selectionConfig.manualTier] = await _loadTier(
        selectionConfig.manualTier,
      );
    } else {
      // Seleção Padrão (Dinâmica)
      for (final tier in [
        SolutionTier.easy,
        SolutionTier.intermediate,
        SolutionTier.hard,
        SolutionTier.veryHard,
      ]) {
        pools[tier] = await _loadTier(tier);
      }
    }

    return PuzzleDeck._(
      difficulty: difficulty,
      selectionConfig: selectionConfig,
      currentScore: currentScore,
      pools: pools,
      solvedKeys: solvedKeys,
    );
  }

  void markSolved(List<int> numbers) {
    _solvedKeys.add(FirestoreService.puzzleKey(numbers));
  }

  /// Pesos dinâmicos baseados na pontuação acumulada no modo atual.
  Map<SolutionTier, double> _dynamicWeights() {
    if (currentScore < 100) {
      return {
        SolutionTier.easy: 0.70,
        SolutionTier.intermediate: 0.25,
        SolutionTier.hard: 0.05,
        SolutionTier.veryHard: 0.00,
      };
    } else if (currentScore < 300) {
      return {
        SolutionTier.easy: 0.40,
        SolutionTier.intermediate: 0.40,
        SolutionTier.hard: 0.15,
        SolutionTier.veryHard: 0.05,
      };
    } else if (currentScore < 600) {
      return {
        SolutionTier.easy: 0.20,
        SolutionTier.intermediate: 0.40,
        SolutionTier.hard: 0.28,
        SolutionTier.veryHard: 0.12,
      };
    } else {
      return {
        SolutionTier.easy: 0.10,
        SolutionTier.intermediate: 0.25,
        SolutionTier.hard: 0.40,
        SolutionTier.veryHard: 0.25,
      };
    }
  }

  SolutionTier _pickTier() {
    if (_pools.length == 1) return _pools.keys.first;

    if (!difficulty.supportsSolutionOverlay) {
      return _random.nextBool() && _pools.containsKey(SolutionTier.easy)
          ? SolutionTier.easy
          : _pools.keys.last;
    }

    final weights = _dynamicWeights();
    final total = _pools.keys.fold<double>(
      0.0,
      (sum, tier) => sum + (weights[tier] ?? 0.0),
    );
    var roll = _random.nextDouble() * total;
    for (final tier in _pools.keys) {
      roll -= (weights[tier] ?? 0.0);
      if (roll <= 0) return tier;
    }
    return _pools.keys.first;
  }

  GamePuzzle next() {
    final tier = _pickTier();
    final list = _pools[tier]!;

    // Tenta sortear uma placa ainda não resolvida (até 40 tentativas rápidas)
    for (var attempt = 0; attempt < 40; attempt++) {
      final candidate = list[_random.nextInt(list.length)];
      if (!_solvedKeys.contains(
        FirestoreService.puzzleKey(candidate.numbers),
      )) {
        return candidate;
      }
    }

    // Fallback: procura a primeira não resolvida ou sorteia qualquer uma
    final unsolved = list.where(
      (p) => !_solvedKeys.contains(FirestoreService.puzzleKey(p.numbers)),
    );
    if (unsolved.isNotEmpty) {
      final remaining = unsolved.toList(growable: false);
      return remaining[_random.nextInt(remaining.length)];
    }

    return list[_random.nextInt(list.length)];
  }
}
