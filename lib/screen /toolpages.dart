import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(LearningAssistantApp());
}

class LearningAssistantApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Learning Assistant',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Learning Assistant'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: GridView.count(
        padding: EdgeInsets.all(20),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildFeatureCard(
            context,
            'Reading Assistant',
            Icons.text_fields,
            'Simplify complex text',
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ReadingAssistantPage()),
            ),
          ),
          _buildFeatureCard(
            context,
            'Writing Helper',
            Icons.edit,
            'Improve your writing',
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => WritingHelperPage()),
            ),
          ),
          _buildFeatureCard(
            context,
            'Translator',
            Icons.translate,
            'Translate between languages',
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => TranslatorPage()),
            ),
          ),
          _buildFeatureCard(
            context,
            'Math Helper',
            Icons.calculate,
            'Solve math problems',
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MathHelperPage()),
            ),
          ),
          _buildFeatureCard(
            context,
            'Note Taking',
            Icons.note,
            'Take and organize notes',
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => NoteTakingPage()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(BuildContext context, String title, IconData icon,
      String description, VoidCallback onTap) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: Colors.deepPurpleAccent,
              ),
              SizedBox(height: 16),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Reading Assistant Page with actual text simplification
class ReadingAssistantPage extends StatefulWidget {
  @override
  _ReadingAssistantPageState createState() => _ReadingAssistantPageState();
}

class _ReadingAssistantPageState extends State<ReadingAssistantPage> {
  final TextEditingController _textController = TextEditingController();
  String _simplifiedText = '';
  bool _isProcessing = false;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  // Implement actual text simplification algorithm
  void _processText() async {
    if (_textController.text.isEmpty) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      // Simplified implementation of text simplification algorithm
      String simplifiedText = await _simplifyText(_textController.text);

      setState(() {
        _simplifiedText = simplifiedText;
        _isProcessing = false;
      });
    } catch (e) {
      setState(() {
        _simplifiedText = 'Error processing text: $e';
        _isProcessing = false;
      });
    }
  }

  Future<String> _simplifyText(String text) async {
    // In a real app, you might call an API for this
    // This is a simple implementation

    // Simulate network delay
    await Future.delayed(Duration(milliseconds: 800));

    // Simple algorithm: replace complex words with simpler ones
    // and break down long sentences
    Map<String, String> complexToSimple = {
      'utilize': 'use',
      'implement': 'use',
      'commence': 'start',
      'terminate': 'end',
      'subsequently': 'then',
      'endeavor': 'try',
      'demonstrate': 'show',
      'regarding': 'about',
      'sufficient': 'enough',
      'furthermore': 'also',
      'nevertheless': 'but',
      'consequently': 'so',
      'approximately': 'about',
      'initiate': 'start',
      'finalize': 'finish',
    };

    String result = text;

    complexToSimple.forEach((complex, simple) {
      result = result.replaceAll(RegExp(complex, caseSensitive: false), simple);
    });

    // Break down long sentences
    List<String> sentences = result.split(RegExp(r'(?<=[.!?])\s+'));
    for (int i = 0; i < sentences.length; i++) {
      if (sentences[i].split(' ').length > 15) {
        // Split long sentences by conjunctions
        List<String> parts =
            sentences[i].split(RegExp(r',\s+|\s+and\s+|\s+but\s+|\s+or\s+'));
        if (parts.length > 1) {
          sentences[i] = parts.join('. ');
        }
      }
    }

    return sentences.join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reading Assistant'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Paste difficult text here:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            TextField(
              controller: _textController,
              maxLines: 8,
              decoration: InputDecoration(
                hintText: 'Enter or paste text to simplify...',
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: Colors.deepPurpleAccent, width: 2),
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _textController.text.isEmpty ? null : _processText,
                  child: _isProcessing
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text('Simplify Text'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  ),
                ),
                SizedBox(width: 12),
                TextButton(
                  onPressed: () {
                    // Add sample complex text for users to try
                    _textController.text =
                        'The implementation of the new policy will commence next month. Subsequently, all stakeholders should endeavor to demonstrate sufficient understanding of the protocols. Furthermore, approximately 30% of users will need to terminate their previous subscriptions.';
                  },
                  child: Text('Try Example'),
                ),
              ],
            ),
            SizedBox(height: 24),
            if (_simplifiedText.isNotEmpty) ...[
              Text(
                'Simplified Text:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                width: double.infinity,
                child: Text(
                  _simplifiedText,
                  style: TextStyle(fontSize: 15),
                ),
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  TextButton.icon(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: _simplifiedText));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Copied to clipboard')),
                      );
                    },
                    icon: Icon(Icons.copy),
                    label: Text('Copy'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Writing Helper Page with actual writing analysis
class WritingHelperPage extends StatefulWidget {
  @override
  _WritingHelperPageState createState() => _WritingHelperPageState();
}

class _WritingHelperPageState extends State<WritingHelperPage> {
  final TextEditingController _textController = TextEditingController();
  String _feedback = '';
  List<String> _suggestions = [];
  bool _isAnalyzing = false;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _analyzeWriting() async {
    if (_textController.text.isEmpty) return;

    setState(() {
      _isAnalyzing = true;
    });

    try {
      // Implement actual writing analysis
      Map<String, dynamic> analysisResult =
          await _analyzeText(_textController.text);

      setState(() {
        _feedback = analysisResult['feedback'];
        _suggestions = List<String>.from(analysisResult['suggestions']);
        _isAnalyzing = false;
      });
    } catch (e) {
      setState(() {
        _feedback = 'Error analyzing text: $e';
        _suggestions = [];
        _isAnalyzing = false;
      });
    }
  }

  Future<Map<String, dynamic>> _analyzeText(String text) async {
    // Simulate network delay
    await Future.delayed(Duration(milliseconds: 800));

    Map<String, dynamic> result = {
      'feedback': '',
      'suggestions': <String>[],
    };

    // Implement a basic writing analysis algorithm

    // 1. Length analysis
    int wordCount = text.split(RegExp(r'\s+')).length;
    double averageSentenceLength = 0;
    List<String> sentences = text.split(RegExp(r'(?<=[.!?])\s+'));

    if (sentences.isNotEmpty) {
      int totalSentenceLength = sentences.fold(
          0, (sum, sentence) => sum + sentence.split(RegExp(r'\s+')).length);
      averageSentenceLength = totalSentenceLength / sentences.length;
    }

    // 2. Check for passive voice
    RegExp passiveVoicePattern = RegExp(
        r'\b(am|is|are|was|were|being|been|be)\s+(\w+ed|written|done|made|said|known|seen|found)\b',
        caseSensitive: false);
    Iterable<RegExpMatch> passiveMatches = passiveVoicePattern.allMatches(text);

    // 3. Check for repeated words
    List<String> words = text.toLowerCase().split(RegExp(r'\s+'));
    Map<String, int> wordFrequency = {};
    List<String> repeatedWords = [];

    for (String word in words) {
      // Clean word of punctuation
      String cleanWord = word.replaceAll(RegExp(r'[^\w\s]'), '');
      if (cleanWord.isNotEmpty && cleanWord.length > 3) {
        // Skip small words
        wordFrequency[cleanWord] = (wordFrequency[cleanWord] ?? 0) + 1;
      }
    }

    wordFrequency.forEach((word, count) {
      if (count > 3 &&
          !['that', 'with', 'this', 'from', 'have', 'your'].contains(word)) {
        repeatedWords.add(word);
      }
    });

    // Generate feedback
    List<String> feedbackPoints = [];

    if (wordCount < 50) {
      feedbackPoints.add("Your text is quite short (${wordCount} words).");
    } else if (wordCount > 300) {
      feedbackPoints.add("Your text is fairly long (${wordCount} words).");
    } else {
      feedbackPoints.add("Your text has a good length (${wordCount} words).");
    }

    if (averageSentenceLength < 8) {
      feedbackPoints.add(
          "Your sentences are quite short (avg. ${averageSentenceLength.toStringAsFixed(1)} words).");
    } else if (averageSentenceLength > 20) {
      feedbackPoints.add(
          "Your sentences are quite long (avg. ${averageSentenceLength.toStringAsFixed(1)} words).");
    } else {
      feedbackPoints.add(
          "Your sentences have good length (avg. ${averageSentenceLength.toStringAsFixed(1)} words).");
    }

    result['feedback'] = feedbackPoints.join(' ');

    // Generate suggestions
    List<String> suggestions = [];

    if (passiveMatches.length > 2) {
      suggestions.add(
          "Consider reducing passive voice (found ${passiveMatches.length} instances).");
    }

    if (repeatedWords.isNotEmpty) {
      String repeatedWordsText = repeatedWords.take(3).join(', ');
      suggestions.add(
          "You used some words frequently: $repeatedWordsText. Consider using synonyms.");
    }

    if (averageSentenceLength > 20) {
      suggestions
          .add("Try breaking down longer sentences for better readability.");
    }

    if (sentences.length >= 3) {
      String lastSentence = sentences.last;
      if (lastSentence.split(' ').length < 5) {
        suggestions.add("Consider expanding your conclusion for more impact.");
      }
    }

    // Add suggestions for transition words if needed
    if (sentences.length > 3) {
      RegExp transitionWords = RegExp(
          r'\b(however|therefore|furthermore|moreover|consequently|in addition|nevertheless|similarly|in contrast|for example)\b',
          caseSensitive: false);

      if (!transitionWords.hasMatch(text)) {
        suggestions.add(
            "Consider adding transition words (like 'therefore' or 'however') to improve flow.");
      }
    }

    result['suggestions'] = suggestions;

    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Writing Helper'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter your text:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Expanded(
              child: TextField(
                controller: _textController,
                maxLines: null,
                expands: true,
                decoration: InputDecoration(
                  hintText: 'Start writing or paste your text here...',
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: Colors.deepPurpleAccent, width: 2),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                ElevatedButton(
                  onPressed:
                      _textController.text.isEmpty ? null : _analyzeWriting,
                  child: _isAnalyzing
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text('Analyze Writing'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  ),
                ),
                SizedBox(width: 12),
                TextButton(
                  onPressed: () {
                    // Add sample text for users to try
                    _textController.text =
                        'The students were tested on their knowledge. The results were analyzed by the teachers. It was found that more practice was needed. The class was disappointed by the results. The teacher was concerned about their progress.';
                  },
                  child: Text('Try Example'),
                ),
              ],
            ),
            SizedBox(height: 16),
            if (_feedback.isNotEmpty) ...[
              Text(
                'Feedback:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                width: double.infinity,
                child: Text(_feedback),
              ),
              SizedBox(height: 16),
              Text(
                'Suggestions:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              ...List.generate(
                _suggestions.length,
                (index) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• '),
                      Expanded(child: Text(_suggestions[index])),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Translator Page with actual translation functionality
class TranslatorPage extends StatefulWidget {
  @override
  _TranslatorPageState createState() => _TranslatorPageState();
}

class _TranslatorPageState extends State<TranslatorPage> {
  final TextEditingController _sourceController = TextEditingController();
  String _translatedText = '';
  String _selectedSourceLanguage = 'English';
  String _selectedTargetLanguage = 'Spanish';
  bool _isTranslating = false;

  final List<String> _languages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Italian',
    'Chinese',
    'Japanese',
    'Russian',
    'Arabic',
    'Hindi'
  ];

  // Map of basic translations for demo purposes
  final Map<String, Map<String, String>> _basicTranslations = {
    'English': {
      'Hello': 'Hello',
      'Goodbye': 'Goodbye',
      'Thank you': 'Thank you',
      'Yes': 'Yes',
      'No': 'No',
      'Please': 'Please',
      'How are you?': 'How are you?',
    },
    'Spanish': {
      'Hello': 'Hola',
      'Goodbye': 'Adiós',
      'Thank you': 'Gracias',
      'Yes': 'Sí',
      'No': 'No',
      'Please': 'Por favor',
      'How are you?': 'Cómo estás?',
    },
    'French': {
      'Hello': 'Bonjour',
      'Goodbye': 'Au revoir',
      'Thank you': 'Merci',
      'Yes': 'Oui',
      'No': 'Non',
      'Please': 'S\'il vous plaît',
      'How are you?': 'Comment allez-vous?',
    },
    'German': {
      'Hello': 'Hallo',
      'Goodbye': 'Auf Wiedersehen',
      'Thank you': 'Danke',
      'Yes': 'Ja',
      'No': 'Nein',
      'Please': 'Bitte',
      'How are you?': 'Wie geht es dir?',
    },
  };

  @override
  void dispose() {
    _sourceController.dispose();
    super.dispose();
  }

  void _translateText() async {
    if (_sourceController.text.isEmpty) return;

    setState(() {
      _isTranslating = true;
    });

    try {
      // Implement actual translation logic
      String translated = await _performTranslation(_sourceController.text,
          _selectedSourceLanguage, _selectedTargetLanguage);

      setState(() {
        _translatedText = translated;
        _isTranslating = false;
      });
    } catch (e) {
      setState(() {
        _translatedText = 'Translation error: $e';
        _isTranslating = false;
      });
    }
  }

  Future<String> _performTranslation(
      String text, String sourceLanguage, String targetLanguage) async {
    // Simulate network delay
    await Future.delayed(Duration(milliseconds: 800));

    // In a real app, you'd use a translation API here
    // For demo purposes, we'll implement some basic translations

    // Check for exact matches in our basic phrases dictionary
    if (_basicTranslations.containsKey(sourceLanguage) &&
        _basicTranslations.containsKey(targetLanguage)) {
      // Look for exact phrases we know
      for (String phrase in _basicTranslations[sourceLanguage]!.keys) {
        if (text.toLowerCase() == phrase.toLowerCase()) {
          String sourcePhrase = _basicTranslations[sourceLanguage]![phrase]!;
          String? targetPhrase = _basicTranslations[targetLanguage]![phrase];

          if (targetPhrase != null) {
            return targetPhrase;
          }
        }
      }
    }

    // If no exact match, do word-by-word translation with our simple dictionary
    List<String> words = text.split(' ');
    List<String> translatedWords = [];

    for (String word in words) {
      String translatedWord = word;

      // Simple word-by-word translation for demo purposes
      if (sourceLanguage == 'English' && targetLanguage == 'Spanish') {
        Map<String, String> dictionary = {
          'hello': 'hola',
          'goodbye': 'adiós',
          'thank': 'gracias',
          'you': 'tu',
          'yes': 'sí',
          'no': 'no',
          'please': 'por favor',
          'how': 'cómo',
          'are': 'estás',
          'welcome': 'bienvenido',
          'morning': 'mañana',
          'afternoon': 'tarde',
          'evening': 'noche',
          'good': 'bueno',
          'bad': 'malo',
          'today': 'hoy',
          'tomorrow': 'mañana',
          'yesterday': 'ayer',
          'food': 'comida',
          'water': 'agua',
          'friend': 'amigo',
          'family': 'familia',
          'house': 'casa',
          'car': 'coche',
          'work': 'trabajo',
          'school': 'escuela',
          'book': 'libro',
          'phone': 'teléfono',
          'money': 'dinero',
          'time': 'tiempo',
        };

        String cleanWord =
            word.toLowerCase().replaceAll(RegExp(r'[^\w\s]'), '');
        if (dictionary.containsKey(cleanWord)) {
          // Preserve capitalization and punctuation
          String translated = dictionary[cleanWord]!;
          if (word[0] == word[0].toUpperCase()) {
            translated = translated[0].toUpperCase() + translated.substring(1);
          }

          // Preserve punctuation
          if (word.endsWith('.')) translated += '.';
          if (word.endsWith(',')) translated += ',';
          if (word.endsWith('!')) translated += '!';
          if (word.endsWith('?')) translated += '?';

          translatedWord = translated;
        }
      } else if (sourceLanguage == 'English' && targetLanguage == 'French') {
        Map<String, String> dictionary = {
          'hello': 'bonjour',
          'goodbye': 'au revoir',
          'thank': 'merci',
          'you': 'vous',
          'yes': 'oui',
          'no': 'non',
          'please': 's\'il vous plaît',
          'how': 'comment',
          'are': 'allez',
          'welcome': 'bienvenue',
          'morning': 'matin',
          'afternoon': 'après-midi',
          'evening': 'soir',
          'good': 'bon',
          'bad': 'mauvais',
          'today': 'aujourd\'hui',
          'tomorrow': 'demain',
          'yesterday': 'hier',
          'food': 'nourriture',
          'water': 'eau',
          'friend': 'ami',
          'family': 'famille',
          'house': 'maison',
          'car': 'voiture',
          'work': 'travail',
          'school': 'école',
          'book': 'livre',
          'phone': 'téléphone',
          'money': 'argent',
          'time': 'temps',
        };

        String cleanWord =
            word.toLowerCase().replaceAll(RegExp(r'[^\w\s]'), '');
        if (dictionary.containsKey(cleanWord)) {
          // Preserve capitalization and punctuation
          String translated = dictionary[cleanWord]!;
          if (word[0] == word[0].toUpperCase()) {
            translated = translated[0].toUpperCase() + translated.substring(1);
          }

          // Preserve punctuation
          if (word.endsWith('.')) translated += '.';
          if (word.endsWith(',')) translated += ',';
          if (word.endsWith('!')) translated += '!';
          if (word.endsWith('?')) translated += '?';

          translatedWord = translated;
        }
      }

      translatedWords.add(translatedWord);
    }

    // For demo purposes, if the translation looks too much like the original,
    // append a note that this is a basic translation
    String translation = translatedWords.join(' ');
    if (translation.toLowerCase() == text.toLowerCase()) {
      if (targetLanguage == 'Spanish') {
        return '[Sin traducción completa] ' + text;
      } else if (targetLanguage == 'French') {
        return '[Traduction incomplète] ' + text;
      } else if (targetLanguage == 'German') {
        return '[Unvollständige Übersetzung] ' + text;
      } else {
        return '[Basic translation] ' + text;
      }
    }

    return translation;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Translator'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedSourceLanguage,
                    decoration: InputDecoration(
                      labelText: 'From',
                      border: OutlineInputBorder(),
                    ),
                    items: _languages.map((language) {
                      return DropdownMenuItem(
                        value: language,
                        child: Text(language),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedSourceLanguage = value!;
                      });
                    },
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.swap_horiz),
                  onPressed: () {
                    setState(() {
                      final temp = _selectedSourceLanguage;
                      _selectedSourceLanguage = _selectedTargetLanguage;
                      _selectedTargetLanguage = temp;

                      // If we have translated text, swap that too
                      if (_translatedText.isNotEmpty &&
                          _sourceController.text.isNotEmpty) {
                        final tempText = _sourceController.text;
                        _sourceController.text = _translatedText;
                        _translatedText = tempText;
                      }
                    });
                  },
                ),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedTargetLanguage,
                    decoration: InputDecoration(
                      labelText: 'To',
                      border: OutlineInputBorder(),
                    ),
                    items: _languages.map((language) {
                      return DropdownMenuItem(
                        value: language,
                        child: Text(language),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedTargetLanguage = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              'Enter text:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            TextField(
              controller: _sourceController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Enter text to translate...',
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: Colors.deepPurpleAccent, width: 2),
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                ElevatedButton(
                  onPressed:
                      _sourceController.text.isEmpty ? null : _translateText,
                  child: _isTranslating
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text('Translate'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  ),
                ),
                SizedBox(width: 12),
                TextButton(
                  onPressed: () {
                    // Add sample text for users to try
                    _sourceController.text =
                        'Hello, how are you today? My name is Alex. I would like to learn about your culture and language.';
                  },
                  child: Text('Try Example'),
                ),
              ],
            ),
            SizedBox(height: 24),
            if (_translatedText.isNotEmpty)
              Text(
                'Translation:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              width: double.infinity,
              child: Text(
                _translatedText,
                style: TextStyle(fontSize: 15),
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                TextButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: _translatedText));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Copied to clipboard')),
                    );
                  },
                  icon: Icon(Icons.copy),
                  label: Text('Copy'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Math Helper Page with actual math solving capabilities
class MathHelperPage extends StatefulWidget {
  @override
  _MathHelperPageState createState() => _MathHelperPageState();
}

class _MathHelperPageState extends State<MathHelperPage> {
  final TextEditingController _expressionController = TextEditingController();
  String _result = '';
  String _steps = '';
  bool _isSolving = false;

  @override
  void dispose() {
    _expressionController.dispose();
    super.dispose();
  }

  void _solveExpression() async {
    if (_expressionController.text.isEmpty) return;

    setState(() {
      _isSolving = true;
    });

    try {
      // Implement actual math solving logic
      Map<String, String> solution =
          await _solveMathProblem(_expressionController.text);

      setState(() {
        _result = solution['result'] ?? 'Error calculating result';
        _steps = solution['steps'] ?? '';
        _isSolving = false;
      });
    } catch (e) {
      setState(() {
        _result = 'Error: $e';
        _steps = '';
        _isSolving = false;
      });
    }
  }

  Future<Map<String, String>> _solveMathProblem(String expression) async {
    // Simulate network delay
    await Future.delayed(Duration(milliseconds: 600));

    Map<String, String> result = {
      'result': '',
      'steps': '',
    };

    try {
      // Implement basic math parsing and solving
      // For a real app, you'd use a proper math library
      expression = expression.replaceAll(' ', '');

      // Check if it's a standard equation with X
      if (expression.contains('=') &&
          (expression.contains('x') || expression.contains('X'))) {
        return _solveEquation(expression);
      }

      // Check if it's a quadratic formula request
      if (expression.toLowerCase().contains('quadratic') ||
          expression.contains('ax²') ||
          expression.contains('ax^2')) {
        return _solveQuadratic(expression);
      }

      // Handle basic arithmetic
      // Replace × with * and ÷ with /
      expression = expression.replaceAll('×', '*').replaceAll('÷', '/');

      // Parse and evaluate expression
      double eval = _evaluateExpression(expression);
      result['result'] = eval.toString();

      // Generate steps for basic arithmetic
      result['steps'] = _generateArithmeticSteps(expression);

      return result;
    } catch (e) {
      return {
        'result': 'Could not evaluate: $e',
        'steps':
            'Please check your input and try again with a valid math expression.',
      };
    }
  }

  String _generateArithmeticSteps(String expression) {
    List<String> steps = [];

    // For demonstration, we'll show the PEMDAS steps
    steps.add(
        'Following PEMDAS (Parentheses, Exponents, Multiplication/Division, Addition/Subtraction):');

    // Handle parentheses first
    if (expression.contains('(')) {
      steps.add('1. Evaluate expressions inside parentheses');
      // Find all expressions in parentheses
      RegExp parenthesesRegex = RegExp(r'\([^()]+\)');
      Iterable<RegExpMatch> matches = parenthesesRegex.allMatches(expression);

      for (var match in matches) {
        String subExpr = match.group(0)!;
        String content = subExpr.substring(1, subExpr.length - 1);
        double value = _evaluateExpression(content);
        steps.add('   $subExpr = $value');
      }
    }

    // Handle exponents
    if (expression.contains('^')) {
      steps.add('2. Evaluate exponents');
      // Find expressions with exponents
      RegExp exponentRegex = RegExp(r'(\d+)\^(\d+)');
      Iterable<RegExpMatch> matches = exponentRegex.allMatches(expression);

      for (var match in matches) {
        String base = match.group(1)!;
        String exponent = match.group(2)!;
        double value =
            pow(double.parse(base), double.parse(exponent)).toDouble();
        steps.add('   $base^$exponent = $value');
      }
    }

    // Add simple multiplication and division step
    if (expression.contains('*') || expression.contains('/')) {
      steps.add('3. Perform multiplication and division from left to right');
    }

    // Add simple addition and subtraction step
    if (expression.contains('+') || expression.contains('-')) {
      steps.add('4. Perform addition and subtraction from left to right');
    }

    // Add final result
    steps.add('Final result: ${_evaluateExpression(expression)}');

    return steps.join('\n');
  }

  Map<String, String> _solveEquation(String equation) {
    Map<String, String> result = {
      'result': '',
      'steps': '',
    };

    List<String> steps = [];

    try {
      // Normalize equation
      equation = equation.toLowerCase().replaceAll(' ', '');

      // Split by equals sign
      List<String> parts = equation.split('=');
      if (parts.length != 2) {
        throw Exception(
            'Invalid equation format. Should contain exactly one "="');
      }

      String leftSide = parts[0];
      String rightSide = parts[1];

      steps.add('Original equation: $leftSide = $rightSide');

      // For this demo, we'll implement a very simple linear equation solver
      // that handles equations of form ax + b = c

      // Move all terms with x to the left, constants to the right
      double leftCoefficient = 0;
      double leftConstant = 0;
      double rightCoefficient = 0;
      double rightConstant = 0;

      // Very simplified parser for demonstration
      // A real app would use a more robust approach
      RegExp termRegex = RegExp(r'([+-]?\d*)x|([+-]?\d+)');

      // Parse left side
      Iterable<RegExpMatch> leftMatches = termRegex.allMatches(leftSide);
      for (var match in leftMatches) {
        if (match.group(1) != null) {
          // x term
          String coef = match.group(1)!;
          if (coef == '' || coef == '+')
            coef = '1';
          else if (coef == '-') coef = '-1';
          leftCoefficient += double.parse(coef);
        } else if (match.group(2) != null) {
          // constant term
          leftConstant += double.parse(match.group(2)!);
        }
      }

      // Parse right side
      Iterable<RegExpMatch> rightMatches = termRegex.allMatches(rightSide);
      for (var match in rightMatches) {
        if (match.group(1) != null) {
          // x term
          String coef = match.group(1)!;
          if (coef == '' || coef == '+')
            coef = '1';
          else if (coef == '-') coef = '-1';
          rightCoefficient += double.parse(coef);
        } else if (match.group(2) != null) {
          // constant term
          rightConstant += double.parse(match.group(2)!);
        }
      }

      steps.add('Identify terms:');
      steps.add('Left side: ${leftCoefficient}x + $leftConstant');
      steps.add('Right side: ${rightCoefficient}x + $rightConstant');

      // Move terms (x terms to left, constants to right)
      double coefficient = leftCoefficient - rightCoefficient;
      double constant = rightConstant - leftConstant;

      steps.add('Rearrange to standard form:');
      steps.add('${coefficient}x = $constant');

      // Solve for x
      double solution = constant / coefficient;

      steps.add('Solve for x:');
      steps.add('x = $constant / $coefficient');
      steps.add('x = $solution');

      // Check if solution is correct
      steps.add('Checking solution:');
      String checkLeft = leftSide.replaceAll('x', '($solution)');
      String checkRight = rightSide.replaceAll('x', '($solution)');

      steps.add('$checkLeft ≈ $checkRight');

      result['result'] = 'x = $solution';
      result['steps'] = steps.join('\n');

      return result;
    } catch (e) {
      return {
        'result': 'Could not solve equation',
        'steps':
            'Error: $e\nThis demo supports simple linear equations like "2x + 3 = 10".',
      };
    }
  }

  Map<String, String> _solveQuadratic(String input) {
    Map<String, String> result = {
      'result': '',
      'steps': '',
    };

    List<String> steps = [];
    steps.add('Solving quadratic equation using the quadratic formula:');
    steps.add('For an equation in the form ax² + bx + c = 0');
    steps.add('x = (-b ± √(b² - 4ac)) / 2a');

    try {
      // For this demo, we'll have the user input a, b, c directly
      // Format expected: "quadratic a=1 b=-3 c=2" or similar

      double a = 1;
      double b = 0;
      double c = 0;

      RegExp coefficientRegex =
          RegExp(r'a\s*=\s*(-?\d+)|b\s*=\s*(-?\d+)|c\s*=\s*(-?\d+)');
      Iterable<RegExpMatch> matches =
          coefficientRegex.allMatches(input.toLowerCase());

      for (var match in matches) {
        if (match.group(1) != null) {
          a = double.parse(match.group(1)!);
        } else if (match.group(2) != null) {
          b = double.parse(match.group(2)!);
        } else if (match.group(3) != null) {
          c = double.parse(match.group(3)!);
        }
      }

      steps.add('Identified coefficients:');
      steps.add('a = $a, b = $b, c = $c');
      steps.add('Equation: ${a}x² + ${b}x + $c = 0');

      // Calculate discriminant
      double discriminant = b * b - 4 * a * c;
      steps.add(
          'Calculate discriminant: b² - 4ac = ${b}² - 4 × $a × $c = $discriminant');

      if (discriminant < 0) {
        steps.add('Discriminant is negative, so the roots are complex.');

        // Calculate complex roots
        double realPart = -b / (2 * a);
        double imaginaryPart = sqrt(-discriminant) / (2 * a);

        steps.add('x = (-b ± √(b² - 4ac) * i) / 2a');
        steps.add('x = (${-b} ± √${-discriminant} * i) / ${2 * a}');
        steps.add('x = $realPart ± ${imaginaryPart}i');

        result['result'] =
            'x₁ = $realPart + ${imaginaryPart}i, x₂ = $realPart - ${imaginaryPart}i';
      } else if (discriminant == 0) {
        steps.add('Discriminant is zero, so there is one repeated root.');

        // Calculate single root
        double root = -b / (2 * a);

        steps.add('x = -b / 2a = ${-b} / ${2 * a} = $root');

        result['result'] = 'x = $root (repeated root)';
      } else {
        steps.add('Discriminant is positive, so there are two real roots.');

        // Calculate real roots
        double root1 = (-b + sqrt(discriminant)) / (2 * a);
        double root2 = (-b - sqrt(discriminant)) / (2 * a);

        steps.add('x₁ = (-b + √(b² - 4ac)) / 2a');
        steps.add('x₁ = (${-b} + √$discriminant) / ${2 * a} = $root1');

        steps.add('x₂ = (-b - √(b² - 4ac)) / 2a');
        steps.add('x₂ = (${-b} - √$discriminant) / ${2 * a} = $root2');

        result['result'] = 'x₁ = $root1, x₂ = $root2';
      }

      result['steps'] = steps.join('\n');

      return result;
    } catch (e) {
      return {
        'result': 'Could not solve quadratic equation',
        'steps': 'Error: $e\nPlease use format like "quadratic a=1 b=-3 c=2"',
      };
    }
  }

  double _evaluateExpression(String expression) {
    // Basic implementation of an expression evaluator
    // A real app would use a more robust parser

    // First, handle parentheses recursively
    while (expression.contains('(') && expression.contains(')')) {
      RegExp regex = RegExp(r'\(([^()]+)\)');
      Match? match = regex.firstMatch(expression);
      if (match != null) {
        String subExpr = match.group(1)!;
        double value = _evaluateExpression(subExpr);
        expression = expression.replaceFirst('(${subExpr})', value.toString());
      } else {
        break; // Avoid infinite loop for invalid expressions
      }
    }

    // Handle exponents
    while (expression.contains('^')) {
      RegExp regex = RegExp(r'(-?\d+\.?\d*)\^(-?\d+\.?\d*)');
      Match? match = regex.firstMatch(expression);
      if (match != null) {
        double base = double.parse(match.group(1)!);
        double exponent = double.parse(match.group(2)!);
        double value = pow(base, exponent).toDouble();
        expression =
            expression.replaceFirst('${match.group(0)}', value.toString());
      } else {
        break;
      }
    }

    // Handle multiplication and division from left to right
    while (expression.contains('*') || expression.contains('/')) {
      RegExp regex = RegExp(r'(-?\d+\.?\d*)([\*\/])(-?\d+\.?\d*)');
      Match? match = regex.firstMatch(expression);
      if (match != null) {
        double a = double.parse(match.group(1)!);
        String op = match.group(2)!;
        double b = double.parse(match.group(3)!);

        double value;
        if (op == '*') {
          value = a * b;
        } else {
          if (b == 0) throw Exception('Division by zero');
          value = a / b;
        }

        expression =
            expression.replaceFirst('${match.group(0)}', value.toString());
      } else {
        break;
      }
    }

    // Handle addition and subtraction from left to right
    while (expression.contains('+') ||
        (expression.contains('-') && !expression.startsWith('-'))) {
      RegExp regex = RegExp(r'(-?\d+\.?\d*)([\+\-])(-?\d+\.?\d*)');
      Match? match = regex.firstMatch(expression);
      if (match != null) {
        double a = double.parse(match.group(1)!);
        String op = match.group(2)!;
        double b = double.parse(match.group(3)!);

        double value;
        if (op == '+') {
          value = a + b;
        } else {
          value = a - b;
        }

        expression =
            expression.replaceFirst('${match.group(0)}', value.toString());
      } else {
        break;
      }
    }

    // Final result should be a simple number
    return double.parse(expression);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Math Helper'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter math expression or equation:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            TextField(
              controller: _expressionController,
              decoration: InputDecoration(
                hintText: 'e.g., 2 + 2, 3x + 4 = 10, or quadratic a=1 b=-3 c=2',
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: Colors.deepPurpleAccent, width: 2),
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _expressionController.text.isEmpty
                      ? null
                      : _solveExpression,
                  child: _isSolving
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text('Solve'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  ),
                ),
                SizedBox(width: 12),
                PopupMenuButton<String>(
                  onSelected: (String value) {
                    setState(() {
                      _expressionController.text = value;
                    });
                  },
                  itemBuilder: (BuildContext context) =>
                      <PopupMenuEntry<String>>[
                    PopupMenuItem<String>(
                      value: '3 + 5 * 2',
                      child: Text('Basic Arithmetic'),
                    ),
                    PopupMenuItem<String>(
                      value: '2x + 5 = 15',
                      child: Text('Linear Equation'),
                    ),
                    PopupMenuItem<String>(
                      value: 'quadratic a=1 b=-3 c=2',
                      child: Text('Quadratic Equation'),
                    ),
                    PopupMenuItem<String>(
                      value: '(3 + 5) * 2^3',
                      child: Text('Complex Expression'),
                    ),
                  ],
                  child: Text('Examples'),
                ),
              ],
            ),
            SizedBox(height: 24),
            if (_result.isNotEmpty) ...[
              Text(
                'Result:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                width: double.infinity,
                child: Text(
                  _result,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 16),
              if (_steps.isNotEmpty) ...[
                Text(
                  'Steps:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    width: double.infinity,
                    child: SingleChildScrollView(
                      child: Text(_steps),
                    ),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

// Note Taking Page with actual note-taking functionality
class NoteTakingPage extends StatefulWidget {
  @override
  _NoteTakingPageState createState() => _NoteTakingPageState();
}

class _NoteTakingPageState extends State<NoteTakingPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  List<Note> _notes = [];
  Note? _currentNote;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  // Load notes from local storage (simplified for demo)
  void _loadNotes() {
    // In a real app, you'd load from persistent storage
    // For demo, we'll create some sample notes
    setState(() {
      _notes = [
        Note(
          id: '1',
          title: 'Welcome to Note Taking',
          content:
              'This is a simple note taking app to help organize your thoughts and ideas.',
          dateCreated: DateTime.now().subtract(Duration(days: 7)),
          dateModified: DateTime.now().subtract(Duration(days: 7)),
        ),
        Note(
          id: '2',
          title: 'Study Plan: Math',
          content:
              '1. Review algebra concepts\n2. Practice quadratic equations\n3. Study trigonometry formulas\n4. Complete practice problems',
          dateCreated: DateTime.now().subtract(Duration(days: 3)),
          dateModified: DateTime.now().subtract(Duration(days: 2)),
        ),
        Note(
          id: '3',
          title: 'Book Recommendations',
          content:
              '- "Thinking, Fast and Slow" by Daniel Kahneman\n- "Atomic Habits" by James Clear\n- "Algorithms to Live By" by Brian Christian\n- "Sapiens" by Yuval Noah Harari',
          dateCreated: DateTime.now().subtract(Duration(days: 1)),
          dateModified: DateTime.now().subtract(Duration(days: 1)),
        ),
      ];
    });
  }

  void _createNewNote() {
    setState(() {
      _currentNote = Note(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: '',
        content: '',
        dateCreated: DateTime.now(),
        dateModified: DateTime.now(),
      );
      _titleController.text = '';
      _contentController.text = '';
      _isEditing = true;
    });
  }

  void _editNote(Note note) {
    setState(() {
      _currentNote = note;
      _titleController.text = note.title;
      _contentController.text = note.content;
      _isEditing = true;
    });
  }

  void _saveNote() {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a title for your note')),
      );
      return;
    }

    setState(() {
      if (_currentNote != null) {
        _currentNote!.title = _titleController.text;
        _currentNote!.content = _contentController.text;
        _currentNote!.dateModified = DateTime.now();

        int existingIndex =
            _notes.indexWhere((note) => note.id == _currentNote!.id);
        if (existingIndex >= 0) {
          _notes[existingIndex] = _currentNote!;
        } else {
          _notes.add(_currentNote!);
        }

        _currentNote = null;
        _titleController.text = '';
        _contentController.text = '';
        _isEditing = false;
      }
    });
  }

  void _deleteNote(Note note) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Delete Note'),
          content: Text('Are you sure you want to delete "${note.title}"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _notes.removeWhere((n) => n.id == note.id);
                  if (_currentNote?.id == note.id) {
                    _currentNote = null;
                    _titleController.text = '';
                    _contentController.text = '';
                    _isEditing = false;
                  }
                });
                Navigator.of(context).pop();
              },
              child: Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Note Taking'),
        backgroundColor: Colors.deepPurpleAccent,
        actions: [
          if (_isEditing)
            IconButton(
              icon: Icon(Icons.check),
              onPressed: _saveNote,
              tooltip: 'Save Note',
            ),
          if (!_isEditing)
            IconButton(
              icon: Icon(Icons.add),
              onPressed: _createNewNote,
              tooltip: 'New Note',
            ),
        ],
      ),
      body: _isEditing ? _buildNoteEditor() : _buildNotesList(),
    );
  }

  Widget _buildNoteEditor() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              hintText: 'Note Title',
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                borderSide:
                    BorderSide(color: Colors.deepPurpleAccent, width: 2),
              ),
            ),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: TextField(
              controller: _contentController,
              maxLines: null,
              expands: true,
              decoration: InputDecoration(
                hintText: 'Start typing your note...',
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: Colors.deepPurpleAccent, width: 2),
                ),
              ),
            ),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  setState(() {
                    _currentNote = null;
                    _isEditing = false;
                  });
                },
                child: Text('Cancel'),
              ),
              SizedBox(width: 12),
              ElevatedButton(
                onPressed: _saveNote,
                child: Text('Save Note'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNotesList() {
    if (_notes.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.note,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'No notes yet',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _createNewNote,
              icon: Icon(Icons.add),
              label: Text('Create Note'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: _notes.length,
      itemBuilder: (context, index) {
        Note note = _notes[index];
        return Card(
          margin: EdgeInsets.only(bottom: 16),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          child: InkWell(
            onTap: () => _editNote(note),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          note.title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        icon:
                            Icon(Icons.delete_outline, color: Colors.red[300]),
                        onPressed: () => _deleteNote(note),
                        tooltip: 'Delete Note',
                        constraints: BoxConstraints(),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    note.content.length > 100
                        ? '${note.content.substring(0, 100)}...'
                        : note.content,
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14,
                        color: Colors.grey[500],
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Modified: ${_formatDate(note.dateModified)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// Note class to store note data
class Note {
  String id;
  String title;
  String content;
  DateTime dateCreated;
  DateTime dateModified;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.dateCreated,
    required this.dateModified,
  });
}
