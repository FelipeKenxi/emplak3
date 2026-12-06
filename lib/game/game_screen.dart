import 'dart:async';
import 'dart:math' as math;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../services/firestore_service.dart';
import '../settings/settings_screen.dart';
import 'equation_engine.dart';
import 'game_difficulty.dart';
import 'game_navigation_bar.dart';
import 'puzzle_bank.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key, required this.difficulty});

  final GameDifficulty difficulty;

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen>
    with TickerProviderStateMixin {
  late PuzzleDeck _deck;
  late Future<void> _initFuture;
  final List<_PlacedToken> _leftTokens = [];
  final List<_PlacedToken> _rightTokens = [];
  final List<_OperatorPlacement> _operatorHistory = [];

  late GamePuzzle _puzzle;
  Timer? _autoAdvanceTimer;
  Timer? _verifyCooldownTimer;
  GameDifficulty get _difficulty => widget.difficulty;
  String? _feedback;
  bool _feedbackIsSuccess = false;
  bool? _lastVerifyWasCorrect;
  bool _isVerifyCoolingDown = false;
  bool _isTransitioningPuzzle = false;

  late final AnimationController _fadeInController;
  late final AnimationController _fadeOutController;

  AppLocalizations get _l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();

    _fadeInController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeOutController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
      value: 1.0,
    );

    _initFuture = _initializeDeck();
  }

  Future<void> _initializeDeck() async {
    try {
      final progress = await ref
          .read(firestoreServiceProvider)
          .fetchUserProgress();
      _deck = PuzzleDeck(solvedKeys: progress.solvedKeys);
    } catch (_) {
      _deck = PuzzleDeck();
    }
    _puzzle = _deck.next();
    _initializeNumbers();
    if (mounted) {
      _fadeInController.forward(from: 0.0);
      await _checkFirstTimeHelp();
    }
  }

  Future<void> _checkFirstTimeHelp() async {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? 'guest';
    final prefs = await SharedPreferences.getInstance();
    final key = 'emplake_seen_game_help_$uid';
    final hasSeenHelp = prefs.getBool(key) ?? false;

    if (!hasSeenHelp && mounted) {
      await prefs.setBool(key, true);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _showHelpDialog();
        }
      });
    }
  }

  String _expressionFor(List<_PlacedToken> tokens) {
    final expression = StringBuffer();
    for (var index = 0; index < tokens.length; index++) {
      final token = tokens[index];
      if (index > 0 && token.isNumber && tokens[index - 1].isNumber) {
        expression.write(' ');
      }
      expression.write(token.text);
    }

    return expression.toString();
  }

  String get _leftExpression => _expressionFor(_leftTokens);
  String get _rightExpression => _expressionFor(_rightTokens);

  void _initializeNumbers() {
    _leftTokens
      ..clear()
      ..addAll(
        _puzzle.numbers
            .take(_puzzle.leftNumberCount)
            .map((number) => _PlacedToken(number.toString(), isNumber: true)),
      );
    _rightTokens
      ..clear()
      ..addAll(
        _puzzle.numbers
            .skip(_puzzle.leftNumberCount)
            .map((number) => _PlacedToken(number.toString(), isNumber: true)),
      );
    _operatorHistory.clear();
  }

  void _insertOperator(
    String operator, {
    required bool isLeft,
    required int index,
  }) {
    if (_isTransitioningPuzzle) return;
    _cancelAutoAdvance();
    final token = _PlacedToken(operator);
    setState(() {
      final tokens = isLeft ? _leftTokens : _rightTokens;
      tokens.insert(index.clamp(0, tokens.length), token);
      _operatorHistory.add(_OperatorPlacement(token, isLeft: isLeft));
      _feedback = null;
      _feedbackIsSuccess = false;
    });
  }

  void _removeLastToken() {
    if (_isTransitioningPuzzle || _operatorHistory.isEmpty) return;
    _cancelAutoAdvance();
    setState(() {
      final placement = _operatorHistory.removeLast();
      (placement.isLeft ? _leftTokens : _rightTokens).remove(placement.token);
      _feedback = null;
      _feedbackIsSuccess = false;
    });
  }

  void _clearExpressions() {
    _initializeNumbers();
    _feedback = null;
    _feedbackIsSuccess = false;
    _lastVerifyWasCorrect = null;
  }

  Future<void> _nextPuzzleAnimated() async {
    if (_isTransitioningPuzzle) return;
    _cancelAutoAdvance();

    setState(() {
      _isTransitioningPuzzle = true;
    });

    await _fadeOutController.reverse();

    if (!mounted) return;

    _fadeInController.value = 0.0;
    setState(() {
      _puzzle = _deck.next();
      _clearExpressions();
      _isTransitioningPuzzle = false;
    });

    _fadeOutController.value = 1.0;
    await _fadeInController.forward(from: 0.0);
  }

  void _verify() {
    if (_isTransitioningPuzzle || _isVerifyCoolingDown) return;
    _cancelAutoAdvance();
    final result = EquationEngine.validate(
      left: _leftExpression,
      right: _rightExpression,
      puzzleNumbers: _puzzle.numbers,
      difficulty: _difficulty,
      l10n: _l10n,
    );

    setState(() {
      _feedback = result.message;
      _feedbackIsSuccess = result.isCorrect;
      _lastVerifyWasCorrect = result.isCorrect;
      _isVerifyCoolingDown = true;
    });
    _verifyCooldownTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() {
        _isVerifyCoolingDown = false;
        _lastVerifyWasCorrect = null;
      });
    });
    if (result.isCorrect) {
      final verifiedPuzzle = _puzzle;
      _deck.markSolved(verifiedPuzzle.numbers);

      ref
          .read(firestoreServiceProvider)
          .recordSolvedPuzzle(
            numbers: verifiedPuzzle.numbers,
            difficulty: _difficulty,
            expression: '$_leftExpression = $_rightExpression',
            latex:
                result.latex ??
                _latexPreview ??
                '$_leftExpression = $_rightExpression',
          )
          .catchError((_) {
            if (!mounted) return;
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(_l10n.saveSolutionError)));
          });

      _autoAdvanceTimer = Timer(const Duration(milliseconds: 2800), () {
        if (mounted &&
            identical(_puzzle, verifiedPuzzle) &&
            _feedbackIsSuccess) {
          _nextPuzzleAnimated();
        }
      });
    }
  }

  void _cancelAutoAdvance() {
    _autoAdvanceTimer?.cancel();
    _autoAdvanceTimer = null;
  }

  @override
  void dispose() {
    _cancelAutoAdvance();
    _verifyCooldownTimer?.cancel();
    _fadeInController.dispose();
    _fadeOutController.dispose();
    super.dispose();
  }

  void _showHelpDialog() {
    final l10n = _l10n;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.howToPlay),
        content: SingleChildScrollView(child: Text(l10n.gameHelpText)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.understood),
          ),
        ],
      ),
    );
  }

  String _operatorLabel(String operator) => switch (operator) {
    '*' => '×',
    '/' => '÷',
    '**' => 'xʸ',
    '|' => '|  |',
    '⌊' => '⌊',
    '⌋' => '⌋',
    '⌈' => '⌈',
    '⌉' => '⌉',
    _ => operator,
  };

  String _draftLatex(List<_PlacedToken> tokens) {
    if (tokens.isEmpty) return r'\square';

    final latex = StringBuffer();
    var moduleIsOpen = false;
    for (var index = 0; index < tokens.length; index++) {
      final token = tokens[index].text;
      switch (token) {
        case '√':
        case '∛':
          final isCubeRoot = token == '∛';
          final nextToken = index + 1 < tokens.length
              ? tokens[index + 1].text
              : r'\square';
          latex.write(isCubeRoot ? r'\sqrt[3]{' : r'\sqrt{');
          latex.write(nextToken);
          latex.write('}');
          if (index + 1 < tokens.length) index++;
          break;
        case '**':
          final nextToken = index + 1 < tokens.length
              ? tokens[index + 1].text
              : r'\square';
          latex.write('^{$nextToken}');
          if (index + 1 < tokens.length) index++;
          break;
        case '*':
          latex.write(r'\times ');
          break;
        case '/':
          latex.write('/ ');
          break;
        case '|':
          if (moduleIsOpen) {
            latex.write(r'\right|');
          } else {
            latex.write(r'\left|');
          }
          moduleIsOpen = !moduleIsOpen;
          break;
        case '⌊':
          latex.write(r'\lfloor ');
          break;
        case '⌋':
          latex.write(r'\rfloor ');
          break;
        case '⌈':
          latex.write(r'\lceil ');
          break;
        case '⌉':
          latex.write(r'\rceil ');
          break;
        default:
          latex.write(token);
          latex.write(' ');
      }
    }

    if (moduleIsOpen) latex.write(r'\right.');
    return latex.toString();
  }

  String? get _latexPreview {
    if (_operatorHistory.isEmpty) return null;
    return EquationEngine.tryBuildLatex(
          _leftExpression,
          _rightExpression,
          l10n: _l10n,
        ) ??
        '${_draftLatex(_leftTokens)} = ${_draftLatex(_rightTokens)}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = _l10n;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.backToDifficulties,
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/difficulty');
            }
          },
        ),
        title: Text('${l10n.appTitle} • ${_difficulty.localizedLabel(l10n)}'),
        actions: [
          IconButton(
            tooltip: l10n.profileAndHistory,
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () => context.push('/profile'),
          ),
        ],
      ),
      body: FutureBuilder<void>(
        future: _initFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: LoadingAnimationWidget.inkDrop(
                color: colors.primary,
                size: 46,
              ),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final isCompactWidth = constraints.maxWidth < 600;
              final maxContentWidth = constraints.maxWidth > 900
                  ? 840.0
                  : 680.0;

              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxContentWidth),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // METADE SUPERIOR: Quadro + Botões (embaixo no celular, ao lado no desktop)
                        Expanded(
                          flex: isCompactWidth ? 54 : 52,
                          child: isCompactWidth
                              ? Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Expanded(
                                      child: FadeTransition(
                                        opacity: _fadeOutController,
                                        child: FadeTransition(
                                          opacity: _fadeInController,
                                          child: _buildFormulaBoard(
                                            colors,
                                            isCompact: true,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    SizedBox(
                                      height: 52,
                                      child: _buildEquationActions(
                                        colors, true
                                      ),
                                    ),
                                  ],
                                )
                              : Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Expanded(
                                      child: FadeTransition(
                                        opacity: _fadeOutController,
                                        child: FadeTransition(
                                          opacity: _fadeInController,
                                          child: _buildFormulaBoard(
                                            colors,
                                            isCompact: false,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    SizedBox(
                                      width: 84,
                                      child: _buildEquationActions(
                                        colors, false
                                      ),
                                    ),
                                  ],
                                ),
                        ),

                        const SizedBox(height: 10),

                        // METADE INFERIOR: Paleta de Operadores
                        Expanded(
                          flex: isCompactWidth ? 46 : 48,
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: _buildOperatorPalette(colors),
                              ),
                              if (_feedback != null)
                                Positioned(
                                  left: 8,
                                  right: 8,
                                  bottom: 8,
                                  child: _buildFeedbackBanner(colors),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: GameNavigationBar(
        onHelp: _showHelpDialog,
        onSettings: () => showSettingsOverlay(context),
      ),
    );
  }

  Widget _buildFeedbackBanner(ColorScheme colors) {
    return Material(
      elevation: 3,
      borderRadius: BorderRadius.circular(12),
      color: _feedbackIsSuccess
          ? colors.primaryContainer
          : colors.errorContainer,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => setState(() => _feedback = null),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              Icon(
                _feedbackIsSuccess ? Icons.check_circle : Icons.info_outline,
                size: 20,
                color: _feedbackIsSuccess
                    ? colors.onPrimaryContainer
                    : colors.onErrorContainer,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _feedback!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: _feedbackIsSuccess
                        ? colors.onPrimaryContainer
                        : colors.onErrorContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                Icons.close_rounded,
                size: 18,
                color: _feedbackIsSuccess
                    ? colors.onPrimaryContainer
                    : colors.onErrorContainer,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEquationActions(ColorScheme colors, bool isHorizontal) {
    final tiles = [
      Expanded(
        flex: isHorizontal ? 3 : 1,
        child: _buildActionTile(
          tooltip: _l10n.verifyEquation,
          icon: Icons.check_rounded,
          label: _l10n.verifyEquation,
          isPrimary: true,
          isHorizontal: isHorizontal,
          key: const ValueKey('verify-equation-button'),
          colors: colors,
          onPressed: (_isTransitioningPuzzle || _isVerifyCoolingDown)
              ? null
              : _verify,
        ),
      ),
      SizedBox(width: isHorizontal ? 6 : 0, height: isHorizontal ? 0 : 6),
      Expanded(
        flex: isHorizontal ? 2 : 1,
        child: _buildActionTile(
          tooltip: _l10n.undoLast,
          icon: Icons.undo_rounded,
          label: _l10n.undoLast,
          isHorizontal: isHorizontal,
          colors: colors,
          onPressed: (_isTransitioningPuzzle || _operatorHistory.isEmpty)
              ? null
              : _removeLastToken,
        ),
      ),
      SizedBox(width: isHorizontal ? 6 : 0, height: isHorizontal ? 0 : 6),
      Expanded(
        flex: isHorizontal ? 2 : 1,
        child: _buildActionTile(
          tooltip: _l10n.skipPuzzle,
          icon: Icons.skip_next_rounded,
          label: _l10n.skipPuzzle,
          isHorizontal: isHorizontal,
          colors: colors,
          onPressed: _isTransitioningPuzzle ? null : _nextPuzzleAnimated,
        ),
      ),
    ];

    return isHorizontal
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: tiles,
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: tiles,
          );
  }

  Widget _buildActionTile({
    required String tooltip,
    required IconData icon,
    required String label,
    required ColorScheme colors,
    required VoidCallback? onPressed,
    bool isPrimary = false,
    bool isHorizontal = false,
    Key? key,
  }) {
    final feedbackColor = _lastVerifyWasCorrect == null
        ? null
        : _lastVerifyWasCorrect!
        ? Colors.green
        : colors.error;
    final backgroundColor = isPrimary
        ? feedbackColor ?? colors.primary
        : colors.secondaryContainer;
    final foregroundColor = isPrimary
        ? feedbackColor == null
              ? colors.onPrimary
              : _lastVerifyWasCorrect!
              ? Colors.white
              : colors.onError
        : colors.onSecondaryContainer;

    return Tooltip(
      message: tooltip,
      child: FilledButton(
        key: key,
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          disabledBackgroundColor: isPrimary && _isVerifyCoolingDown
              ? backgroundColor
              : null,
          disabledForegroundColor: isPrimary && _isVerifyCoolingDown
              ? foregroundColor
              : null,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: isHorizontal
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 20),
                    const SizedBox(width: 4),
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 22),
                    const SizedBox(height: 2),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildFormulaBoard(ColorScheme colors, {required bool isCompact}) {
    final leftWeight = math.max(2, _leftTokens.length + 1);
    final rightWeight = math.max(2, _rightTokens.length + 1);

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.outlineVariant, width: 1.5),
      ),
      child: Padding(
        padding: EdgeInsets.all(isCompact ? 8 : 10),
        child: Column(
          children: [
            // Linha superior: [ Lado Esquerdo ] = [ Lado Direito ]
            Expanded(
              flex: 3,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: leftWeight,
                    child: _expressionSide(_leftTokens, isLeft: true),
                  ),
                  Container(
                    key: const ValueKey('fixed-equation-equals'),
                    padding: EdgeInsets.symmetric(
                      horizontal: isCompact ? 4 : 6,
                    ),
                    alignment: Alignment.center,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '=',
                        style: TextStyle(
                          fontSize: isCompact ? 24 : 30,
                          fontWeight: FontWeight.w900,
                          color: colors.primary,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: rightWeight,
                    child: _expressionSide(_rightTokens, isLeft: false),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Linha inferior centralizada dentro do quadro: Caixa LATEX
            Expanded(
              flex: 1,
              child: FractionallySizedBox(
                widthFactor: isCompact ? 0.94 : 0.85,
                child: _buildFormulaPreview(colors),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormulaPreview(ColorScheme colors) {
    return Container(
      key: const ValueKey('equation-latex-preview'),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: _latexPreview == null
              ? Text(
                  _l10n.latexRepresentation,
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 15,
                  ),
                )
              : Math.tex(
                  _latexPreview!,
                  mathStyle: MathStyle.display,
                  textStyle: const TextStyle(fontSize: 22),
                  onErrorFallback: (error) => Text(
                    _l10n.enterMathExpression,
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _expressionSide(List<_PlacedToken> tokens, {required bool isLeft}) {
    final colors = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant, width: 1.5),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final slotCount = tokens.length + 1;
          final availableW = constraints.maxWidth;
          final availableH = constraints.maxHeight;

          // Encolhe a largura mínima dos slots vazios conforme entram mais tokens
          final minSlotWidth = (14.0 - tokens.length * 1.2).clamp(6.0, 14.0);
          final baseNumberW = 46.0;
          final baseOperatorW = 24.0;

          final tokenWidths = tokens
              .map((token) => token.isNumber ? baseNumberW : baseOperatorW)
              .toList();
          final naturalTokenWidth = tokenWidths.fold<double>(
            0.0,
            (total, width) => total + width,
          );
          final availableTokenWidth = math.max(
            0.0,
            availableW - slotCount * minSlotWidth,
          );

          // Mantém escala mínima de 0.62 para nunca esmagar os dígitos
          final rawScale = naturalTokenWidth > availableTokenWidth
              ? availableTokenWidth / naturalTokenWidth
              : 1.0;
          final tokenScale = rawScale.clamp(0.62, 1.0);
          final needsScroll = rawScale < 0.62;

          final itemHeight = (availableH * 0.78).clamp(36.0, 84.0);
          final numberFontSize = (28.0 * tokenScale).clamp(16.0, 28.0);
          final operatorFontSize = (21.0 * tokenScale).clamp(13.0, 21.0);

          Widget buildSlot(int index) {
            final slot = _operatorDropSlot(
              isLeft: isLeft,
              index: index,
              height: itemHeight,
            );
            return needsScroll
                ? SizedBox(width: minSlotWidth, child: slot)
                : Expanded(child: slot);
          }

          final children = <Widget>[];
          for (var i = 0; i < tokens.length; i++) {
            children.add(buildSlot(i));
            final token = tokens[i];
            children.add(
              Container(
                key: token.isNumber
                    ? ValueKey(
                        'equation-number-${isLeft ? 'left' : 'right'}-$i',
                      )
                    : null,
                width: tokenWidths[i] * tokenScale,
                height: itemHeight,
                padding: token.isNumber
                    ? EdgeInsets.symmetric(horizontal: 4 * tokenScale)
                    : EdgeInsets.zero,
                alignment: Alignment.center,
                decoration: token.isNumber
                    ? BoxDecoration(
                        color: colors.secondaryContainer,
                        borderRadius: BorderRadius.circular(10 * tokenScale),
                      )
                    : null,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _operatorLabel(token.text),
                    style: TextStyle(
                      fontSize: token.isNumber
                          ? numberFontSize
                          : operatorFontSize,
                      fontWeight: token.isNumber
                          ? FontWeight.w900
                          : FontWeight.w700,
                      color: colors.onSurface,
                    ),
                  ),
                ),
              ),
            );
          }

          children.add(buildSlot(tokens.length));

          final row = Row(
            mainAxisSize: needsScroll ? MainAxisSize.min : MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: children,
          );

          return needsScroll
              ? SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: row,
                )
              : row;
        },
      ),
    );
  }

  Widget _operatorDropSlot({
    required bool isLeft,
    required int index,
    required double height,
  }) {
    final colors = Theme.of(context).colorScheme;
    return DragTarget<String>(
      key: ValueKey('operator-slot-${isLeft ? 'left' : 'right'}-$index'),
      onWillAcceptWithDetails: (details) =>
          _difficulty.availableOperators.contains(details.data),
      onAcceptWithDetails: (details) =>
          _insertOperator(details.data, isLeft: isLeft, index: index),
      builder: (context, candidates, rejected) {
        final draggedOperator = candidates.isEmpty ? null : candidates.first;
        final previewOperator = draggedOperator == null
            ? null
            : _operatorLabel(draggedOperator);
        final isTargeted = previewOperator != null;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          height: height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isTargeted ? colors.primaryContainer : Colors.transparent,
            borderRadius: BorderRadius.circular(7),
            border: isTargeted ? Border.all(color: colors.primary) : null,
          ),
          child: previewOperator != null
              ? Text(
                  previewOperator,
                  style: TextStyle(
                    color: colors.onPrimaryContainer,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                )
              : null,
        );
      },
    );
  }

  Widget _buildOperatorPalette(ColorScheme colors) {
    final operators = _difficulty.availableOperators;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.outlineVariant, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final count = operators.length;
            if (count == 0) return const SizedBox.shrink();

            const spacing = 8.0;
            final maxW = constraints.maxWidth;
            final maxH = constraints.maxHeight;

            // Calcula o melhor número de colunas/linhas para todos os
            // operadores caberem simultaneamente sem scroll
            var bestCols = 1;
            var bestChipW = 48.0;
            var bestChipH = 44.0;
            var bestScore = -1.0;

            for (var cols = 1; cols <= count; cols++) {
              final rows = (count + cols - 1) ~/ cols;
              final rawW = (maxW - (cols - 1) * spacing) / cols;
              final rawH = (maxH - (rows - 1) * spacing) / rows;
              if (rawW <= 0 || rawH <= 0) continue;

              final chipW = rawW.clamp(28.0, 84.0);
              final chipH = rawH.clamp(28.0, 64.0);
              // Favorece peças maiores com proporção equilibrada
              final minDim = math.min(chipW, chipH);
              final score = minDim + (chipW * chipH) * 0.01;
              if (score > bestScore) {
                bestScore = score;
                bestCols = cols;
                bestChipW = chipW;
                bestChipH = chipH;
              }
            }

            final fontSize = (math.min(bestChipW, bestChipH) * 0.44).clamp(
              14.0,
              24.0,
            );

            return Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                runAlignment: WrapAlignment.center,
                spacing: spacing,
                runSpacing: spacing,
                children: operators.map((operator) {
                  final label = _operatorLabel(operator);
                  final chip = Container(
                    key: ValueKey('draggable-operator-$operator'),
                    width: bestChipW,
                    height: bestChipH,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: colors.outline),
                      borderRadius: BorderRadius.circular(12),
                      color: colors.surface,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: fontSize,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  );
                  return Semantics(
                    label: _l10n.addOperator(label),
                    child: Draggable<String>(
                      data: operator,
                      maxSimultaneousDrags: _isTransitioningPuzzle ? 0 : 1,
                      feedback: Material(
                        color: Colors.transparent,
                        child: Opacity(opacity: 0.9, child: chip),
                      ),
                      childWhenDragging: Opacity(opacity: 0.35, child: chip),
                      child: chip,
                    ),
                  );
                }).toList(),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PlacedToken {
  _PlacedToken(this.text, {this.isNumber = false});

  final String text;
  final bool isNumber;
}

class _OperatorPlacement {
  const _OperatorPlacement(this.token, {required this.isLeft});

  final _PlacedToken token;
  final bool isLeft;
}
