import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../l10n/app_localizations.dart';
import '../providers/game_provider.dart';
import '../services/firestore_service.dart';
import '../settings/settings_screen.dart';
import 'daily_challenge_description.dart';
import 'game_difficulty.dart';
import 'game_navigation_bar.dart';

class DifficultyScreen extends ConsumerStatefulWidget {
  const DifficultyScreen({super.key});

  @override
  ConsumerState<DifficultyScreen> createState() => _DifficultyScreenState();
}

class _DifficultyScreenState extends ConsumerState<DifficultyScreen> {
  late Future<UserProgressData> _progressFuture;
  late Future<DailyChallengeData?> _dailyChallengeFuture;

  final OverlayPortalController _rankingPortalController =
      OverlayPortalController();
  GameDifficulty _rankingDifficulty = GameDifficulty.easy;
  Future<DifficultyLeaderboardData>? _leaderboardFuture;

  @override
  void initState() {
    super.initState();
    final service = ref.read(firestoreServiceProvider);
    _progressFuture = service.fetchUserProgress();
    _dailyChallengeFuture = service.fetchDailyChallenge();
  }

  void _refreshData() {
    final service = ref.read(firestoreServiceProvider);
    setState(() {
      _progressFuture = service.fetchUserProgress();
      _dailyChallengeFuture = service.fetchDailyChallenge();
    });
  }

  void _openRankingPortal([GameDifficulty? initialDifficulty]) {
    final target =
        initialDifficulty ??
        ref.read(selectedDifficultyProvider) ??
        GameDifficulty.easy;
    setState(() {
      _rankingDifficulty = target;
      _leaderboardFuture = ref
          .read(firestoreServiceProvider)
          .fetchLeaderboard(target);
    });
    if (!_rankingPortalController.isShowing) {
      _rankingPortalController.show();
    }
  }

  void _changeRankingDifficulty(GameDifficulty difficulty) {
    if (_rankingDifficulty == difficulty) return;
    setState(() {
      _rankingDifficulty = difficulty;
      _leaderboardFuture = ref
          .read(firestoreServiceProvider)
          .fetchLeaderboard(difficulty);
    });
  }

  void _closeRankingPortal() {
    if (_rankingPortalController.isShowing) {
      _rankingPortalController.hide();
    }
  }

  Future<void> _startGame() async {
    final difficulty = ref.read(selectedDifficultyProvider);

    if (difficulty.supportsSolutionOverlay) {
      final chosenConfig = await _showSolutionModeOverlay(difficulty);
      if (chosenConfig == null || !mounted) return;
      ref.read(solutionSelectionProvider.notifier).state = chosenConfig;
    } else {
      ref.read(solutionSelectionProvider.notifier).state =
          const SolutionSelectionConfig(isDynamic: true);
    }

    if (!mounted) return;
    await context.push('/game/${difficulty.name}');
    _refreshData();
  }

  Future<void> _startDailyChallenge(DailyChallengeData challenge) async {
    await context.push('/daily-challenge', extra: challenge);
    _refreshData();
  }

  Future<SolutionSelectionConfig?> _showSolutionModeOverlay(
    GameDifficulty difficulty,
  ) {
    final current = ref.read(solutionSelectionProvider);
    var isDynamic = current.isDynamic;
    var manualTier = current.manualTier;

    return showModalBottomSheet<SolutionSelectionConfig>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final colors = Theme.of(context).colorScheme;
        final l10n = AppLocalizations.of(context)!;
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.plateDifficultyTitle(
                        difficulty.localizedLabel(l10n),
                      ),
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.plateDifficultyDescription,
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: colors.onSurfaceVariant),
                    ),
                    const SizedBox(height: 16),
                    RadioListTile<bool>(
                      value: true,
                      groupValue: isDynamic,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: isDynamic
                              ? colors.primary
                              : colors.outlineVariant,
                        ),
                      ),
                      title: Text(
                        l10n.dynamicSelection,
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(l10n.dynamicSelectionDescription),
                      onChanged: (val) =>
                          setModalState(() => isDynamic = val ?? true),
                    ),
                    const SizedBox(height: 10),
                    RadioListTile<bool>(
                      value: false,
                      groupValue: isDynamic,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: !isDynamic
                              ? colors.primary
                              : colors.outlineVariant,
                        ),
                      ),
                      title: Text(
                        l10n.manualSelection,
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(l10n.manualSelectionDescription),
                      onChanged: (val) =>
                          setModalState(() => isDynamic = val ?? false),
                    ),
                    if (!isDynamic) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: SolutionTier.values.map((tier) {
                          final selected = manualTier == tier;
                          return ChoiceChip(
                            label: Text(tier.localizedLabel(l10n)),
                            selected: selected,
                            onSelected: (_) =>
                                setModalState(() => manualTier = tier),
                          );
                        }).toList(),
                      ),
                    ],
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: () => Navigator.of(context).pop(
                        SolutionSelectionConfig(
                          isDynamic: isDynamic,
                          manualTier: manualTier,
                        ),
                      ),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: Text(l10n.continueToGame),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedDifficulty = ref.watch(selectedDifficultyProvider);
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    final userName =
        user?.displayName ?? user?.email?.split('@').first ?? l10n.playerName;

    return PopScope(
      canPop: !_rankingPortalController.isShowing,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _rankingPortalController.isShowing) {
          _closeRankingPortal();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.appTitle),
          centerTitle: false,
          actions: [
            OverlayPortal(
              controller: _rankingPortalController,
              overlayChildBuilder: _buildRankingPortalOverlay,
              child: IconButton(
                tooltip: l10n.rankingTop10,
                icon: const Icon(Icons.emoji_events_outlined),
                onPressed: () => _openRankingPortal(selectedDifficulty),
              ),
            ),
            const SizedBox(width: 4),
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: ActionChip(
                  avatar: CircleAvatar(
                    backgroundImage: user?.photoURL != null
                        ? NetworkImage(user!.photoURL!)
                        : null,
                    child: user?.photoURL == null
                        ? const Icon(Icons.person_rounded, size: 16)
                        : null,
                  ),
                  label: Text(userName),
                  tooltip: l10n.profileAndHistory,
                  onPressed: () async {
                    await context.push('/profile');
                    _refreshData();
                  },
                ),
              ),
            ),
          ],
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final contentWidth = constraints.maxWidth > 850 ? 760.0 : 620.0;

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: contentWidth),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildWelcomeCard(colors, userName, l10n),
                      const SizedBox(height: 18),
                      _buildDailyChallengeSection(colors),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.yourScores,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          TextButton.icon(
                            onPressed: () =>
                                _openRankingPortal(selectedDifficulty),
                            icon: const Icon(
                              Icons.leaderboard_rounded,
                              size: 18,
                            ),
                            label: Text(l10n.viewRanking),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      FutureBuilder<UserProgressData>(
                        future: _progressFuture,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: Center(
                                child: LoadingAnimationWidget.threeArchedCircle(
                                  color: colors.primary,
                                  size: 38,
                                ),
                              ),
                            );
                          }

                          final scores =
                              snapshot.data?.scores ??
                              UserProgressData.empty().scores;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (snapshot.hasError)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Text(
                                    l10n.historyLoadError('${snapshot.error}'),
                                    style: TextStyle(color: colors.error),
                                  ),
                                ),
                              _buildScoreGrid(context, scores),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 26),
                      Text(
                        l10n.chooseDifficulty,
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 12),
                      ...GameDifficulty.values.map(
                        (difficulty) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _buildDifficultyOption(
                            context,
                            difficulty,
                            selected: difficulty == selectedDifficulty,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: _startGame,
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: Text(
                          l10n.startWithDifficulty(
                            selectedDifficulty.localizedLabel(l10n),
                          ),
                        ),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(54),
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        bottomNavigationBar: GameNavigationBar(
          onSettings: () => showSettingsOverlay(context),
          onHelp: () => showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(l10n.help),
              content: Text(l10n.difficultyHelpText),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.understood),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRankingPortalOverlay(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final currentUid = FirebaseAuth.instance.currentUser?.uid;

    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: _closeRankingPortal,
            child: ColoredBox(color: Colors.black.withValues(alpha: 0.55)),
          ),
        ),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480, maxHeight: 580),
            child: Material(
              elevation: 10,
              color: colors.surface,
              borderRadius: BorderRadius.circular(24),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.emoji_events_rounded,
                          color: colors.primary,
                          size: 28,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.rankingTitle,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ),
                        IconButton(
                          tooltip: l10n.close,
                          onPressed: _closeRankingPortal,
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: GameDifficulty.values.map((diff) {
                          final selected = diff == _rankingDifficulty;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(diff.localizedLabel(l10n)),
                              selected: selected,
                              onSelected: (_) => _changeRankingDifficulty(diff),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Flexible(
                      child: FutureBuilder<DifficultyLeaderboardData>(
                        future: _leaderboardFuture,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 36),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }

                          if (snapshot.hasError) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 24),
                              child: Text(
                                l10n.rankingLoadError('${snapshot.error}'),
                                style: TextStyle(color: colors.error),
                                textAlign: TextAlign.center,
                              ),
                            );
                          }

                          final data = snapshot.data;
                          final topPlayers = data?.topPlayers ?? const [];
                          final me = data?.currentUserEntry;

                          if (topPlayers.isEmpty) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 32),
                              child: Text(
                                l10n.rankingNoScores(
                                  _rankingDifficulty.localizedLabel(l10n),
                                ),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            );
                          }

                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Flexible(
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  itemCount: topPlayers.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 6),
                                  itemBuilder: (context, index) {
                                    final entry = topPlayers[index];
                                    final isMe = entry.uid == currentUid;
                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isMe
                                            ? colors.primaryContainer
                                            : colors.surfaceContainerLow,
                                        borderRadius: BorderRadius.circular(14),
                                        border: isMe
                                            ? Border.all(
                                                color: colors.primary,
                                                width: 1.5,
                                              )
                                            : null,
                                      ),
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: 32,
                                            child: Text(
                                              '#${entry.rank}',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w900,
                                                color: entry.rank <= 3
                                                    ? colors.primary
                                                    : colors.onSurfaceVariant,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              isMe
                                                  ? '${entry.displayName} (${l10n.youLabel})'
                                                  : entry.displayName,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontWeight: isMe
                                                    ? FontWeight.w800
                                                    : FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            '${entry.score} pts',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const Divider(height: 20),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.secondaryContainer,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.person_pin_rounded,
                                      color: colors.onSecondaryContainer,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        me != null
                                            ? l10n.yourPosition(
                                                me.rank,
                                                me.score,
                                              )
                                            : l10n.noScoreInDifficulty,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: colors.onSecondaryContainer,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDailyChallengeSection(ColorScheme colors) {
    return FutureBuilder<DailyChallengeData?>(
      future: _dailyChallengeFuture,
      builder: (context, snapshot) {
        final l10n = AppLocalizations.of(context)!;
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox.shrink();
        }
        final challenge = snapshot.data;
        if (challenge == null) return const SizedBox.shrink();
        final challengeDescription =
            buildLocalizedDailyChallengeDescription(
              restrictions: challenge.restrictions,
              localizations: l10n,
              fallbackDescription: challenge.description,
            );

        return Card(
          margin: EdgeInsets.zero,
          color: colors.tertiaryContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      color: colors.onTertiaryContainer,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.dailyChallenge,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: colors.onTertiaryContainer,
                            ),
                      ),
                    ),
                    if (challenge.alreadyCompleted)
                      Chip(
                        avatar: const Icon(Icons.check_circle, size: 16),
                        label: Text(l10n.completed),
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
                if (challengeDescription.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    challengeDescription,
                    style: TextStyle(color: colors.onTertiaryContainer),
                  ),
                ],
                const SizedBox(height: 12),
                FilledButton.tonalIcon(
                  onPressed: () => _startDailyChallenge(challenge),
                  icon: const Icon(Icons.bolt_rounded),
                  label: Text(
                    challenge.alreadyCompleted
                        ? l10n.playDailyChallengeAgain
                        : l10n.playDailyChallenge,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWelcomeCard(
    ColorScheme colors,
    String userName,
    AppLocalizations l10n,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () => context.push('/profile'),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [colors.primaryContainer, colors.secondaryContainer],
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.account_circle_rounded, size: 48, color: colors.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.helloPlayer(userName),
                    style: TextStyle(
                      color: colors.onPrimaryContainer,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.tapToViewHistory,
                    style: TextStyle(color: colors.onPrimaryContainer),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: colors.onPrimaryContainer),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreGrid(
    BuildContext context,
    Map<GameDifficulty, int> scores,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth < 430 ? 2 : 4;
        final itemWidth = (constraints.maxWidth - (columns - 1) * 10) / columns;

        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: GameDifficulty.values.map((difficulty) {
            return SizedBox(
              width: itemWidth,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 8,
                  ),
                  child: Column(
                    children: [
                      Text(
                        difficulty.localizedLabel(l10n),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${scores[difficulty] ?? 0}',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w900),
                      ),
                      Text(
                        l10n.points,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildDifficultyOption(
    BuildContext context,
    GameDifficulty difficulty, {
    required bool selected,
  }) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Material(
      color: selected ? colors.primaryContainer : colors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          ref.read(selectedDifficultyProvider.notifier).select(difficulty);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? colors.primary : colors.outlineVariant,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_off,
                color: selected ? colors.primary : colors.onSurfaceVariant,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      difficulty.localizedLabel(l10n),
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      switch (difficulty) {
                        GameDifficulty.easy => l10n.descEasy,
                        GameDifficulty.intermediate => l10n.descIntermediate,
                        GameDifficulty.advanced => l10n.descAdvanced,
                        GameDifficulty.hard => l10n.descHard,
                      },
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              if (selected)
                Icon(Icons.check_circle_rounded, color: colors.primary),
            ],
          ),
        ),
      ),
    );
  }
}
