import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_jv.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fil'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('jv'),
    Locale('ko'),
    Locale('ml'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('ta'),
    Locale('tr'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Emplak3'**
  String get appTitle;

  /// No description provided for @betaVersion.
  ///
  /// In en, this message translates to:
  /// **'Beta version'**
  String get betaVersion;

  /// No description provided for @groupMembersTitle.
  ///
  /// In en, this message translates to:
  /// **'Group members:'**
  String get groupMembersTitle;

  /// No description provided for @copyrightNotice.
  ///
  /// In en, this message translates to:
  /// **'Project based on the Emplake program. All rights reserved to Walter Alexandre Carnielli.'**
  String get copyrightNotice;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @playerName.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get playerName;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @systemTheme.
  ///
  /// In en, this message translates to:
  /// **'Device default'**
  String get systemTheme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightTheme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkTheme;

  /// No description provided for @textSection.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get textSection;

  /// No description provided for @textFont.
  ///
  /// In en, this message translates to:
  /// **'Text font'**
  String get textFont;

  /// No description provided for @fontSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get fontSystem;

  /// No description provided for @fontSansSerif.
  ///
  /// In en, this message translates to:
  /// **'Sans serif'**
  String get fontSansSerif;

  /// No description provided for @fontSerif.
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get fontSerif;

  /// No description provided for @fontMonospace.
  ///
  /// In en, this message translates to:
  /// **'Monospace'**
  String get fontMonospace;

  /// No description provided for @textSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSize;

  /// No description provided for @textExample.
  ///
  /// In en, this message translates to:
  /// **'Sample text'**
  String get textExample;

  /// No description provided for @appColor.
  ///
  /// In en, this message translates to:
  /// **'App color'**
  String get appColor;

  /// No description provided for @seedColorHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a seed color to generate the theme palette.'**
  String get seedColorHint;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @changesImmediate.
  ///
  /// In en, this message translates to:
  /// **'Changes are applied immediately.'**
  String get changesImmediate;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @historyLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load history: {error}'**
  String historyLoadError(String error);

  /// No description provided for @profileHelpText.
  ///
  /// In en, this message translates to:
  /// **'Here you can see all equations you have solved in your account.'**
  String get profileHelpText;

  /// No description provided for @leftSide.
  ///
  /// In en, this message translates to:
  /// **'left'**
  String get leftSide;

  /// No description provided for @rightSide.
  ///
  /// In en, this message translates to:
  /// **'right'**
  String get rightSide;

  /// No description provided for @selectEquationSide.
  ///
  /// In en, this message translates to:
  /// **'Select the {side} side of the equation'**
  String selectEquationSide(String side);

  /// No description provided for @addOperator.
  ///
  /// In en, this message translates to:
  /// **'Add {operator}'**
  String addOperator(String operator);

  /// No description provided for @powerOperator.
  ///
  /// In en, this message translates to:
  /// **'power'**
  String get powerOperator;

  /// No description provided for @moduloOperator.
  ///
  /// In en, this message translates to:
  /// **'modulo'**
  String get moduloOperator;

  /// No description provided for @floorOperator.
  ///
  /// In en, this message translates to:
  /// **'floor'**
  String get floorOperator;

  /// No description provided for @ceilingOperator.
  ///
  /// In en, this message translates to:
  /// **'ceiling'**
  String get ceilingOperator;

  /// No description provided for @helloPlayer.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}!'**
  String helloPlayer(String name);

  /// No description provided for @tapToViewHistory.
  ///
  /// In en, this message translates to:
  /// **'Tap here to view your solution history.'**
  String get tapToViewHistory;

  /// No description provided for @yourScores.
  ///
  /// In en, this message translates to:
  /// **'Your scores'**
  String get yourScores;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'points'**
  String get points;

  /// No description provided for @chooseDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Choose a difficulty'**
  String get chooseDifficulty;

  /// No description provided for @startWithDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Start • {difficulty}'**
  String startWithDifficulty(String difficulty);

  /// No description provided for @diffEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get diffEasy;

  /// No description provided for @diffIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get diffIntermediate;

  /// No description provided for @diffAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get diffAdvanced;

  /// No description provided for @diffHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get diffHard;

  /// No description provided for @descEasy.
  ///
  /// In en, this message translates to:
  /// **'All operators available.'**
  String get descEasy;

  /// No description provided for @descIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Includes powers, roots, and factorial.'**
  String get descIntermediate;

  /// No description provided for @descAdvanced.
  ///
  /// In en, this message translates to:
  /// **'A smaller set of operators.'**
  String get descAdvanced;

  /// No description provided for @descHard.
  ///
  /// In en, this message translates to:
  /// **'Basic operations only.'**
  String get descHard;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @understood.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get understood;

  /// No description provided for @difficultyHelpText.
  ///
  /// In en, this message translates to:
  /// **'Choose a difficulty and tap Start to begin a new challenge. Tap your name at the top to view your profile and solution history.'**
  String get difficultyHelpText;

  /// No description provided for @backToDifficulties.
  ///
  /// In en, this message translates to:
  /// **'Back to difficulties'**
  String get backToDifficulties;

  /// No description provided for @profileAndHistory.
  ///
  /// In en, this message translates to:
  /// **'Profile & History'**
  String get profileAndHistory;

  /// No description provided for @tapToAdd.
  ///
  /// In en, this message translates to:
  /// **'Tap to add'**
  String get tapToAdd;

  /// No description provided for @tapToSelect.
  ///
  /// In en, this message translates to:
  /// **'Tap to select'**
  String get tapToSelect;

  /// No description provided for @verifyEquation.
  ///
  /// In en, this message translates to:
  /// **'Verify equation'**
  String get verifyEquation;

  /// No description provided for @undoLast.
  ///
  /// In en, this message translates to:
  /// **'Undo last item'**
  String get undoLast;

  /// No description provided for @skipPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Skip challenge'**
  String get skipPuzzle;

  /// No description provided for @howToPlay.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get howToPlay;

  /// No description provided for @gameHelpText.
  ///
  /// In en, this message translates to:
  /// **'The numbers and equals sign are already positioned. Drag operators from the palette into the gaps between numbers to build an expression on each side.\n\nWhen finished, tap Verify. Available operators vary by difficulty. For absolute value, use | before and after the expression; for floor and ceiling, use ⌊…⌋ and ⌈…⌉.'**
  String get gameHelpText;

  /// No description provided for @latexRepresentation.
  ///
  /// In en, this message translates to:
  /// **'LaTeX representation'**
  String get latexRepresentation;

  /// No description provided for @useAllFourNumbers.
  ///
  /// In en, this message translates to:
  /// **'Use all four numbers before verifying the equation.'**
  String get useAllFourNumbers;

  /// No description provided for @fillBothSides.
  ///
  /// In en, this message translates to:
  /// **'Fill in both sides of the equation.'**
  String get fillBothSides;

  /// No description provided for @equationMismatch.
  ///
  /// In en, this message translates to:
  /// **'The equality does not hold: {left} ≠ {right}.'**
  String equationMismatch(String left, String right);

  /// No description provided for @equationCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct! You found a valid equality.'**
  String get equationCorrect;

  /// No description provided for @outOfRange.
  ///
  /// In en, this message translates to:
  /// **'The expression produces a value outside the allowed range.'**
  String get outOfRange;

  /// No description provided for @operatorNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'The operator “{operator}” is not available on {difficulty} level.'**
  String operatorNotAllowed(String operator, String difficulty);

  /// No description provided for @useProvidedNumbersOnly.
  ///
  /// In en, this message translates to:
  /// **'Use only the numbers provided by the challenge.'**
  String get useProvidedNumbersOnly;

  /// No description provided for @useEachNumberOnce.
  ///
  /// In en, this message translates to:
  /// **'You must use each of the four numbers exactly once.'**
  String get useEachNumberOnce;

  /// No description provided for @noExtraNumbers.
  ///
  /// In en, this message translates to:
  /// **'Use each provided number exactly once, without adding other numbers.'**
  String get noExtraNumbers;

  /// No description provided for @unrecognizedChar.
  ///
  /// In en, this message translates to:
  /// **'Unrecognized character: “{char}”.'**
  String unrecognizedChar(String char);

  /// No description provided for @enterMathExpression.
  ///
  /// In en, this message translates to:
  /// **'Enter a mathematical expression.'**
  String get enterMathExpression;

  /// No description provided for @negativeSqrt.
  ///
  /// In en, this message translates to:
  /// **'Cannot compute the real square root of a negative number.'**
  String get negativeSqrt;

  /// No description provided for @invalidFactorial.
  ///
  /// In en, this message translates to:
  /// **'Factorial can only be applied to non-negative integers.'**
  String get invalidFactorial;

  /// No description provided for @factorialTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The factorial result is too large for this game.'**
  String get factorialTooLarge;

  /// No description provided for @divisionByZero.
  ///
  /// In en, this message translates to:
  /// **'Division by zero is not allowed.'**
  String get divisionByZero;

  /// No description provided for @integerDivisionOnly.
  ///
  /// In en, this message translates to:
  /// **'On {difficulty} level, every division must result in an integer.'**
  String integerDivisionOnly(String difficulty);

  /// No description provided for @notFiniteResult.
  ///
  /// In en, this message translates to:
  /// **'The operation does not produce a finite real number.'**
  String get notFiniteResult;

  /// No description provided for @unexpectedToken.
  ///
  /// In en, this message translates to:
  /// **'Unexpected token: “{token}”.'**
  String unexpectedToken(String token);

  /// No description provided for @incompleteExpression.
  ///
  /// In en, this message translates to:
  /// **'The expression ended before being completed.'**
  String get incompleteExpression;

  /// No description provided for @expectedNumberOrParen.
  ///
  /// In en, this message translates to:
  /// **'Expected a number or “(”, but found “{token}”.'**
  String expectedNumberOrParen(String token);

  /// No description provided for @expectedToken.
  ///
  /// In en, this message translates to:
  /// **'Expected “{expected}”.'**
  String expectedToken(String expected);

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @solvedSolutions.
  ///
  /// In en, this message translates to:
  /// **'Solved Solutions'**
  String get solvedSolutions;

  /// No description provided for @noSolutionsYet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t solved any challenges yet.'**
  String get noSolutionsYet;

  /// No description provided for @completePuzzlePrompt.
  ///
  /// In en, this message translates to:
  /// **'Complete an equation in the game to record it here!'**
  String get completePuzzlePrompt;

  /// No description provided for @numbersLabel.
  ///
  /// In en, this message translates to:
  /// **'Numbers: {numbers}'**
  String numbersLabel(String numbers);

  /// No description provided for @solvedAtLabel.
  ///
  /// In en, this message translates to:
  /// **'Solved on {date}'**
  String solvedAtLabel(String date);

  /// No description provided for @saveSolutionError.
  ///
  /// In en, this message translates to:
  /// **'Could not save your score to the cloud. Check your connection.'**
  String get saveSolutionError;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @whatsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s New in v0.3'**
  String get whatsNewTitle;

  /// No description provided for @whatsNewEquationDiffTitle.
  ///
  /// In en, this message translates to:
  /// **'Equation Difficulty'**
  String get whatsNewEquationDiffTitle;

  /// No description provided for @whatsNewEquationDiffDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose puzzle difficulty (Advanced and Hard modes do not have this option).'**
  String get whatsNewEquationDiffDesc;

  /// No description provided for @whatsNewDragDropTitle.
  ///
  /// In en, this message translates to:
  /// **'Drag or Tap Operators'**
  String get whatsNewDragDropTitle;

  /// No description provided for @whatsNewDragDropDesc.
  ///
  /// In en, this message translates to:
  /// **'You can now drag operators directly into the equation in addition to tapping.'**
  String get whatsNewDragDropDesc;

  /// No description provided for @whatsNewScrollViewTitle.
  ///
  /// In en, this message translates to:
  /// **'Scrollable Equation View'**
  String get whatsNewScrollViewTitle;

  /// No description provided for @whatsNewScrollViewDesc.
  ///
  /// In en, this message translates to:
  /// **'Updated equation display that scrolls horizontally if it gets too wide.'**
  String get whatsNewScrollViewDesc;

  /// No description provided for @whatsNewDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Challenge'**
  String get whatsNewDailyTitle;

  /// No description provided for @whatsNewDailyDesc.
  ///
  /// In en, this message translates to:
  /// **'Added a daily challenge with specific operator restrictions.'**
  String get whatsNewDailyDesc;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it!'**
  String get gotIt;

  /// No description provided for @hintApplied.
  ///
  /// In en, this message translates to:
  /// **'Hint applied! This puzzle will now be worth half points.'**
  String get hintApplied;

  /// No description provided for @dailyChallengeCompleted.
  ///
  /// In en, this message translates to:
  /// **'Daily challenge completed!'**
  String get dailyChallengeCompleted;

  /// No description provided for @puzzleLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the challenge.'**
  String get puzzleLoadError;

  /// No description provided for @equationDifficultyAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Equation difficulty {rank}'**
  String equationDifficultyAnnouncement(int rank);

  /// No description provided for @hintTooltip.
  ///
  /// In en, this message translates to:
  /// **'Hint (halves the points)'**
  String get hintTooltip;

  /// No description provided for @hintLabel.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hintLabel;

  /// No description provided for @tapToRemove.
  ///
  /// In en, this message translates to:
  /// **'Tap to remove'**
  String get tapToRemove;

  /// No description provided for @plateDifficultyTitle.
  ///
  /// In en, this message translates to:
  /// **'Puzzle difficulty ({difficulty})'**
  String plateDifficultyTitle(String difficulty);

  /// No description provided for @plateDifficultyDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose whether puzzles scale with your score or fix a specific level.'**
  String get plateDifficultyDescription;

  /// No description provided for @dynamicSelection.
  ///
  /// In en, this message translates to:
  /// **'Default selection (dynamic)'**
  String get dynamicSelection;

  /// No description provided for @dynamicSelectionDescription.
  ///
  /// In en, this message translates to:
  /// **'Automatically adjusts puzzle difficulty according to your points.'**
  String get dynamicSelectionDescription;

  /// No description provided for @manualSelection.
  ///
  /// In en, this message translates to:
  /// **'Manual selection'**
  String get manualSelection;

  /// No description provided for @manualSelectionDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose exactly which solution level you want to practice.'**
  String get manualSelectionDescription;

  /// No description provided for @continueToGame.
  ///
  /// In en, this message translates to:
  /// **'Continue to game'**
  String get continueToGame;

  /// No description provided for @rankingTop10.
  ///
  /// In en, this message translates to:
  /// **'Top 10 ranking'**
  String get rankingTop10;

  /// No description provided for @viewRanking.
  ///
  /// In en, this message translates to:
  /// **'View ranking'**
  String get viewRanking;

  /// No description provided for @rankingTitle.
  ///
  /// In en, this message translates to:
  /// **'Top 10 • Ranking'**
  String get rankingTitle;

  /// No description provided for @rankingLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load ranking: {error}'**
  String rankingLoadError(String error);

  /// No description provided for @rankingNoScores.
  ///
  /// In en, this message translates to:
  /// **'No player has scored in {difficulty} yet.'**
  String rankingNoScores(String difficulty);

  /// No description provided for @youLabel.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get youLabel;

  /// No description provided for @yourPosition.
  ///
  /// In en, this message translates to:
  /// **'Your position: #{rank} ({score} pts)'**
  String yourPosition(int rank, int score);

  /// No description provided for @noScoreInDifficulty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t scored in this difficulty yet.'**
  String get noScoreInDifficulty;

  /// No description provided for @dailyChallenge.
  ///
  /// In en, this message translates to:
  /// **'Daily challenge'**
  String get dailyChallenge;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @playDailyChallengeAgain.
  ///
  /// In en, this message translates to:
  /// **'Play daily challenge again'**
  String get playDailyChallengeAgain;

  /// No description provided for @playDailyChallenge.
  ///
  /// In en, this message translates to:
  /// **'Play daily challenge'**
  String get playDailyChallenge;

  /// No description provided for @tierEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy (Level 1–6)'**
  String get tierEasy;

  /// No description provided for @tierIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate (Level 7–11)'**
  String get tierIntermediate;

  /// No description provided for @tierHard.
  ///
  /// In en, this message translates to:
  /// **'Hard (Level 12–15)'**
  String get tierHard;

  /// No description provided for @tierVeryHard.
  ///
  /// In en, this message translates to:
  /// **'Very hard (Level 16–17)'**
  String get tierVeryHard;

  /// No description provided for @tierExtreme.
  ///
  /// In en, this message translates to:
  /// **'Extreme (Free challenge)'**
  String get tierExtreme;

  /// No description provided for @playerFallback.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get playerFallback;

  /// No description provided for @restrictionOperatorForbidden.
  ///
  /// In en, this message translates to:
  /// **'Challenge restriction: \"{operator}\" is not allowed (used {actual} times).'**
  String restrictionOperatorForbidden(String operator, int actual);

  /// No description provided for @restrictionOperatorExact.
  ///
  /// In en, this message translates to:
  /// **'Challenge restriction: use exactly {expected} \"{operator}\" (you used {actual}).'**
  String restrictionOperatorExact(int expected, String operator, int actual);

  /// No description provided for @unknownUnaryOperator.
  ///
  /// In en, this message translates to:
  /// **'Unknown unary operator: {operator}.'**
  String unknownUnaryOperator(String operator);

  /// No description provided for @unknownBinaryOperator.
  ///
  /// In en, this message translates to:
  /// **'Unknown binary operator: {operator}.'**
  String unknownBinaryOperator(String operator);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fil',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'jv',
    'ko',
    'ml',
    'pa',
    'pl',
    'pt',
    'ru',
    'ta',
    'tr',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'jv':
      return AppLocalizationsJv();
    case 'ko':
      return AppLocalizationsKo();
    case 'ml':
      return AppLocalizationsMl();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'ta':
      return AppLocalizationsTa();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
