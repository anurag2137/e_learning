import 'dart:typed_data';

import 'package:eplatform/screen%20/toolpages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'image_text.dart';
import 'game_screen.dart';

// Main Class for the Learning Platform
class DyslexiaLearningPlatform extends StatefulWidget {
  @override
  _DyslexiaLearningPlatformState createState() => _DyslexiaLearningPlatformState();
}

class _DyslexiaLearningPlatformState extends State<DyslexiaLearningPlatform> {
  final FlutterTts flutterTts = FlutterTts();
  final stt.SpeechToText speech = stt.SpeechToText();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    initializeSpeech();
  }

  void initializeSpeech() async {
    bool available = await speech.initialize();
    if (available) {
      setState(() {});
    }
  }

  void speak(String text) async {
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dyslexia Learning Platform', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurpleAccent,
        centerTitle: true,
        elevation: 0,
      ),
      drawer: _buildNavigationDrawer(),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeScreen(speak: speak),
          CourseLibraryScreen(),
          ToolsScreen(flutterTts: flutterTts, speech: speech),
          AssessmentScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.deepPurpleAccent,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'Courses',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build),
            label: 'Tools',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assessment),
            label: 'Assessment',
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.deepPurpleAccent,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dyslexia Learning',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Personalized Learning Experience',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 0);
            },
          ),
          ListTile(
            leading: Icon(Icons.book),
            title: Text('Course Library'),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 1);
            },
          ),
          ListTile(
            leading: Icon(Icons.build),
            title: Text('Learning Tools'),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 2);
            },
          ),
          ListTile(
            leading: Icon(Icons.assessment),
            title: Text('Assessment'),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 3);
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              // Navigate to settings screen
            },
          ),
          ListTile(
            leading: Icon(Icons.help),
            title: Text('Help & Support'),
            onTap: () {
              Navigator.pop(context);
              // Navigate to help screen
            },
          ),
        ],
      ),
    );
  }
}

// Home Screen showing featured lessons and progress
class HomeScreen extends StatelessWidget {
  final Function(String) speak;

  HomeScreen({required this.speak});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF8F9FF),
              Color(0xFFF0F3FF),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                _buildProgressSection(context),
                SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Featured Lessons',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF333333),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'See All',
                          style: TextStyle(
                            color: Colors.deepPurpleAccent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6),
                _buildFeaturedLessons(context),
                SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent Activities',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF333333),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'History',
                          style: TextStyle(
                            color: Colors.deepPurpleAccent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6),
                _buildRecentActivities(context),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Welcome Back, ',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  Text(
                    'Alex',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurpleAccent,
                    ),
                  ),
                  Text(
                    '!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4),
              Text(
                'Continue your learning journey',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF767676),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: IconButton(
              icon: Icon(Icons.notifications_none_rounded, color: Colors.deepPurpleAccent),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.deepPurpleAccent.shade100,
            Colors.deepPurpleAccent,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurpleAccent.withOpacity(0.3),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Your Progress',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  '45% Complete',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Stack(
            children: [
              Container(
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
              Container(
                height: 14,
                width: MediaQuery.of(context).size.width * 0.45,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.white.withOpacity(0.8), Colors.white],
                  ),
                  borderRadius: BorderRadius.circular(7),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildProgressStat('Lessons', '9/20', Colors.white),
              Container(height: 30, width: 1, color: Colors.white.withOpacity(0.3)),
              _buildProgressStat('Exercises', '15/30', Colors.white),
              Container(height: 30, width: 1, color: Colors.white.withOpacity(0.3)),
              _buildProgressStat('Quizzes', '3/7', Colors.white),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressStat(String title, String value, Color textColor) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        SizedBox(height: 5),
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: textColor.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedLessons(BuildContext context) {
    return Container(
      height: 240,
      child: ListView(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20),
        children: [
          _buildFeaturedLessonCard(
            context,
            'Phonics Fundamentals',
            'Chapter 1 • Lesson 2',
            'assets/lessons/phonics_lesson.jpg',
            'assets/dyslexia_demo_video.mp4',
            Colors.blueAccent,
            '20 min',
                () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LessonDetailScreen(
                    lessonTitle: 'Phonics Fundamentals',
                    chapterTitle: 'Chapter 1: Reading Basics',
                    lessonNumber: 2,
                    videoAsset: 'assets/dyslexia_demo_video.mp4',
                  ),
                ),
              );
            },
          ),
          _buildFeaturedLessonCard(
            context,
            'Word Recognition',
            'Chapter 2 • Lesson 1',
            'assets/lessons/word_recognition.jpg',
            'assets/dyslexia_demo_video1.mp4',
            Colors.orangeAccent,
            '15 min',
                () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LessonDetailScreen(
                    lessonTitle: 'Word Recognition',
                    chapterTitle: 'Chapter 2: Vocabulary Building',
                    lessonNumber: 1,
                    videoAsset: 'assets/dyslexia_demo_video1.mp4',
                  ),
                ),
              );
            },
          ),
          _buildFeaturedLessonCard(
            context,
            'Fluency Practice',
            'Chapter 3 • Lesson 4',
            'assets/lessons/fluency_practice.jpg',
            'assets/dyslexia_demo_video3.mp4',
            Colors.greenAccent,
            '25 min',
                () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LessonDetailScreen(
                    lessonTitle: 'Fluency Practice',
                    chapterTitle: 'Chapter 3: Reading Fluency',
                    lessonNumber: 4,
                    videoAsset: 'assets/dyslexia_demo_video3.mp4',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedLessonCard(
      BuildContext context,
      String title,
      String subtitle,
      String imageAsset,
      String videoAsset,
      Color accentColor,
      String duration,
      VoidCallback onTap,
      ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280,
        margin: EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 15,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  FutureBuilder(
                    future: _getVideoThumbnail(videoAsset),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        return Container(
                          height: 160,
                          width: double.infinity,
                          child: Image.memory(
                            snapshot.data!,
                            fit: BoxFit.cover,
                          ),
                        );
                      } else {
                        return Container(
                          height: 160,
                          width: double.infinity,
                          color: accentColor.withOpacity(0.2),
                          child: Center(
                            child: Icon(
                              Icons.play_circle_fill_rounded,
                              size: 50,
                              color: accentColor,
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            size: 14,
                            color: accentColor,
                          ),
                          SizedBox(width: 4),
                          Text(
                            duration,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: accentColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 50,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: accentColor,
                      ),
                      child: Icon(
                        Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF333333),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF767676),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper function to get video thumbnail
  Future<Uint8List?> _getVideoThumbnail(String videoPath) async {
    final uint8list = await VideoThumbnail.thumbnailData(
      video: videoPath,
      imageFormat: ImageFormat.JPEG,
      maxWidth: 280,
      quality: 50,
    );
    return uint8list;
  }

  Widget _buildRecentActivities(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildActivityItem(
            icon: Icons.play_circle_filled_rounded,
            title: 'Completed Lesson: Letter Sounds',
            subtitle: '2 hours ago',
            color: Colors.green,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(height: 1),
          ),
          _buildActivityItem(
            icon: Icons.assignment_rounded,
            title: 'Completed Quiz: Word Families',
            subtitle: 'Yesterday',
            color: Colors.blue,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(height: 1),
          ),
          _buildActivityItem(
            icon: Icons.star_rounded,
            title: 'Earned Badge: Reading Star',
            subtitle: 'Yesterday',
            color: Colors.amber,
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF333333),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF767676),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            color: Color(0xFFCCCCCC),
            size: 16,
          ),
        ],
      ),
    );
  }
}
// Course Library Screen showing all chapters and lessons
class CourseLibraryScreen extends StatelessWidget {
  final List<Chapter> chapters = [
    Chapter(
      title: 'Reading Basics',
      description: 'Foundation skills for reading with dyslexia',
      lessons: [
        Lesson(
          title: 'Introduction to Reading',
          duration: '10 min',
          videoAsset: 'assets/lessons/intro_reading.mp4',
        ),
        Lesson(
          title: 'Phonics Fundamentals',
          duration: '15 min',
          videoAsset: 'assets/lessons/phonics_lesson.mp4',
        ),
        Lesson(
          title: 'Letter Recognition',
          duration: '12 min',
          videoAsset: 'assets/lessons/letter_recognition.mp4',
        ),
        Lesson(
          title: 'Blending Sounds',
          duration: '20 min',
          videoAsset: 'assets/lessons/blending_sounds.mp4',
        ),
      ],
    ),
    Chapter(
      title: 'Vocabulary Building',
      description: 'Expand your word knowledge and recognition',
      lessons: [
        Lesson(
          title: 'Word Recognition',
          duration: '15 min',
          videoAsset: 'assets/lessons/word_recognition.mp4',
        ),
        Lesson(
          title: 'Sight Words',
          duration: '18 min',
          videoAsset: 'assets/lessons/sight_words.mp4',
        ),
        Lesson(
          title: 'Word Families',
          duration: '20 min',
          videoAsset: 'assets/lessons/word_families.mp4',
        ),
      ],
    ),
    Chapter(
      title: 'Reading Fluency',
      description: 'Develop smooth, accurate reading skills',
      lessons: [
        Lesson(
          title: 'Sentence Structure',
          duration: '15 min',
          videoAsset: 'assets/lessons/sentence_structure.mp4',
        ),
        Lesson(
          title: 'Reading Comprehension',
          duration: '25 min',
          videoAsset: 'assets/lessons/reading_comprehension.mp4',
        ),
        Lesson(
          title: 'Reading Speed',
          duration: '20 min',
          videoAsset: 'assets/lessons/reading_speed.mp4',
        ),
        Lesson(
          title: 'Fluency Practice',
          duration: '30 min',
          videoAsset: 'assets/lessons/fluency_practice.mp4',
        ),
      ],
    ),
    Chapter(
      title: 'Writing Skills',
      description: 'Learn to express yourself through writing',
      lessons: [
        Lesson(
          title: 'Handwriting Basics',
          duration: '15 min',
          videoAsset: 'assets/lessons/handwriting_basics.mp4',
        ),
        Lesson(
          title: 'Spelling Strategies',
          duration: '20 min',
          videoAsset: 'assets/lessons/spelling_strategies.mp4',
        ),
        Lesson(
          title: 'Sentence Formation',
          duration: '18 min',
          videoAsset: 'assets/lessons/sentence_formation.mp4',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Course Library',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Explore all chapters and lessons',
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 20),

            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search for lessons...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
            SizedBox(height: 20),

            // Chapters and Lessons
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: chapters.length,
              itemBuilder: (context, index) {
                return _buildChapterCard(context, chapters[index], index + 1);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChapterCard(BuildContext context, Chapter chapter, int chapterNumber) {
    return Card(
      elevation: 5,
      margin: EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          // Chapter Header
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepPurpleAccent,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      chapterNumber.toString(),
                      style: TextStyle(
                        color: Colors.deepPurpleAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Chapter $chapterNumber: ${chapter.title}',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        chapter.description,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Lessons List
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: chapter.lessons.length,
            itemBuilder: (context, index) {
              final lesson = chapter.lessons[index];
              return _buildLessonItem(
                context,
                lesson,
                index + 1,
                chapterNumber,
                chapter.title,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLessonItem(
      BuildContext context,
      Lesson lesson,
      int lessonNumber,
      int chapterNumber,
      String chapterTitle,
      ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LessonDetailScreen(
              lessonTitle: lesson.title,
              chapterTitle: 'Chapter $chapterNumber: $chapterTitle',
              lessonNumber: lessonNumber,
              videoAsset: lesson.videoAsset,
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.deepPurpleAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  lessonNumber.toString(),
                  style: TextStyle(
                    color: Colors.deepPurpleAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Duration: ${lesson.duration}',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.play_circle_outline, color: Colors.deepPurpleAccent),
          ],
        ),
      ),
    );
  }
}

// Tools Screen containing learning tools
class ToolsScreen extends StatefulWidget {
  final FlutterTts flutterTts;
  final stt.SpeechToText speech;

  ToolsScreen({required this.flutterTts, required this.speech});

  @override
  _ToolsScreenState createState() => _ToolsScreenState();
}

class _ToolsScreenState extends State<ToolsScreen> with SingleTickerProviderStateMixin {
  String recognizedText = '';
  bool isListening = false;
  final TextEditingController textToSpeakController = TextEditingController();
  late AnimationController _animationController;

  final List<Map<String, dynamic>> _tools = [
    {
      'icon': Icons.volume_up_rounded,
      'title': 'Text-to-Speech',
      'description': 'Convert text to spoken words',
      'color': Color(0xFF6C63FF),
      'gradient': [Color(0xFF6C63FF), Color(0xFF8F8AFF)],
    },
    {
      'icon': Icons.mic_rounded,
      'title': 'Speech-to-Text',
      'description': 'Convert your speech to text',
      'color': Color(0xFFFF6584),
      'gradient': [Color(0xFFFF6584), Color(0xFFFF8BA0)],
    },
    {
      'icon': Icons.image_rounded,
      'title': 'Image to Text',
      'description': 'Extract text from images',
      'color': Color(0xFF43E97B),
      'gradient': [Color(0xFF43E97B), Color(0xFF38F9D7)],
    },
    {
      'icon': Icons.sports_esports_rounded,
      'title': 'Learning Games',
      'description': 'Fun games to improve skills',
      'color': Color(0xFFFFA626),
      'gradient': [Color(0xFFFFA626), Color(0xFFFFCE73)],
    },
    {
      'icon': Icons.menu_book_rounded,
      'title': 'Reading Assistant',
      'description': 'Help with difficult texts',
      'color': Color(0xFF4D61FF),
      'gradient': [Color(0xFF4D61FF), Color(0xFF6F83FF)],
    },
    {
      'icon': Icons.edit_rounded,
      'title': 'Writing Helper',
      'description': 'Improve your writing skills',
      'color': Color(0xFF09B6A2),
      'gradient': [Color(0xFF09B6A2), Color(0xFF3CD6C6)],
    },
    {
      'icon': Icons.translate_rounded,
      'title': 'Translator',
      'description': 'Translate text to other languages',
      'color': Color(0xFF9C27B0),
      'gradient': [Color(0xFF9C27B0), Color(0xFFBA68C8)],
    },
    {
      'icon': Icons.calculate_rounded,
      'title': 'Math Helper',
      'description': 'Solve math problems',
      'color': Color(0xFF12AEFA),
      'gradient': [Color(0xFF12AEFA), Color(0xFF5BC9FA)],
    },
    {
      'icon': Icons.note_add_rounded,
      'title': 'Note Taking',
      'description': 'Create and manage notes',
      'color': Color(0xFFFF8C3B),
      'gradient': [Color(0xFFFF8C3B), Color(0xFFFFAD72)],
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    textToSpeakController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void startListening() async {
    if (!isListening) {
      bool available = await widget.speech.initialize();
      if (available) {
        setState(() => isListening = true);
        widget.speech.listen(
          onResult: (result) {
            setState(() {
              recognizedText = result.recognizedWords;
            });
          },
          listenFor: Duration(seconds: 30),
          pauseFor: Duration(seconds: 5),
          localeId: 'en_US',
        );
      } else {
        print("Speech recognition not available");
      }
    }
  }

  void stopListening() {
    if (isListening) {
      widget.speech.stop();
      setState(() => isListening = false);
    }
  }

  Future<void> speak(String text) async {
    if (text.isNotEmpty) {
      await widget.flutterTts.setLanguage("en-US");
      await widget.flutterTts.setSpeechRate(0.5);
      await widget.flutterTts.setVolume(1.0);
      await widget.flutterTts.setPitch(1.0);
      await widget.flutterTts.speak(text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF8F9FF),
              Color(0xFFF0F3FF),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                SizedBox(height: 10),
                _buildSearchBar(),
                SizedBox(height: 25),
                _buildToolsGrid(),

                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Learning Tools',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Discover tools to enhance your learning',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF767676),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: IconButton(
              icon: Icon(Icons.help_outline_rounded, color: Colors.deepPurpleAccent),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              spreadRadius: 1,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search for tools...',
            hintStyle: TextStyle(
              color: Color(0xFFAEAEAE),
              fontSize: 16,
            ),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: Colors.deepPurpleAccent,
              size: 22,
            ),
            suffixIcon: Container(
              margin: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.deepPurpleAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.tune_rounded,
                color: Colors.deepPurpleAccent,
                size: 20,
              ),
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          ),
        ),
      ),
    );
  }

  Widget _buildToolsGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'All Tools',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF333333),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Customize',
                  style: TextStyle(
                    color: Colors.deepPurpleAccent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.8,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
            ),
            itemCount: _tools.length,
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  final delay = (index * 0.1);
                  final slideAnimation = Tween<Offset>(
                    begin: Offset(0, 0.05),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: _animationController,
                      curve: Interval(
                        delay.clamp(0.0, 1.0),
                        (delay + 0.4).clamp(0.0, 1.0),
                        curve: Curves.easeOutQuart,
                      ),
                    ),
                  );

                  final fadeAnimation = Tween<double>(
                    begin: 0.0,
                    end: 1.0,
                  ).animate(
                    CurvedAnimation(
                      parent: _animationController,
                      curve: Interval(
                        delay.clamp(0.0, 1.0),
                        (delay + 0.4).clamp(0.0, 1.0),
                        curve: Curves.easeOut,
                      ),
                    ),
                  );

                  return FadeTransition(
                    opacity: fadeAnimation,
                    child: SlideTransition(
                      position: slideAnimation,
                      child: child,
                    ),
                  );
                },
                child: _buildToolCard(
                  index: index,
                  icon: _tools[index]['icon'],
                  title: _tools[index]['title'],
                  description: _tools[index]['description'],
                  color: _tools[index]['color'],
                  gradient: _tools[index]['gradient'],
                  onTap: () {
                    if (index == 0) {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => _buildTextToSpeechSheet(),
                      );
                    } else if (index == 1) {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => _buildSpeechToTextSheet(),
                      );
                    } else {
                      final destinations = [
                        ImageToTextPage(),
                        QuizGame(),
                        ReadingAssistantPage(),
                        WritingHelperPage(),
                        TranslatorPage(),
                        MathHelperPage(),
                        NoteTakingPage(),
                      ];

                      if (index >= 2 && index < destinations.length + 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => destinations[index - 2],
                          ),
                        );
                      }
                    }
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildToolCard({
    required int index,
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 15,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 6,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradient,
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          gradient: LinearGradient(
                            colors: gradient,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Icon(
                          icon,
                          size: 24,
                          color: Colors.white,
                        ),
                      ),
                      Spacer(),
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF333333),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF757575),
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextToSpeechSheet() {
    return StatefulBuilder(
      builder: (context, setSheetState) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 12),
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Text-to-Speech',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF333333),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close_rounded,
                          color: Colors.grey[700],
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Enter text that you would like to hear spoken aloud',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF767676),
                  ),
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.grey[200]!,
                      width: 1,
                    ),
                  ),
                  child: TextField(
                    controller: textToSpeakController,
                    decoration: InputDecoration(
                      hintText: 'Type or paste text here...',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(20),
                      hintStyle: TextStyle(
                        color: Colors.grey[400],
                      ),
                    ),
                    maxLines: 7,
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF333333),
                    ),
                    onChanged: (value) {
                      setSheetState(() {});
                    },
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // Clear text
                          textToSpeakController.clear();
                          setSheetState(() {});
                        },
                        icon: Icon(Icons.delete_outline_rounded),
                        label: Text('Clear'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[200],
                          foregroundColor: Colors.grey[700],
                          elevation: 0,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: textToSpeakController.text.isNotEmpty
                            ? () {
                          speak(textToSpeakController.text);
                        }
                            : null,
                        icon: Icon(Icons.volume_up_rounded),
                        label: Text('Speak Text'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurpleAccent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          disabledBackgroundColor: Colors.grey[300],
                          disabledForegroundColor: Colors.grey[500],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Voice Settings',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    _buildSliderSetting(
                      icon: Icons.speed,
                      title: 'Speed',
                      value: 0.5,
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 12),
                    _buildSliderSetting(
                      icon: Icons.volume_up_rounded,
                      title: 'Volume',
                      value: 1.0,
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 12),
                    _buildSliderSetting(
                      icon: Icons.settings_voice_rounded,
                      title: 'Pitch',
                      value: 1.0,
                      onChanged: (value) {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSliderSetting({
    required IconData icon,
    required String title,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.deepPurpleAccent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: Colors.deepPurpleAccent,
            size: 20,
          ),
        ),
        SizedBox(width: 16),
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF333333),
          ),
        ),
        Spacer(),
        Text(
          '${(value * 100).toInt()}%',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSpeechToTextSheet() {
    return StatefulBuilder(
      builder: (context, setSheetState) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 12),
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Speech-to-Text',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF333333),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        if (isListening) {
                          stopListening();
                        }
                        Navigator.pop(context);
                      },
                      icon: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close_rounded,
                          color: Colors.grey[700],
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Tap the microphone button and start speaking',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF767676),
                  ),
                ),
              ),
              SizedBox(height: 30),
              // Microphone button with animated ring
              Center(
                child: GestureDetector(
                  onTap: () {
                    if (isListening) {
                      stopListening();
                    } else {
                      startListening();
                    }
                    setSheetState(() {});
                    setState(() {});
                  },
                  child: Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isListening ? Colors.red.withOpacity(0.1) : Colors.deepPurpleAccent.withOpacity(0.1),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Animated rings when listening
                        if (isListening)
                          ...List.generate(3, (index) {
                            return TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: Duration(seconds: 1),
                              curve: Curves.easeOutQuart,
                              builder: (context, value, child) {
                                return Opacity(
                                  opacity: (1.0 - value) * 0.7,
                                  child: Transform.scale(
                                    scale: 0.8 + (value * 0.6) + (index * 0.1),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.red.withOpacity(0.5),
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          }),
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isListening ? Colors.red : Colors.deepPurpleAccent,
                            boxShadow: [
                              BoxShadow(
                                color: isListening
                                    ? Colors.red.withOpacity(0.3)
                                    : Colors.deepPurpleAccent.withOpacity(0.3),
                                blurRadius: 15,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Icon(
                            isListening ? Icons.stop_rounded : Icons.mic_rounded,
                            color: Colors.white,
                            size: 36,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  padding: EdgeInsets.all(20),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.grey[200]!,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Recognized Text',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: isListening
                                  ? Colors.red.withOpacity(0.1)
                                  : Colors.grey[200],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              isListening ? 'Listening...' : 'Idle',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: isListening ? Colors.red : Colors.grey[700],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Container(
                        height: 150,
                        child: SingleChildScrollView(
                          physics: BouncingScrollPhysics(),
                          child: Text(
                            recognizedText.isNotEmpty
                                ? recognizedText
                                : isListening
                                ? 'Start speaking...'
                                : 'Tap the microphone button and start speaking to convert your speech to text.',
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.5,
                              color: recognizedText.isNotEmpty
                                  ? Color(0xFF333333)
                                  : Colors.grey[500],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: recognizedText.isNotEmpty
                            ? () {
                          setState(() {
                            recognizedText = '';
                          });
                          setSheetState(() {});
                        }
                            : null,
                        icon: Icon(Icons.delete_outline_rounded),
                        label: Text('Clear'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[200],
                          foregroundColor: Colors.grey[700],
                          elevation: 0,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          disabledBackgroundColor: Colors.grey[200]!.withOpacity(0.5),
                          disabledForegroundColor: Colors.grey[400],
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: recognizedText.isNotEmpty
                            ? () {
                          speak(recognizedText);
                        }
                            : null,
                        icon: Icon(Icons.volume_up_rounded),
                        label: Text('Speak'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurpleAccent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          disabledBackgroundColor: Colors.grey[300],
                          disabledForegroundColor: Colors.grey[500],
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: recognizedText.isNotEmpty
                            ? () {
                          Clipboard.setData(ClipboardData(text: recognizedText));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Text copied to clipboard'),
                              behavior: SnackBarBehavior.floating,
                              backgroundColor: Colors.deepPurpleAccent,
                              duration: Duration(seconds: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        }
                            : null,
                        icon: Icon(Icons.copy_rounded),
                        label: Text('Copy'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurpleAccent.withOpacity(0.1),
                          foregroundColor: Colors.deepPurpleAccent,
                          elevation: 0,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          disabledBackgroundColor: Colors.grey[200],
                          disabledForegroundColor: Colors.grey[400],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
// Assessment Screen for quizzes and tests
class AssessmentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Assessments',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Track your progress with quizzes and tests',
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 20),

            // Assessment Categories
            _buildAssessmentCategory(
              context,
              'Chapter Quizzes',
              'Test your knowledge after each chapter',
              [
                AssessmentItem(
                  title: 'Chapter 1 Quiz: Reading Basics',
                  questions: 10,
                  timeLimit: '15 min',
                  isCompleted: true,
                  score: '8/10',
                ),
                AssessmentItem(
                  title: 'Chapter 2 Quiz: Vocabulary Building',
                  questions: 12,
                  timeLimit: '20 min',
                  isCompleted: true,
                  score: '10/12',
                ),
                AssessmentItem(
                  title: 'Chapter 3 Quiz: Reading Fluency',
                  questions: 15,
                  timeLimit: '25 min',
                  isCompleted: false,
                ),
              ],
            ),

            SizedBox(height: 30),

            _buildAssessmentCategory(
              context,
              'Practice Exercises',
              'Short exercises to reinforce learning',
              [
                AssessmentItem(
                  title: 'Phonics Practice',
                  questions: 8,
                  timeLimit: '10 min',
                  isCompleted: true,
                  score: '7/8',
                ),
                AssessmentItem(
                  title: 'Word Recognition Drill',
                  questions: 15,
                  timeLimit: '15 min',
                  isCompleted: true,
                  score: '13/15',
                ),
                AssessmentItem(
                  title: 'Reading Comprehension Practice',
                  questions: 10,
                  timeLimit: '20 min',
                  isCompleted: false,
                ),
                AssessmentItem(
                  title: 'Spelling Practice',
                  questions: 12,
                  timeLimit: '15 min',
                  isCompleted: false,
                ),
              ],
            ),

            SizedBox(height: 30),

            _buildAssessmentCategory(
              context,
              'Progress Tests',
              'Comprehensive tests to measure overall progress',
              [
                AssessmentItem(
                  title: 'Midterm Assessment',
                  questions: 30,
                  timeLimit: '45 min',
                  isCompleted: true,
                  score: '24/30',
                ),
                AssessmentItem(
                  title: 'Final Assessment',
                  questions: 40,
                  timeLimit: '60 min',
                  isCompleted: false,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssessmentCategory(
      BuildContext context,
      String title,
      String description,
      List<AssessmentItem> items,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(
          description,
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
        SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return _buildAssessmentItem(context, items[index]);
          },
        ),
      ],
    );
  }

  Widget _buildAssessmentItem(BuildContext context, AssessmentItem item) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          if (!item.isCompleted) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => QuizScreen(title: item.title),
              ),
            );
          } else {
            // Show results if completed
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text('Assessment Results'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Score: ${item.score}'),
                    SizedBox(height: 8),
                    Text('Completed on: April 8, 2025'),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Close'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('View Detailed Results'),
                  ),
                ],
              ),
            );
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: item.isCompleted
                      ? Colors.green.withOpacity(0.1)
                      : Colors.deepPurpleAccent.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  item.isCompleted ? Icons.check_circle : Icons.assignment,
                  color: item.isCompleted ? Colors.green : Colors.deepPurpleAccent,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          '${item.questions} questions',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          '•',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Time: ${item.timeLimit}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              item.isCompleted
                  ? Text(
                item.score!,
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              )
                  : ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuizScreen(title: item.title),
                    ),
                  );
                },
                child: Text('Start'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Lesson Detail Screen
class LessonDetailScreen extends StatefulWidget {
  final String lessonTitle;
  final String chapterTitle;
  final int lessonNumber;
  final String videoAsset;

  LessonDetailScreen({
    required this.lessonTitle,
    required this.chapterTitle,
    required this.lessonNumber,
    required this.videoAsset,
  });

  @override
  _LessonDetailScreenState createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> with SingleTickerProviderStateMixin {
  late VideoPlayerController _videoPlayerController;
  late ChewieController _chewieController;
  late TabController _tabController;
  final FlutterTts flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    initializeVideo();
  }

  void initializeVideo() {
    _videoPlayerController = VideoPlayerController.asset(widget.videoAsset)
      ..initialize().then((_) {
        setState(() {});
      });

    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController,
      autoPlay: true,
      looping: false,
      aspectRatio: 16 / 9,
      showControls: true,
      materialProgressColors: ChewieProgressColors(
        playedColor: Colors.deepPurpleAccent,
        handleColor: Colors.deepPurpleAccent,
        backgroundColor: Colors.grey[300]!,
        bufferedColor: Colors.grey[200]!,
      ),
    );
  }

  void speak(String text) async {
    await flutterTts.speak(text);
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lessonTitle, style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurpleAccent,
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.bookmark_border, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.share, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(  // Add this
        child: Column(
          children: [
            // Video Player - constrain the height
            Container(
              height: MediaQuery.of(context).size.height * 0.3, // 30% of screen height
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Chewie(controller: _chewieController),
              ),
            ),
            // Rest of your content remains the same...
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.deepPurpleAccent.withOpacity(0.1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.chapterTitle,
                        style: TextStyle(
                          color: Colors.deepPurpleAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Lesson ${widget.lessonNumber}: ${widget.lessonTitle}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.volume_up, color: Colors.deepPurpleAccent),
                        onPressed: () {
                          speak('Lesson ${widget.lessonNumber}: ${widget.lessonTitle}');
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.closed_caption, color: Colors.deepPurpleAccent),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Tabs
            TabBar(
              controller: _tabController,
              labelColor: Colors.deepPurpleAccent,
              unselectedLabelColor: Colors.grey[600],
              indicatorColor: Colors.deepPurpleAccent,
              tabs: [
                Tab(text: 'Overview'),
                Tab(text: 'Activities'),
                Tab(text: 'Notes'),
              ],
            ),
            // Tab Content - constrain the height
            Container(
              height: MediaQuery.of(context).size.height * 0.5, // Adjust as needed
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildOverviewTab(),
                  _buildActivitiesTab(),
                  _buildNotesTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton.icon(
              onPressed: () {},
              icon: Icon(Icons.arrow_back_ios, size: 16),
              label: Text('Previous'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Mark as Completed'),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: Icon(Icons.arrow_forward_ios, size: 16),
              label: Text('Next'),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Learning Objectives',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          _buildLearningObjective(
            'Recognize and identify letter sounds',
            isCompleted: true,
          ),
          _buildLearningObjective(
            'Blend sounds to form words',
            isCompleted: false,
          ),
          _buildLearningObjective(
            'Recognize common sight words',
            isCompleted: false,
          ),
          _buildLearningObjective(
            'Read simple sentences with fluency',
            isCompleted: false,
          ),
          SizedBox(height: 24),

          Text(
            'Lesson Summary',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Text(
            'This lesson focuses on phonics fundamentals, teaching you how to recognize letter sounds and blend them to form words. We\'ll practice with common phonetic patterns and learn strategies to improve reading fluency.\n\nPhonics is an essential building block for reading, especially for students with dyslexia. By mastering these skills, you\'ll build a strong foundation for reading success.',
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),
          SizedBox(height: 24),

          Text(
            'Key Vocabulary',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildVocabularyChip('Phoneme'),
              _buildVocabularyChip('Blending'),
              _buildVocabularyChip('Segmentation'),
              _buildVocabularyChip('Digraph'),
              _buildVocabularyChip('Vowel'),
              _buildVocabularyChip('Consonant'),
            ],
          ),
          SizedBox(height: 24),

          Text(
            'Additional Resources',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          _buildResourceItem(
            'Phonics Flashcards',
            'Practice cards for letter sounds',
            Icons.description,
          ),
          _buildResourceItem(
            'Letter Sound Audio Guide',
            'Audio pronunciation of all letter sounds',
            Icons.volume_up,
          ),
          _buildResourceItem(
            'Phonics Workbook',
            'Printable practice sheets',
            Icons.book,
          ),
        ],
      ),
    );
  }

  Widget _buildLearningObjective(String text, {required bool isCompleted}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isCompleted ? Icons.check_circle : Icons.circle_outlined,
            color: isCompleted ? Colors.green : Colors.grey,
            size: 20,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVocabularyChip(String label) {
    return InkWell(
      onTap: () {
        // Show definition
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(label),
            content: Text('Definition of $label goes here.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Close'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  speak('Definition of $label goes here.');
                },
                child: Text('Listen'),
              ),
            ],
          ),
        );
      },
      child: Chip(
        label: Text(label),
        backgroundColor: Colors.deepPurpleAccent.withOpacity(0.1),
        labelStyle: TextStyle(color: Colors.deepPurpleAccent),
      ),
    );
  }

  Widget _buildResourceItem(String title, String description, IconData icon) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurpleAccent),
        title: Text(title),
        subtitle: Text(description),
        trailing: Icon(Icons.download),
        onTap: () {
          // Download or open resource
        },
      ),
    );
  }

  Widget _buildActivitiesTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Practice Activities',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),

          _buildActivityCard(
            title: 'Letter Sound Match',
            description: 'Match letters to their corresponding sounds',
            icon: Icons.volume_up,
            badgeLabel: 'Interactive',
            onTap: () {
              // Open activity
            },
          ),

          _buildActivityCard(
            title: 'Word Building',
            description: 'Build words from individual phonemes',
            icon: Icons.text_format,
            badgeLabel: 'Game',
            onTap: () {
              // Open activity
            },
          ),

          _buildActivityCard(
            title: 'Reading Practice',
            description: 'Practice reading simple phonetic texts',
            icon: Icons.menu_book,
            badgeLabel: 'Exercise',
            onTap: () {
              // Open activity
            },
          ),

          SizedBox(height: 24),

          Text(
            'Mini Quiz',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),

          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Check your understanding with this quick quiz',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    '5 questions • 5 minutes',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // Start mini quiz
                    },
                    child: Text('Start Quiz'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurpleAccent,
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityCard({
    required String title,
    required String description,
    required IconData icon,
    required String badgeLabel,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.deepPurpleAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Colors.deepPurpleAccent, size: 30),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 8),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            badgeLabel,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotesTab() {
    TextEditingController notesController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Notes',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Expanded(
            child: TextField(
              controller: notesController,
              decoration: InputDecoration(
                hintText: 'Add your notes here...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              maxLines: null,
              expands: true,
            ),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  // Convert notes to audio
                  if (notesController.text.isNotEmpty) {
                    speak(notesController.text);
                  }
                },
                icon: Icon(Icons.volume_up),
                label: Text('Read Notes'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[200],
                  foregroundColor: Colors.black87,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  // Save notes
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Notes saved!')),
                  );
                },
                icon: Icon(Icons.save),
                label: Text('Save Notes'),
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
}

// Simple Quiz Screen
class QuizScreen extends StatefulWidget {
  final String title;

  QuizScreen({required this.title});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _quizCompleted = false;

  // Sample quiz questions
  final List<Map<String, dynamic>> _questions = [
  {
  'question': 'What sound does the letter "a" make in the word "cat"?',
  'options': ['/a/ as in apple', '/e/ as in egg', '/i/ as in igloo', '/o/ as in deepPurpleAccent'],
  'correctIndex': 0,
  'selectedIndex': -1,
},
{
'question': 'Which of these words has a short "i" sound?',
'options': ['bike', 'light', 'fit', 'hide'],
'correctIndex': 2,
'selectedIndex': -1,
},
{
'question': 'What is a "digraph"?',
'options': [
'A type of paragraph',
'Two letters that make one sound',
'A math symbol',
'A special type of pen for writing'
],
'correctIndex': 1,
'selectedIndex': -1,
},
{
'question': 'Which word begins with the same sound as "phone"?',
'options': ['pig', 'fish', 'elephant', 'photo'],
  'correctIndex': 3,
  'selectedIndex': -1,
},
    {
      'question': 'What is "blending" in phonics?',
      'options': [
        'Mixing colors together',
        'Putting sounds together to make a word',
        'A type of smoothie',
        'Combining two sentences'
      ],
      'correctIndex': 1,
      'selectedIndex': -1,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurpleAccent,
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.white),
          onPressed: () {
            // Show confirmation dialog before exiting quiz
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text('Exit Quiz?'),
                content: Text('Your progress will not be saved. Are you sure you want to exit?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('No, Continue'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // Close dialog
                      Navigator.pop(context); // Exit quiz
                    },
                    child: Text('Yes, Exit'),
                    style: TextButton.styleFrom(foregroundColor: Colors.red),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      body: _quizCompleted ? _buildResultScreen() : _buildQuizScreen(),
    );
  }

  Widget _buildQuizScreen() {
    final question = _questions[_currentQuestionIndex];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Progress bar
          LinearProgressIndicator(
            value: (_currentQuestionIndex + 1) / _questions.length,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurpleAccent),
            minHeight: 10,
            borderRadius: BorderRadius.circular(5),
          ),
          SizedBox(height: 8),
          // Question counter
          Text(
            'Question ${_currentQuestionIndex + 1} of ${_questions.length}',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 24),
          // Question
          Text(
            question['question'],
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 24),
          // Options
          Expanded(
            child: ListView.builder(
              itemCount: question['options'].length,
              itemBuilder: (context, index) {
                final bool isSelected = question['selectedIndex'] == index;
                final bool answered = question['selectedIndex'] != -1;
                final bool isCorrect = index == question['correctIndex'];

                Color cardColor = Colors.white;
                if (answered) {
                  if (isSelected) {
                    cardColor = isCorrect ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1);
                  } else if (isCorrect) {
                    cardColor = Colors.green.withOpacity(0.1);
                  }
                }

                return Card(
                  elevation: 3,
                  margin: EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(
                      color: isSelected
                          ? (isCorrect ? Colors.green : Colors.red)
                          : (answered && isCorrect ? Colors.green : Colors.transparent),
                      width: 2,
                    ),
                  ),
                  color: cardColor,
                  child: InkWell(
                    onTap: answered
                        ? null
                        : () {
                      setState(() {
                        _questions[_currentQuestionIndex]['selectedIndex'] = index;
                        if (index == question['correctIndex']) {
                          _score++;
                        }
                      });
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected
                                    ? (isCorrect ? Colors.green : Colors.red)
                                    : (answered && isCorrect ? Colors.green : Colors.grey),
                                width: 2,
                              ),
                              color: isSelected
                                  ? (isCorrect ? Colors.green : Colors.red).withOpacity(0.2)
                                  : (answered && isCorrect
                                  ? Colors.green.withOpacity(0.2)
                                  : Colors.transparent),
                            ),
                            child: Center(
                              child: isSelected
                                  ? Icon(
                                isCorrect ? Icons.check : Icons.close,
                                color: isCorrect ? Colors.green : Colors.red,
                                size: 20,
                              )
                                  : (answered && isCorrect
                                  ? Icon(Icons.check, color: Colors.green, size: 20)
                                  : Text(
                                String.fromCharCode(65 + index),
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontWeight: FontWeight.bold,
                                ),
                              )),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              question['options'][index],
                              style: TextStyle(
                                fontSize: 16,
                                color: answered
                                    ? (isSelected
                                    ? (isCorrect ? Colors.green : Colors.red)
                                    : (isCorrect ? Colors.green : Colors.black))
                                    : Colors.black,
                                fontWeight: (isSelected || (answered && isCorrect))
                                    ? FontWeight.bold
                                    : FontWeight.normal,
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
          ),
          // Navigation buttons
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentQuestionIndex > 0)
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _currentQuestionIndex--;
                      });
                    },
                    icon: Icon(Icons.arrow_back),
                    label: Text('Previous'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[200],
                      foregroundColor: Colors.black87,
                    ),
                  )
                else
                  SizedBox(width: 120),
                ElevatedButton(
                  onPressed: question['selectedIndex'] == -1
                      ? null
                      : () {
                    if (_currentQuestionIndex < _questions.length - 1) {
                      setState(() {
                        _currentQuestionIndex++;
                      });
                    } else {
                      setState(() {
                        _quizCompleted = true;
                      });
                    }
                  },
                  child: Text(_currentQuestionIndex < _questions.length - 1 ? 'Next' : 'Finish'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultScreen() {
    final percentage = (_score / _questions.length) * 100;
    final bool passed = percentage >= 60;

    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          SizedBox(height: 20),
          // Trophy icon or medal
          Icon(
            passed ? Icons.emoji_events : Icons.psychology,
            size: 100,
            color: passed ? Colors.amber : Colors.deepPurpleAccent,
          ),
          SizedBox(height: 20),
          // Result text
          Text(
            passed ? 'Great Job!' : 'Keep Practicing!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: passed ? Colors.green : Colors.deepPurpleAccent,
            ),
          ),
          SizedBox(height: 20),
          // Score
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                Text(
                  'Your Score',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  '$_score/${_questions.length}',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: passed ? Colors.green : Colors.deepPurpleAccent,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  '${percentage.toStringAsFixed(0)}%',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: passed ? Colors.green : Colors.deepPurpleAccent,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 30),
          // Question breakdown
          Text(
            'Question Breakdown',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: _questions.length,
            itemBuilder: (context, index) {
              final question = _questions[index];
              final bool isCorrect = question['selectedIndex'] == question['correctIndex'];

              return Card(
                margin: EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: isCorrect ? Colors.green : Colors.red,
                    child: Icon(
                      isCorrect ? Icons.check : Icons.close,
                      color: Colors.white,
                    ),
                  ),
                  title: Text(
                    'Question ${index + 1}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    isCorrect ? 'Correct' : 'Incorrect',
                    style: TextStyle(
                      color: isCorrect ? Colors.green : Colors.red,
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.info_outline),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Question ${index + 1}'),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                question['question'],
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 16),
                              Text('Your answer:'),
                              Text(
                                question['selectedIndex'] != -1
                                    ? question['options'][question['selectedIndex']]
                                    : 'No answer selected',
                                style: TextStyle(
                                  color: isCorrect ? Colors.green : Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 16),
                              Text('Correct answer:'),
                              Text(
                                question['options'][question['correctIndex']],
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('Close'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 30),
          // Action buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Reset quiz to try again
                    setState(() {
                      _currentQuestionIndex = 0;
                      _score = 0;
                      _quizCompleted = false;
                      for (var question in _questions) {
                        question['selectedIndex'] = -1;
                      }
                    });
                  },
                  icon: Icon(Icons.refresh),
                  label: Text('Try Again'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    foregroundColor: Colors.black87,
                    minimumSize: Size(0, 50),
                  ),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.check_circle),
                  label: Text('Complete'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    minimumSize: Size(0, 50),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Models for Course Structure
class Chapter {
  final String title;
  final String description;
  final List<Lesson> lessons;

  Chapter({
    required this.title,
    required this.description,
    required this.lessons,
  });
}

class Lesson {
  final String title;
  final String duration;
  final String videoAsset;

  Lesson({
    required this.title,
    required this.duration,
    required this.videoAsset,
  });
}

// Model for Assessment Structure
class AssessmentItem {
  final String title;
  final int questions;
  final String timeLimit;
  final bool isCompleted;
  final String? score;

  AssessmentItem({
    required this.title,
    required this.questions,
    required this.timeLimit,
    required this.isCompleted,
    this.score,
  });
}

// Main entry point for the app
