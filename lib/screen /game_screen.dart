import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;

void main() {
  runApp(MaterialApp(
    title: 'Adaptive Learning Games',
    theme: ThemeData(
      primarySwatch: Colors.blue,
      textTheme: const TextTheme(
        bodyMedium: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 18),
      ),
      brightness: Brightness.light,
    ),
    darkTheme: ThemeData(
      primarySwatch: Colors.blue,
      textTheme: const TextTheme(
        bodyMedium: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 18),
      ),
      brightness: Brightness.dark,
    ),
    themeMode: ThemeMode.system,
    home: GameHub(),
  ));
}

class GameHub extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Learning Adventure',
          style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 26),
        ),
        backgroundColor: Colors.purple,
        actions: [
          IconButton(
            icon: const Icon(Icons.accessibility_new),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AccessibilitySettingsDialog(),
              );
            },
            tooltip: 'Accessibility Settings',
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade100, Colors.purple.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16.0,
            mainAxisSpacing: 16.0,
            children: [
              GameCard(
                title: 'Quiz Game',
                icon: Icons.quiz,
                color: Colors.green,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => QuizGame()),
                ),
              ),
              GameCard(
                title: 'Memory Match',
                icon: Icons.grid_view,
                color: Colors.orange,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MemoryMatchGame()),
                ),
              ),
              GameCard(
                title: 'Puzzle Slider',
                icon: Icons.extension,
                color: Colors.red,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PuzzleSliderGame()),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

class GameCard extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color color;
  final Function() onTap;

  const GameCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  _GameCardState createState() => _GameCardState();
}

class _GameCardState extends State<GameCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovering = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: AnimatedScale(
        scale: _isHovering ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Card(
          elevation: _isHovering ? 8 : 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [widget.color, widget.color.withOpacity(0.7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    widget.icon,
                    size: 60,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontFamily: 'OpenDyslexic',
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class AccessibilitySettingsDialog extends StatefulWidget {
  @override
  _AccessibilitySettingsDialogState createState() => _AccessibilitySettingsDialogState();
}

class _AccessibilitySettingsDialogState extends State<AccessibilitySettingsDialog> {
  double _fontSize = 24;
  bool _highContrast = false;
  bool _textToSpeech = true;
  double _animationSpeed = 1.0;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Accessibility Settings',
        style: TextStyle(fontFamily: 'OpenDyslexic'),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Font Size',
              style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: _fontSize * 0.7),
            ),
            Slider(
              value: _fontSize,
              min: 18,
              max: 32,
              divisions: 7,
              label: _fontSize.round().toString(),
              onChanged: (value) {
                setState(() {
                  _fontSize = value;
                });
              },
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text(
                'High Contrast Mode',
                style: TextStyle(fontFamily: 'OpenDyslexic'),
              ),
              value: _highContrast,
              onChanged: (value) {
                setState(() {
                  _highContrast = value;
                });
              },
            ),
            SwitchListTile(
              title: const Text(
                'Text to Speech',
                style: TextStyle(fontFamily: 'OpenDyslexic'),
              ),
              value: _textToSpeech,
              onChanged: (value) {
                setState(() {
                  _textToSpeech = value;
                });
              },
            ),
            const SizedBox(height: 16),
            Text(
              'Animation Speed',
              style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: _fontSize * 0.7),
            ),
            Slider(
              value: _animationSpeed,
              min: 0.5,
              max: 2.0,
              divisions: 6,
              label: _animationSpeed.toString(),
              onChanged: (value) {
                setState(() {
                  _animationSpeed = value;
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text(
            'Save',
            style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 18),
          ),
        ),
      ],
    );
  }
}

// Enhanced Quiz Game
class QuizGame extends StatefulWidget {
  @override
  _QuizGameState createState() => _QuizGameState();
}

class _QuizGameState extends State<QuizGame> with SingleTickerProviderStateMixin {
  int currentLevel = 1;
  int currentQuestionIndex = 0;
  int score = 0;
  bool showReward = false;
  String feedbackMessage = '';
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;
  final AudioPlayer _audioPlayer = AudioPlayer();
  ConfettiController _confettiController = ConfettiController(duration: const Duration(seconds: 1));
  bool _hasVibration = false;
  bool _hasTextToSpeech = true;

  // Sample quiz questions and answers for each level
  final Map<int, List<Map<String, dynamic>>> levels = {
    1: [
      {
        'question': 'What is 2 + 2?',
        'options': ['3', '4', '5', '6'],
        'answer': '4',
        'image': 'assets/images/math_addition.png',
      },
      {
        'question': 'What color is the sky on a clear day?',
        'options': ['Red', 'Green', 'Blue', 'Yellow'],
        'answer': 'Blue',
        'image': 'assets/images/sky.png',
      },
    ],
    2: [
      {
        'question': 'What is the capital of France?',
        'options': ['Berlin', 'Madrid', 'Paris', 'Rome'],
        'answer': 'Paris',
        'image': 'assets/images/france.png',
      },
      {
        'question': 'Which animal says "meow"?',
        'options': ['Dog', 'Cat', 'Cow', 'Duck'],
        'answer': 'Cat',
        'image': 'assets/images/cat.png',
      },
    ],
    3: [
      {
        'question': 'How many sides does a triangle have?',
        'options': ['3', '4', '5', '6'],
        'answer': '3',
        'image': 'assets/images/triangle.png',
      },
      {
        'question': 'Which fruit is yellow?',
        'options': ['Apple', 'Banana', 'Strawberry', 'Blueberry'],
        'answer': 'Banana',
        'image': 'assets/images/banana.png',
      },
    ],
  };

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.purple,
    ).animate(_controller);
    _confettiController = ConfettiController(duration: const Duration(seconds: 1));
  }

  @override
  void dispose() {
    _controller.dispose();
    _audioPlayer.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void playSound(String sound) async {
    await _audioPlayer.play(AssetSource(sound));
  }

  void checkAnswer(String selectedAnswer) {
    String correctAnswer = levels[currentLevel]![currentQuestionIndex]['answer'];
    setState(() {
      if (selectedAnswer == correctAnswer) {
        score++;
        feedbackMessage = 'Correct!';
        playSound('correct.mp3');
        _confettiController.play();
      } else {
        feedbackMessage = 'Try again! The correct answer is $correctAnswer.';
        playSound('wrong.mp3');
        _controller.forward(from: 0.0); // Shake effect
      }
    });

    // Move to the next question or level
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        feedbackMessage = ''; // Clear feedback message
        if (currentQuestionIndex < levels[currentLevel]!.length - 1) {
          currentQuestionIndex++;
        } else {
          // Level completed
          if (currentLevel < levels.length) {
            currentLevel++;
            currentQuestionIndex = 0;
            showReward = true; // Show congratulatory message
          } else {
            // Game completed
            showReward = true;
          }
        }
      });
    });
  }

  void resetGame() {
    setState(() {
      currentLevel = 1;
      currentQuestionIndex = 0;
      score = 0;
      showReward = false;
      feedbackMessage = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> currentQuestions = levels[currentLevel]!;
    Map<String, dynamic> currentQuestion = currentQuestions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quiz Game',
          style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 26),
        ),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('How to Play', style: TextStyle(fontFamily: 'OpenDyslexic')),
                  content: const Text(
                    'Read the question and tap on the correct answer. Each correct answer gives you a point!',
                    style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 18),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('OK', style: TextStyle(fontFamily: 'OpenDyslexic')),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(seconds: 1),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green.shade200, Colors.blue.shade200],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Center(
                child: showReward
                    ? _buildRewardScreen()
                    : _buildQuizScreen(currentQuestion),
              ),
            ),
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            colors: const [
              Colors.green,
              Colors.blue,
              Colors.pink,
              Colors.orange,
              Colors.purple
            ],
          ),
        ],
      ),
      bottomNavigationBar: _buildGameNavigationBar(context),
    );
  }

  Widget _buildRewardScreen() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Congratulations!',
          style: TextStyle(
            fontFamily: 'OpenDyslexic',
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        Text(
          currentLevel > levels.length
              ? 'You completed all levels!'
              : 'You completed Level ${currentLevel - 1}!',
          style: const TextStyle(
            fontFamily: 'OpenDyslexic',
            fontSize: 28,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.rotate(
              angle: _controller.value * 0.1,
              child: Icon(
                Icons.emoji_events,
                size: 100,
                color: _colorAnimation.value,
              ),
            );
          },
        ),
        const SizedBox(height: 30),
        Text(
          'Your Score: $score',
          style: const TextStyle(
            fontFamily: 'OpenDyslexic',
            fontSize: 24,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 30),
        ElevatedButton(
          onPressed: resetGame,
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.deepPurple,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: const Text(
            'Play Again',
            style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 24),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.blue,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: const Text(
            'Back to Home',
            style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 24),
          ),
        ),
      ],
    );
  }

  Widget _buildQuizScreen(Map<String, dynamic> currentQuestion) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Card(
            elevation: 10,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Text(
                    currentQuestion['question'],
                    style: const TextStyle(
                      fontFamily: 'OpenDyslexic',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  if (currentQuestion.containsKey('image'))
                    Container(
                      height: 150,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.grey.shade200,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.image,
                          size: 80,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          _buildOptionsGrid(currentQuestion['options'] as List<String>),
          const SizedBox(height: 20),
          if (feedbackMessage.isNotEmpty)
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: feedbackMessage.contains('Correct')
                    ? Colors.green.shade100
                    : Colors.red.shade100,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: feedbackMessage.contains('Correct')
                      ? Colors.green
                      : Colors.red,
                  width: 2,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    feedbackMessage.contains('Correct')
                        ? Icons.check_circle
                        : Icons.error,
                    color: feedbackMessage.contains('Correct')
                        ? Colors.green
                        : Colors.red,
                    size: 30,
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      feedbackMessage,
                      style: TextStyle(
                        fontFamily: 'OpenDyslexic',
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: feedbackMessage.contains('Correct')
                            ? Colors.green.shade800
                            : Colors.red.shade800,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildOptionsGrid(List<String> options) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.5,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: options.length,
      itemBuilder: (context, index) {
        return AnimatedScale(
          scale: 1.0,
          duration: const Duration(milliseconds: 200),
          child: ElevatedButton(
            onPressed: () => checkAnswer(options[index]),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: Text(
              options[index],
              style: const TextStyle(
                fontFamily: 'OpenDyslexic',
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        );
      },
    );
  }

  Widget _buildGameNavigationBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 5,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavButton(
              context,
              'Quiz',
              Icons.quiz,
              Colors.green,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => QuizGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Memory',
              Icons.grid_view,
              Colors.orange,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => MemoryMatchGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Puzzle',
              Icons.extension,
              Colors.red,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => PuzzleSliderGame()),
              ),
            ),

            _buildNavButton(
              context,
              'Home',
              Icons.home,
              Colors.purple,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => GameHub()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(
      BuildContext context,
      String label,
      IconData icon,
      Color color,
      VoidCallback onPressed) {
    // Determine if this is the current game to highlight it
    bool isCurrentGame = false;
    if (label == 'Quiz' && this is _QuizGameState ||
        label == 'Memory' && this is _MemoryMatchGameState ||
        label == 'Puzzle' && this is _PuzzleSliderGameState ||
        label == 'Sound' && this is _SoundMatchGameState) {
      isCurrentGame = true;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: isCurrentGame ? color.withOpacity(0.2) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: IconButton(
            icon: Icon(icon),
            color: color,
            onPressed: isCurrentGame ? null : onPressed,
            tooltip: '$label Game',
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'OpenDyslexic',
            fontSize: 12,
            color: isCurrentGame ? color : Colors.grey,
            fontWeight: isCurrentGame ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

// Memory Match Game
class MemoryMatchGame extends StatefulWidget {
  @override
  _MemoryMatchGameState createState() => _MemoryMatchGameState();
}

class _MemoryMatchGameState extends State<MemoryMatchGame> {
  final int _gridSize = 4; // 4x4 grid
  late List<String> _cards;
  List<int> _flippedCards = [];
  List<int> _matchedCards = [];
  int _moves = 0;
  bool _isProcessing = false;
  final AudioPlayer _audioPlayer = AudioPlayer();
  late ConfettiController _confettiController;

  // List of emojis that are visually distinct and recognizable
  final List<String> _emojis = [
    '🐶', '🐱', '🐭', '🐹',
    '🐰', '🦊', '🐻', '🐼',
    '🦁', '🐯', '🐨', '🐸',
    '🐵', '🦄', '🐙', '🦋',
  ];

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    _initializeGame();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _initializeGame() {
    // Take only needed emojis for the grid size
    final neededPairs = (_gridSize * _gridSize) ~/ 2;
    final gameEmojis = _emojis.take(neededPairs).toList();

    // Create pairs of each emoji
    _cards = [...gameEmojis, ...gameEmojis];

    // Shuffle the cards
    _cards.shuffle();

    // Reset game state
    _flippedCards = [];
    _matchedCards = [];
    _moves = 0;
    _isProcessing = false;
  }

  void _onCardTap(int index) {
    // Prevent tapping if already processing a match or card is already flipped/matched
    if (_isProcessing ||
        _flippedCards.contains(index) ||
        _matchedCards.contains(index)) {
      return;
    }

    _playSound('card_flip.mp3');

    setState(() {
      // Add the card to flipped cards
      _flippedCards.add(index);

      // If we have 2 cards flipped, check for a match
      if (_flippedCards.length == 2) {
        _moves++;
        _isProcessing = true;

        // Check if the cards match
        if (_cards[_flippedCards[0]] == _cards[_flippedCards[1]]) {
          // Match found
          Future.delayed(const Duration(milliseconds: 500), () {
            setState(() {
              _matchedCards.addAll(_flippedCards);
              _flippedCards = [];
              _isProcessing = false;

              // Play success sound
              _playSound('match_success.mp3');

              // Check if game is complete
              if (_matchedCards.length == _cards.length) {
                _confettiController.play();
                _playSound('game_complete.mp3');
              }
            });
          });
        } else {
          // No match, flip cards back
          Future.delayed(const Duration(milliseconds: 1000), () {
            setState(() {
              _flippedCards = [];
              _isProcessing = false;

              // Play error sound
              _playSound('match_fail.mp3');
            });
          });
        }
      }
    });
  }

  void _playSound(String sound) async {
    await _audioPlayer.play(AssetSource(sound));
  }

  void _resetGame() {
    setState(() {
      _initializeGame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Memory Match',
          style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 26),
        ),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('How to Play', style: TextStyle(fontFamily: 'OpenDyslexic')),
                  content: const Text(
                    'Flip cards to find matching pairs. Remember where each card is located!',
                    style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 18),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('OK', style: TextStyle(fontFamily: 'OpenDyslexic')),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange.shade200, Colors.yellow.shade200],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildInfoCard('Moves', _moves.toString(), Icons.swap_horiz),
                      _buildInfoCard('Matches', '${_matchedCards.length ~/ 2}/${_cards.length ~/ 2}', Icons.check_circle),
                    ],
                  ),
                ),
                Expanded(
                  child: _matchedCards.length == _cards.length
                      ? _buildGameCompletedView()
                      : _buildGameGrid(),
                ),
              ],
            ),
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            particleDrag: 0.05,
            emissionFrequency: 0.05,
            numberOfParticles: 30,
            colors: const [Colors.red, Colors.blue, Colors.green, Colors.yellow, Colors.purple],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _resetGame,
        backgroundColor: Colors.orange,
        child: const Icon(Icons.refresh),
        tooltip: 'Start New Game',
      ),
      bottomNavigationBar: _buildGameNavigationBar(context),
    );
  }

  Widget _buildInfoCard(String title, String value, IconData icon) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.orange, size: 28),
            const SizedBox(width: 10),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'OpenDyslexic',
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontFamily: 'OpenDyslexic',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameGrid() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: AspectRatio(
        aspectRatio: 1.0,
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: _gridSize,
            crossAxisSpacing: 10.0,
            mainAxisSpacing: 10.0,
          ),
          itemCount: _cards.length,
          itemBuilder: (context, index) {
            bool isFlipped = _flippedCards.contains(index);
            bool isMatched = _matchedCards.contains(index);

            return _buildCard(index, isFlipped, isMatched);
          },
        ),
      ),
    );
  }

  Widget _buildCard(int index, bool isFlipped, bool isMatched) {
    return GestureDetector(
      onTap: () => _onCardTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        transformAlignment: Alignment.center,
        transform: isFlipped || isMatched
            ? Matrix4.identity()
            : (Matrix4.identity()..rotateY(math.pi)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: isMatched ? Colors.green.shade200 : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              offset: const Offset(0, 3),
              blurRadius: 5,
            ),
          ],
        ),
        child: isFlipped || isMatched
            ? Center(
          child: Text(
            _cards[index],
            style: const TextStyle(
              fontSize: 40,
            ),
          ),
        )
            : Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [Colors.orange.shade400, Colors.orange.shade700],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.question_mark,
              size: 40,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGameCompletedView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Excellent Job!',
            style: TextStyle(
              fontFamily: 'OpenDyslexic',
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.deepOrange,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'You found all matches in $_moves moves',
            style: const TextStyle(
              fontFamily: 'OpenDyslexic',
              fontSize: 24,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _resetGame,
                icon: const Icon(Icons.refresh),
                label: const Text(
                  'Play Again',
                  style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 22),
                ),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.home),
                label: const Text(
                  'Home',
                  style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 22),
                ),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGameNavigationBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 5,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavButton(
              context,
              'Quiz',
              Icons.quiz,
              Colors.green,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => QuizGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Memory',
              Icons.grid_view,
              Colors.orange,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => MemoryMatchGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Puzzle',
              Icons.extension,
              Colors.red,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => PuzzleSliderGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Sound',
              Icons.music_note,
              Colors.blue,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SoundMatchGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Home',
              Icons.home,
              Colors.purple,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => GameHub()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(
      BuildContext context,
      String label,
      IconData icon,
      Color color,
      VoidCallback onPressed) {
    // Determine if this is the current game to highlight it
    bool isCurrentGame = false;
    if (label == 'Quiz' && this is _QuizGameState ||
        label == 'Memory' && this is _MemoryMatchGameState ||
        label == 'Puzzle' && this is _PuzzleSliderGameState ||
        label == 'Sound' && this is _SoundMatchGameState) {
      isCurrentGame = true;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: isCurrentGame ? color.withOpacity(0.2) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: IconButton(
            icon: Icon(icon),
            color: color,
            onPressed: isCurrentGame ? null : onPressed,
            tooltip: '$label Game',
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'OpenDyslexic',
            fontSize: 12,
            color: isCurrentGame ? color : Colors.grey,
            fontWeight: isCurrentGame ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

// Puzzle Slider Game
class PuzzleSliderGame extends StatefulWidget {
  @override
  _PuzzleSliderGameState createState() => _PuzzleSliderGameState();
}

class _PuzzleSliderGameState extends State<PuzzleSliderGame> {
  int _gridSize = 3; // 3x3 puzzle grid
  late List<int> _tiles;
  int _emptyTileIndex = 8; // Bottom right is empty by default
  int _moveCount = 0;
  bool _gameComplete = false;
  final AudioPlayer _audioPlayer = AudioPlayer();
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _initializeGame();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _initializeGame() {
    // Create ordered tiles
    _tiles = List.generate(_gridSize * _gridSize, (index) => index);
    _emptyTileIndex = _gridSize * _gridSize - 1;

    // Shuffle tiles to create a solvable puzzle
    _shuffleTiles();

    // Reset game state
    _moveCount = 0;
    _gameComplete = false;
  }

  void _shuffleTiles() {
    // Start with a solved puzzle
    _tiles = List.generate(_gridSize * _gridSize, (index) => index);
    _emptyTileIndex = _gridSize * _gridSize - 1;

    // Make a series of valid moves to shuffle
    // This ensures the puzzle is solvable
    final random = math.Random();
    for (int i = 0; i < 200; i++) {
      // Get indices of tiles that can move into the empty space
      List<int> validMoves = _getValidMoves();
      if (validMoves.isNotEmpty) {
        // Choose a random valid move
        int tileToMove = validMoves[random.nextInt(validMoves.length)];
        // Swap with empty space
        _swapTiles(tileToMove, _emptyTileIndex);
      }
    }
  }

  List<int> _getValidMoves() {
    List<int> validMoves = [];

    // Check above
    if (_emptyTileIndex >= _gridSize) {
      validMoves.add(_emptyTileIndex - _gridSize);
    }

    // Check below
    if (_emptyTileIndex < _tiles.length - _gridSize) {
      validMoves.add(_emptyTileIndex + _gridSize);
    }

    // Check left
    if (_emptyTileIndex % _gridSize != 0) {
      validMoves.add(_emptyTileIndex - 1);
    }

    // Check right
    if (_emptyTileIndex % _gridSize != _gridSize - 1) {
      validMoves.add(_emptyTileIndex + 1);
    }

    return validMoves;
  }

  void _swapTiles(int tileIndex, int emptyIndex) {
    final temp = _tiles[tileIndex];
    _tiles[tileIndex] = _tiles[emptyIndex];
    _tiles[emptyIndex] = temp;
    _emptyTileIndex = tileIndex;
  }

  void _onTileTapped(int index) {
    if (_gameComplete) return;

    // Check if the tapped tile can move
    if (_canMoveTile(index)) {
      _playSound('tile_move.mp3');

      setState(() {
        // Swap tiles
        _swapTiles(index, _emptyTileIndex);
        _moveCount++;

        // Check if puzzle is solved
        _checkGameCompletion();
      });
    } else {
      _playSound('invalid_move.mp3');
    }
  }

  bool _canMoveTile(int tileIndex) {
    // Check if tileIndex is adjacent to emptyTileIndex

    // Same row and adjacent column
    if (tileIndex ~/ _gridSize == _emptyTileIndex ~/ _gridSize &&
        (tileIndex - _emptyTileIndex).abs() == 1) {
      return true;
    }

    // Same column and adjacent row
    if (tileIndex % _gridSize == _emptyTileIndex % _gridSize &&
        (tileIndex - _emptyTileIndex).abs() == _gridSize) {
      return true;
    }

    return false;
  }

  void _checkGameCompletion() {
    // Check if all tiles are in order except the last one (which should be empty)
    bool isSolved = true;
    for (int i = 0; i < _tiles.length - 1; i++) {
      if (_tiles[i] != i) {
        isSolved = false;
        break;
      }
    }

    if (isSolved && _tiles.last == _tiles.length - 1) {
      _gameComplete = true;
      _confettiController.play();
      _playSound('puzzle_complete.mp3');
    }
  }

  void _playSound(String sound) async {
    await _audioPlayer.play(AssetSource(sound));
  }

  void _resetGame() {
    setState(() {
      _initializeGame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Puzzle Slider',
          style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 26),
        ),
        backgroundColor: Colors.red,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('How to Play', style: TextStyle(fontFamily: 'OpenDyslexic')),
                  content: const Text(
                    'Tap tiles next to the empty space to move them. Arrange all numbers in order to win!',
                    style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 18),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('OK', style: TextStyle(fontFamily: 'OpenDyslexic')),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.red.shade200, Colors.orange.shade200],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                          child: Column(
                            children: [
                              const Text(
                                'Moves',
                                style: TextStyle(
                                  fontFamily: 'OpenDyslexic',
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                '$_moveCount',
                                style: const TextStyle(
                                  fontFamily: 'OpenDyslexic',
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          const Text(
                            'Grid Size: ',
                            style: TextStyle(
                              fontFamily: 'OpenDyslexic',
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          DropdownButton<int>(
                            value: _gridSize,
                            items: [2, 3, 4].map((size) {
                              return DropdownMenuItem<int>(
                                value: size,
                                child: Text(
                                  '$size x $size',
                                  style: const TextStyle(
                                    fontFamily: 'OpenDyslexic',
                                    fontSize: 18,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: _gameComplete ? null : (value) {
                              setState(() {
                                _gridSize = value!;
                                _initializeGame();
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _gameComplete
                      ? _buildGameCompletedView()
                      : _buildPuzzleGrid(),
                ),
              ],
            ),
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            particleDrag: 0.05,
            emissionFrequency: 0.05,
            numberOfParticles: 30,
            colors: const [Colors.red, Colors.blue, Colors.green, Colors.yellow, Colors.purple],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _resetGame,
        backgroundColor: Colors.red,
        child: const Icon(Icons.refresh),
        tooltip: 'New Puzzle',
      ),
      bottomNavigationBar: _buildGameNavigationBar(context),
    );
  }

  Widget _buildPuzzleGrid() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: AspectRatio(
        aspectRatio: 1.0,
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: _gridSize,
            crossAxisSpacing: 8.0,
            mainAxisSpacing: 8.0,
          ),
          itemCount: _tiles.length,
          itemBuilder: (context, index) {
            final tileNumber = _tiles[index];
            return _buildTile(index, tileNumber);
          },
        ),
      ),
    );
  }

  Widget _buildTile(int index, int tileNumber) {
    final isEmptyTile = tileNumber == _gridSize * _gridSize - 1;

    return GestureDetector(
      onTap: () => _onTileTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isEmptyTile
              ? Colors.transparent
              : (tileNumber == index ? Colors.green.shade300 : Colors.red.shade300),
          borderRadius: BorderRadius.circular(12),
          boxShadow: isEmptyTile
              ? null
              : [
            BoxShadow(
              color: Colors.black26,
              offset: const Offset(0, 3),
              blurRadius: 5,
            ),
          ],
        ),
        child: isEmptyTile
            ? Container()
            : Center(
          child: Text(
            '${tileNumber + 1}',
            style: const TextStyle(
              fontFamily: 'OpenDyslexic',
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGameCompletedView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Puzzle Solved!',
            style: TextStyle(
              fontFamily: 'OpenDyslexic',
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'You completed the puzzle in $_moveCount moves',
            style: const TextStyle(
              fontFamily: 'OpenDyslexic',
              fontSize: 24,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _resetGame,
                icon: const Icon(Icons.refresh),
                label: const Text(
                  'Play Again',
                  style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 22),
                ),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.home),
                label: const Text(
                  'Home',
                  style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 22),
                ),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGameNavigationBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 5,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavButton(
              context,
              'Quiz',
              Icons.quiz,
              Colors.green,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => QuizGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Memory',
              Icons.grid_view,
              Colors.orange,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => MemoryMatchGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Puzzle',
              Icons.extension,
              Colors.red,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => PuzzleSliderGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Sound',
              Icons.music_note,
              Colors.blue,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SoundMatchGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Home',
              Icons.home,
              Colors.purple,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => GameHub()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(
      BuildContext context,
      String label,
      IconData icon,
      Color color,
      VoidCallback onPressed) {
    // Determine if this is the current game to highlight it
    bool isCurrentGame = false;
    if (label == 'Quiz' && this is _QuizGameState ||
        label == 'Memory' && this is _MemoryMatchGameState ||
        label == 'Puzzle' && this is _PuzzleSliderGameState ||
        label == 'Sound' && this is _SoundMatchGameState) {
      isCurrentGame = true;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: isCurrentGame ? color.withOpacity(0.2) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: IconButton(
            icon: Icon(icon),
            color: color,
            onPressed: isCurrentGame ? null : onPressed,
            tooltip: '$label Game',
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'OpenDyslexic',
            fontSize: 12,
            color: isCurrentGame ? color : Colors.grey,
            fontWeight: isCurrentGame ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

// Sound Match Game
class SoundMatchGame extends StatefulWidget {
  @override
  _SoundMatchGameState createState() => _SoundMatchGameState();
}

class _SoundMatchGameState extends State<SoundMatchGame> {
  int _level = 1;
  int _score = 0;
  bool _isPlaying = false;
  List<String> _currentSequence = [];
  List<String> _playerSequence = [];
  bool _gameOver = false;
  final AudioPlayer _audioPlayer = AudioPlayer();
  late ConfettiController _confettiController;

  // Sounds mapped to colors
  final Map<String, Color> _sounds = {
    'red': Colors.red,
    'blue': Colors.blue,
    'green': Colors.green,
    'yellow': Colors.yellow,
  };

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    _startNewGame();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _startNewGame() {
    setState(() {
      _level = 1;
      _score = 0;
      _gameOver = false;
      _generateSequence();
    });
  }

  void _generateSequence() {
    setState(() {
      _isPlaying = true;
      _playerSequence = [];
      _currentSequence = [];

      // Generate a sequence based on the current level
      final random = math.Random();
      for (int i = 0; i < _level + 1; i++) {
        _currentSequence.add(_sounds.keys.elementAt(random.nextInt(_sounds.length)));
      }
    });

    // Play the sequence with a delay
    _playSequence();
  }

  Future<void> _playSequence() async {
    // Add a delay before starting
    await Future.delayed(const Duration(milliseconds: 500));

    // Play each sound in the sequence with a delay
    for (String sound in _currentSequence) {
      if (mounted) {
        setState(() {
          _playSound(sound);
        });

        // Wait before playing the next sound
        await Future.delayed(const Duration(milliseconds: 800));
      }
    }

    // Allow player to repeat sequence
    if (mounted) {
      setState(() {
        _isPlaying = false;
      });
    }
  }

  void _playSound(String sound) async {
    await _audioPlayer.play(AssetSource('$sound.mp3'));
  }

  void _onColorPressed(String color) {
    if (_isPlaying || _gameOver) return;

    // Play the sound
    _playSound(color);

    setState(() {
      _playerSequence.add(color);

      // Check if the move is correct
      int index = _playerSequence.length - 1;
      if (_playerSequence[index] != _currentSequence[index]) {
        // Wrong move
        _gameOver = true;
        _playSound('wrong.mp3');
        return;
      }

      // Check if the sequence is complete
      if (_playerSequence.length == _currentSequence.length) {
        // Player completed the sequence correctly
        _score += _level * 10;
        _level++;
        _playSound('correct.mp3');

        if (_level > 10) {
          // Game completed at level 10
          _gameOver = true;
          _confettiController.play();
        } else {
          // Move to next level
          Future.delayed(const Duration(seconds: 1), () {
            if (mounted) {
              _generateSequence();
            }
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Sound Match',
          style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 26),
        ),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('How to Play', style: TextStyle(fontFamily: 'OpenDyslexic')),
                  content: const Text(
                    'Listen to the sequence of sounds and colors, then repeat it by pressing the buttons in the same order.',
                    style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 18),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('OK', style: TextStyle(fontFamily: 'OpenDyslexic')),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade200, Colors.purple.shade200],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildInfoCard('Level', _level.toString(), Icons.trending_up),
                        _buildInfoCard('Score', _score.toString(), Icons.emoji_events),
                      ],
                    ),
                  ),
                  if (_gameOver) _buildGameOverView() else _buildGameContent(),
                ],
              ),
            ),
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            particleDrag: 0.05,
            emissionFrequency: 0.05,
            numberOfParticles: 30,
            colors: const [Colors.red, Colors.blue, Colors.green, Colors.yellow, Colors.purple],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _isPlaying ? null : () => _playSequence(),
        backgroundColor: Colors.blue,
        child: const Icon(Icons.replay),
        tooltip: 'Replay Sequence',
      ),
      bottomNavigationBar: _buildGameNavigationBar(context),
    );
  }

  Widget _buildInfoCard(String title, String value, IconData icon) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.blue, size: 28),
            const SizedBox(width: 10),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'OpenDyslexic',
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontFamily: 'OpenDyslexic',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameContent() {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _isPlaying ? 'Listen carefully...' : 'Your turn! Repeat the sequence',
            style: const TextStyle(
              fontFamily: 'OpenDyslexic',
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              children: _sounds.entries.map((entry) {
                final isCurrentlyPlaying = _isPlaying &&
                    _currentSequence.isNotEmpty &&
                    _currentSequence[_currentSequence.length - 1] == entry.key;

                return _buildColorButton(entry.key, entry.value, isCurrentlyPlaying);
              }).toList(),
            ),
          ),
          const SizedBox(height: 40),
          if (!_isPlaying && _playerSequence.isNotEmpty)
            Text(
              'Progress: ${_playerSequence.length}/${_currentSequence.length}',
              style: const TextStyle(
                fontFamily: 'OpenDyslexic',
                fontSize: 18,
                color: Colors.white,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildColorButton(String sound, Color color, bool isHighlighted) {
    return GestureDetector(
      onTap: () => _onColorPressed(sound),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: isHighlighted ? color : color.withOpacity(0.7),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: isHighlighted ? color.withOpacity(0.8) : Colors.black26,
              offset: const Offset(0, 4),
              blurRadius: isHighlighted ? 10 : 5,
              spreadRadius: isHighlighted ? 2 : 0,
            ),
          ],
        ),
        child: Center(
          child: Icon(
            sound == 'red' ? Icons.music_note :
            sound == 'blue' ? Icons.music_video :
            sound == 'green' ? Icons.audiotrack :
            Icons.surround_sound,
            size: 60,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildGameOverView() {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _level > 10 ? 'You Win!' : 'Game Over!',
              style: TextStyle(
                fontFamily: 'OpenDyslexic',
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: _level > 10 ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              _level > 10
                  ? 'Congratulations! You completed all levels!'
                  : 'You reached level $_level',
              style: const TextStyle(
                fontFamily: 'OpenDyslexic',
                fontSize: 24,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Text(
              'Final Score: $_score',
              style: const TextStyle(
                fontFamily: 'OpenDyslexic',
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _startNewGame,
                  icon: const Icon(Icons.refresh),
                  label: const Text(
                    'Play Again',
                    style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 22),
                  ),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.home),
                  label: const Text(
                    'Home',
                    style: TextStyle(fontFamily: 'OpenDyslexic', fontSize: 22),
                  ),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.purple,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameNavigationBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 5,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavButton(
              context,
              'Quiz',
              Icons.quiz,
              Colors.green,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => QuizGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Memory',
              Icons.grid_view,
              Colors.orange,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => MemoryMatchGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Puzzle',
              Icons.extension,
              Colors.red,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => PuzzleSliderGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Sound',
              Icons.music_note,
              Colors.blue,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SoundMatchGame()),
              ),
            ),
            _buildNavButton(
              context,
              'Home',
              Icons.home,
              Colors.purple,
                  () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => GameHub()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(
      BuildContext context,
      String label,
      IconData icon,
      Color color,
      VoidCallback onPressed) {
    // Determine if this is the current game to highlight it
    bool isCurrentGame = false;
    if (label == 'Quiz' && this is _QuizGameState ||
        label == 'Memory' && this is _MemoryMatchGameState ||
        label == 'Puzzle' && this is _PuzzleSliderGameState ||
        label == 'Sound' && this is _SoundMatchGameState) {
      isCurrentGame = true;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: isCurrentGame ? color.withOpacity(0.2) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: IconButton(
            icon: Icon(icon),
            color: color,
            onPressed: isCurrentGame ? null : onPressed,
            tooltip: '$label Game',
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'OpenDyslexic',
            fontSize: 12,
            color: isCurrentGame ? color : Colors.grey,
            fontWeight: isCurrentGame ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}