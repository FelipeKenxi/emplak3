import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../game/game_difficulty.dart';

class SolvedSolutionRecord {
  const SolvedSolutionRecord({
    required this.id,
    required this.numbers,
    required this.difficulty,
    required this.expression,
    required this.latex,
    required this.solvedAt,
  });

  final String id;
  final List<int> numbers;
  final GameDifficulty difficulty;
  final String expression;
  final String latex;
  final DateTime? solvedAt;

  factory SolvedSolutionRecord.fromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};
    final diffName = data['difficulty'] as String? ?? 'easy';
    final difficulty = GameDifficulty.values.firstWhere(
      (d) => d.name == diffName,
      orElse: () => GameDifficulty.easy,
    );

    return SolvedSolutionRecord(
      id: doc.id,
      numbers: List<int>.from(data['numbers'] ?? const <int>[]),
      difficulty: difficulty,
      expression: data['expression'] as String? ?? '',
      latex: data['latex'] as String? ?? '',
      solvedAt: (data['solvedAt'] as Timestamp?)?.toDate(),
    );
  }
}

class UserProgressData {
  const UserProgressData({required this.scores, required this.solvedKeys});

  final Map<GameDifficulty, int> scores;
  final Set<String> solvedKeys;

  factory UserProgressData.empty() => const UserProgressData(
    scores: {
      GameDifficulty.easy: 0,
      GameDifficulty.intermediate: 0,
      GameDifficulty.advanced: 0,
      GameDifficulty.hard: 0,
    },
    solvedKeys: {},
  );
}

class LeaderboardEntry {
  const LeaderboardEntry({
    required this.uid,
    required this.displayName,
    required this.score,
    required this.rank,
  });

  final String uid;
  final String displayName;
  final int score;
  final int rank;
}

class DifficultyLeaderboardData {
  const DifficultyLeaderboardData({
    required this.difficulty,
    required this.topPlayers,
    this.currentUserEntry,
  });

  final GameDifficulty difficulty;
  final List<LeaderboardEntry> topPlayers;
  final LeaderboardEntry? currentUserEntry;
}

class DailyChallengeData {
  const DailyChallengeData({
    required this.id,
    required this.numbers,
    required this.leftNumberCount,
    required this.description,
    required this.restrictions,
    this.alreadyCompleted = false,
  });

  final String id;
  final List<int> numbers;
  final int leftNumberCount;
  final String description;
  final Map<String, int> restrictions;
  final bool alreadyCompleted;

  /// O desafio diário é sempre jogado na dificuldade Fácil.
  GameDifficulty get difficulty => GameDifficulty.easy;
}

class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore, FirebaseAuth? auth})
    : _db = firestore ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  User? get currentUser => _auth.currentUser;

  /// Mantém a ordem exata da placa (ex: [0,3,5,3] -> "0-3-5-3").
  static String puzzleKey(List<int> numbers) => numbers.join('-');

  DocumentReference<Map<String, dynamic>> _userDoc(String uid) =>
      _db.collection('users').doc(uid);

  Future<UserProgressData> fetchUserProgress() async {
    final user = _auth.currentUser;
    if (user == null) return UserProgressData.empty();

    final snapshot = await _userDoc(user.uid).get();
    if (!snapshot.exists) {
      return UserProgressData.empty();
    }

    final data = snapshot.data() ?? {};
    final rawScores = Map<String, dynamic>.from(data['scores'] ?? {});
    final scores = <GameDifficulty, int>{};

    for (final diff in GameDifficulty.values) {
      scores[diff] = (rawScores[diff.name] as num?)?.toInt() ?? 0;
    }

    final solvedKeys = Set<String>.from(data['solvedKeys'] ?? const <String>[]);

    return UserProgressData(scores: scores, solvedKeys: solvedKeys);
  }

  /// Busca os 10 maiores pontuadores da dificuldade (sem jogadores com 0 pontos)
  /// e calcula a colocação do jogador logado.
  Future<DifficultyLeaderboardData> fetchLeaderboard(
    GameDifficulty difficulty,
  ) async {
    final scoreField = 'scores.${difficulty.name}';
    final querySnapshot = await _db
        .collection('users')
        .where(scoreField, isGreaterThan: 0)
        .orderBy(scoreField, descending: true)
        .limit(10)
        .get();

    final topPlayers = <LeaderboardEntry>[];
    for (final doc in querySnapshot.docs) {
      final data = doc.data();
      final rawScores = Map<String, dynamic>.from(data['scores'] ?? {});
      final score = (rawScores[difficulty.name] as num?)?.toInt() ?? 0;
      if (score <= 0) continue;

      final rawName = (data['displayName'] as String?)?.trim();
      topPlayers.add(
        LeaderboardEntry(
          uid: doc.id,
          displayName: (rawName != null && rawName.isNotEmpty)
              ? rawName
              : 'Player',
          score: score,
          rank: topPlayers.length + 1,
        ),
      );
    }

    LeaderboardEntry? currentUserEntry;
    final user = _auth.currentUser;
    if (user != null) {
      final inTop = topPlayers.where((e) => e.uid == user.uid);
      if (inTop.isNotEmpty) {
        currentUserEntry = inTop.first;
      } else {
        final userSnap = await _userDoc(user.uid).get();
        final data = userSnap.data() ?? {};
        final rawScores = Map<String, dynamic>.from(data['scores'] ?? {});
        final myScore = (rawScores[difficulty.name] as num?)?.toInt() ?? 0;

        if (myScore > 0) {
          final higherCountSnap = await _db
              .collection('users')
              .where(scoreField, isGreaterThan: myScore)
              .count()
              .get();
          final rank = (higherCountSnap.count ?? 0) + 1;

          currentUserEntry = LeaderboardEntry(
            uid: user.uid,
            displayName:
                user.displayName ?? (data['displayName'] as String?) ?? 'You',
            score: myScore,
            rank: rank,
          );
        }
      }
    }

    return DifficultyLeaderboardData(
      difficulty: difficulty,
      topPlayers: topPlayers,
      currentUserEntry: currentUserEntry,
    );
  }

  /// Carrega o desafio diário da data atual (YYYY-MM-DD) ou o fallback `current`.
  Future<DailyChallengeData?> fetchDailyChallenge() async {
    final now = DateTime.now();
    final todayId =
        '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';

    var doc = await _db.collection('daily_challenges').doc(todayId).get();
    if (!doc.exists) {
      doc = await _db.collection('daily_challenges').doc('current').get();
    }
    if (!doc.exists) return null;

    final data = doc.data()!;
    final rawNumbers = data['numeros'] ?? data['numbers'] ?? const <int>[];
    final numbers = List<int>.from(rawNumbers);
    if (numbers.isEmpty) return null;

    final leftCount =
        ((data['posicao_igual'] ?? data['leftNumberCount']) as num?)?.toInt() ??
        2;
    final description =
        (data['descricao'] ?? data['description'] ?? '') as String;

    final rawRestrictions = Map<String, dynamic>.from(
      data['restricoes'] ?? data['restrictions'] ?? const <String, dynamic>{},
    );
    final restrictions = <String, int>{
      for (final entry in rawRestrictions.entries)
        entry.key: (entry.value as num).toInt(),
    };

    var alreadyCompleted = false;
    final user = _auth.currentUser;
    if (user != null) {
      final completionDoc = await _userDoc(user.uid)
          .collection('daily_challenges')
          .doc(doc.id)
          .get();
      alreadyCompleted = completionDoc.exists;
    }

    return DailyChallengeData(
      id: doc.id,
      numbers: numbers,
      leftNumberCount: leftCount.clamp(1, numbers.length - 1),
      description: description,
      restrictions: restrictions,
      alreadyCompleted: alreadyCompleted,
    );
  }

  /// Registra a conclusão do desafio diário sem atribuir pontuação.
  Future<void> recordCompletedDailyChallenge({
    required DailyChallengeData challenge,
    required String expression,
    required String latex,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _userDoc(user.uid)
        .collection('daily_challenges')
        .doc(challenge.id)
        .set({
          'challengeId': challenge.id,
          'numbers': challenge.numbers,
          'expression': expression,
          'latex': latex,
          'completedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
  }

  Future<void> recordSolvedPuzzle({
    required List<int> numbers,
    required GameDifficulty difficulty,
    required String expression,
    required String latex,
    bool usedHint = false,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final key = puzzleKey(numbers);
    final userRef = _userDoc(user.uid);
    final solutionRef = userRef.collection('solutions').doc();

    final basePoints = switch (difficulty) {
      GameDifficulty.easy => 10,
      GameDifficulty.intermediate => 20,
      GameDifficulty.advanced => 30,
      GameDifficulty.hard => 40,
    };
    final pointsEarned = usedHint ? (basePoints ~/ 2) : basePoints;

    final batch = _db.batch();

    batch.set(userRef, {
      'displayName':
          user.displayName ?? user.email?.split('@').first ?? 'Player',
      'email': user.email,
      'updatedAt': FieldValue.serverTimestamp(),
      'scores': {difficulty.name: FieldValue.increment(pointsEarned)},
      'solvedKeys': FieldValue.arrayUnion([key]),
    }, SetOptions(merge: true));

    batch.set(solutionRef, {
      'puzzleKey': key,
      'numbers': numbers,
      'difficulty': difficulty.name,
      'expression': expression,
      'latex': latex,
      'usedHint': usedHint,
      'points': pointsEarned,
      'solvedAt': FieldValue.serverTimestamp(),
    });

    await batch.commit();
  }

  Future<List<SolvedSolutionRecord>> fetchSolvedHistory() async {
    final user = _auth.currentUser;
    if (user == null) return const [];

    final querySnapshot = await _userDoc(user.uid)
        .collection('solutions')
        .orderBy('solvedAt', descending: true)
        .get();

    return querySnapshot.docs
        .map((doc) => SolvedSolutionRecord.fromDoc(doc))
        .toList();
  }
}

final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});

final userProgressProvider = FutureProvider<UserProgressData>((ref) async {
  return ref.watch(firestoreServiceProvider).fetchUserProgress();
});
