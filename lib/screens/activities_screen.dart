import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'package:flutter/services.dart';
import '../providers/mood_provider.dart';

// --- ANA EKRAN: AKTİVİTELER MENÜSÜ ---
class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Aktiviteler',
          style: GoogleFonts.poppins(
            color: const Color(0xFF2D3748),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionTitle('Günlük Aktiviteler'),
          const SizedBox(height: 16),
          _buildActivityCard(
            context,
            title: 'Şükür Günlüğü',
            subtitle: 'Minnettarlık hislerinizi yazın',
            emoji: '📝',
            color: const Color(0xFF10B981),
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const GratitudeJournalScreen())),
          ),
          const SizedBox(height: 16),
          _buildActivityCard(
            context,
            title: 'Nefes Egzersizi',
            subtitle: 'Rehberli nefes alma',
            emoji: '🫁',
            color: const Color(0xFF06B6D4),
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const BreathingExerciseScreen())),
          ),
          const SizedBox(height: 16),
          _buildActivityCard(
            context,
            title: 'Ruh Hali Takibi',
            subtitle: 'Duygu günlüğünüzü inceleyin',
            emoji: '😊',
            color: const Color(0xFF8B5CF6),
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const MoodTrackerScreen())),
          ),
          const SizedBox(height: 32),
          _buildSectionTitle('Mini Oyunlar'),
          const SizedBox(height: 16),
          _buildActivityCard(
            context,
            title: 'Hafıza Oyunu',
            subtitle: 'Kart eşleştirme testi',
            emoji: '🧠',
            color: const Color(0xFFF59E0B),
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const MemoryGameScreen())),
          ),
          const SizedBox(height: 16),
          _buildActivityCard(
            context,
            title: 'Görsel Hafıza',
            subtitle: 'Sayıların yerini hatırla',
            emoji: '👁️',
            color: const Color(0xFF7C4DFF), // Canlı Mor
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const VisualMemoryScreen())),
          ),
          const SizedBox(height: 16),
          _buildActivityCard(
            context,
            title: 'Günün Kelimesi',
            subtitle: 'Psikoloji terimini bul',
            emoji: '🔍',
            color: const Color(0xFFEC4899),
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const DailyWordScreen())),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF2D3748)),
    );
  }

  Widget _buildActivityCard(BuildContext context,
      {required String title,
      required String subtitle,
      required String emoji,
      required Color color,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5))
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16)),
              child: Center(
                  child: Text(emoji, style: const TextStyle(fontSize: 30))),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF2D3748))),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: GoogleFonts.poppins(
                          fontSize: 14, color: const Color(0xFF718096))),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: color, size: 20),
          ],
        ),
      ),
    );
  }
}

// --- MODÜL 1: ŞÜKÜR GÜNLÜĞÜ ---
class GratitudeJournalScreen extends StatefulWidget {
  const GratitudeJournalScreen({super.key});
  @override
  State<GratitudeJournalScreen> createState() => _GratitudeJournalScreenState();
}

class _GratitudeJournalScreenState extends State<GratitudeJournalScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _entries = [];
  void _saveEntry() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        _entries.insert(0, _controller.text);
        _controller.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Minnettarlığınız kaydedildi! 💚'),
          backgroundColor: Color(0xFF10B981)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
          title: const Text('Şükür Günlüğü'),
          backgroundColor: const Color(0xFF10B981),
          foregroundColor: Colors.white,
          elevation: 0),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextField(
                controller: _controller,
                maxLines: 3,
                decoration: InputDecoration(
                    hintText: 'Bugün ne için minnettarsınız?',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.white)),
          ),
          ElevatedButton(
              onPressed: _saveEntry,
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white),
              child: const Text('Kaydet')),
          Expanded(
              child: ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: _entries.length,
                  itemBuilder: (context, i) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(title: Text(_entries[i])))))
        ],
      ),
    );
  }
}

// --- MODÜL 2: NEFES EGZERSİZİ ---
class BreathingExerciseScreen extends StatefulWidget {
  const BreathingExerciseScreen({super.key});
  @override
  State<BreathingExerciseScreen> createState() =>
      _BreathingExerciseScreenState();
}

class _BreathingExerciseScreenState extends State<BreathingExerciseScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  String _instruction = 'Nefes alın';
  bool _isRunning = false;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(duration: const Duration(seconds: 4), vsync: this);
    _animation = Tween<double>(begin: 120, end: 240)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut))
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          setState(() => _instruction = 'Nefes verin');
          _controller.reverse();
        } else if (status == AnimationStatus.dismissed) {
          setState(() => _instruction = 'Nefes alın');
          _controller.forward();
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF06B6D4),
      appBar: AppBar(
          title: const Text('Nefes Egzersizi'),
          backgroundColor: Colors.transparent,
          elevation: 0),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
                animation: _animation,
                builder: (context, child) => Container(
                    width: _animation.value,
                    height: _animation.value,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.2)),
                    child: Center(
                        child: Container(
                            width: _animation.value * 0.7,
                            height: _animation.value * 0.7,
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white))))),
            const SizedBox(height: 60),
            Text(_instruction,
                style: GoogleFonts.poppins(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            const SizedBox(height: 40),
            ElevatedButton(
                onPressed: () {
                  setState(() => _isRunning = !_isRunning);
                  if (_isRunning)
                    _controller.forward();
                  else
                    _controller.stop();
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF06B6D4),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 15)),
                child: Text(_isRunning ? 'Durdur' : 'Başlat'))
          ],
        ),
      ),
    );
  }
}

// --- MODÜL 3: RUH HALİ TAKİBİ ---
class MoodTrackerScreen extends StatelessWidget {
  const MoodTrackerScreen({super.key});

  String _getEmoji(String mood) {
    switch (mood) {
      case 'happy':
        return '😊';
      case 'good':
        return '🙂';
      case 'neutral':
        return '😐';
      case 'sad':
        return '😔';
      case 'anxious':
        return '😰';
      default:
        return '😶';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
          title: const Text('Ruh Hali Günlüğü'),
          backgroundColor: const Color(0xFF8B5CF6),
          foregroundColor: Colors.white,
          elevation: 0),
      body: Consumer<MoodProvider>(
        builder: (context, provider, child) {
          final entries = provider.moodEntries;
          if (entries.isEmpty) {
            return const Center(
                child: Text(
                    'Henüz bir kayıt bulunmuyor. İlk kaydını ana sayfadan yapabilirsin!'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: ListTile(
                  leading: Text(_getEmoji(entry.mood),
                      style: const TextStyle(fontSize: 32)),
                  title: Text(entry.mood.toUpperCase(),
                      style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                      '${entry.timestamp.day}/${entry.timestamp.month}/${entry.timestamp.year} ${entry.timestamp.hour}:${entry.timestamp.minute.toString().padLeft(2, '0')}'),
                  trailing: const Icon(Icons.chevron_right),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// --- OYUN 1: HAFIZA OYUNU ---
class MemoryGameScreen extends StatefulWidget {
  const MemoryGameScreen({super.key});
  @override
  State<MemoryGameScreen> createState() => _MemoryGameScreenState();
}

class _MemoryGameScreenState extends State<MemoryGameScreen> {
  final List<String> _sourceIcons = [
    '🌿',
    '🌊',
    '🧘‍♀️',
    '✨',
    '☀️',
    '🌙',
    '🦜',
    '🌸'
  ];
  late List<String> _gameIcons;
  late List<bool> _cardFlipped;
  late List<bool> _cardMatched;
  int? _firstSelectedIndex;
  bool _isProcessing = false;
  int _score = 0;
  int _attempts = 0;

  @override
  void initState() {
    super.initState();
    _setupGame();
  }

  void _setupGame() {
    _gameIcons = [..._sourceIcons, ..._sourceIcons];
    _gameIcons.shuffle();
    _cardFlipped = List.generate(16, (i) => false);
    _cardMatched = List.generate(16, (i) => false);
    _firstSelectedIndex = null;
    _score = 0;
    _attempts = 0;
    _isProcessing = false;
  }

  String _getMemoryComment(int tries) {
    if (tries == 8) return "Kusursuz ve mükemmel bir hafızanız var! 🌟";
    if (tries <= 10) return "Kusursuza yakın bir hafızanız var. ✨";
    if (tries <= 12) return "Harika bir hafızanız var! 👏";
    return "Güzel deneme! Biraz daha pratikle gelişecektir. 💪";
  }

  void _onCardTap(int index) {
    if (_isProcessing || _cardFlipped[index] || _cardMatched[index]) return;
    HapticFeedback.selectionClick();
    setState(() => _cardFlipped[index] = true);

    if (_firstSelectedIndex == null) {
      _firstSelectedIndex = index;
    } else {
      _isProcessing = true;
      _attempts++;
      if (_gameIcons[_firstSelectedIndex!] == _gameIcons[index]) {
        HapticFeedback.mediumImpact();
        setState(() {
          _cardMatched[_firstSelectedIndex!] = true;
          _cardMatched[index] = true;
          _score++;
          _firstSelectedIndex = null;
          _isProcessing = false;
        });
        if (_score == 8) {
          HapticFeedback.vibrate();
          _showWinDialog();
        }
      } else {
        Future.delayed(const Duration(milliseconds: 800), () {
          setState(() {
            _cardFlipped[_firstSelectedIndex!] = false;
            _cardFlipped[index] = false;
            _firstSelectedIndex = null;
            _isProcessing = false;
          });
        });
      }
    }
  }

  void _showWinDialog() {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              title: const Text('Tebrikler! 🎉'),
              content: Text(
                  '$_attempts denemede buldunuz.\n\n${_getMemoryComment(_attempts)}'),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      setState(() => _setupGame());
                    },
                    child: const Text('Tekrar'))
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hafıza Oyunu'), centerTitle: true),
      body: Column(
        children: [
          Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildStatBox('Eşleşme: $_score / 8', Colors.green),
                    _buildStatBox('Deneme: $_attempts', Colors.orange),
                  ])),
          Expanded(
              child: GridView.builder(
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10),
                  itemCount: 16,
                  itemBuilder: (context, i) => GestureDetector(
                      onTap: () => _onCardTap(i),
                      child: Container(
                          decoration: BoxDecoration(
                              color: _cardFlipped[i] || _cardMatched[i]
                                  ? Colors.white
                                  : const Color(0xFFF59E0B),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200)),
                          child: Center(
                              child: Text(
                                  _cardFlipped[i] || _cardMatched[i]
                                      ? _gameIcons[i]
                                      : '?',
                                  style: const TextStyle(fontSize: 28))))))),
        ],
      ),
    );
  }

  Widget _buildStatBox(String text, Color color) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20)),
      child: Text(text,
          style: TextStyle(color: color, fontWeight: FontWeight.bold)));
}

// --- OYUN 2: GÖRSEL HAFIZA (GÜNCELLENMİŞ) ---
enum GameLevel { easy, normal, hard, professional }

class VisualMemoryScreen extends StatefulWidget {
  const VisualMemoryScreen({super.key});
  @override
  State<VisualMemoryScreen> createState() => _VisualMemoryScreenState();
}

class _VisualMemoryScreenState extends State<VisualMemoryScreen> {
  GameLevel _currentLevel = GameLevel.easy;
  late List<int> _numbers;
  int? _targetNumber;
  bool _showNumbers = true;
  bool _isProcessing = false; // Tıklamaları yönetmek için
  int _score = 0;

  // Tasarım Renkleri
  final Color _primaryColor = const Color(0xFF7C4DFF);
  final Color _successColor = const Color(0xFF00C853);

  @override
  void initState() {
    super.initState();
    _startNewRound();
  }

  void _startNewRound() {
    int count = _currentLevel == GameLevel.easy
        ? 6
        : (_currentLevel == GameLevel.normal
            ? 9
            : (_currentLevel == GameLevel.hard ? 12 : 16));
    _numbers =
        (List.generate(50, (i) => i + 1)..shuffle()).take(count).toList();
    _showNumbers = true;
    _targetNumber = null;
    _isProcessing = false;
    setState(() {});

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showNumbers = false;
          _targetNumber = (_numbers.toList()..shuffle())[0];
        });
      }
    });
  }

  void _showSuccessFeedback() {
    setState(() => _isProcessing = true);
    HapticFeedback.mediumImpact();

    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.1),
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: _successColor.withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 5)
                ]),
            child: Icon(Icons.check_circle, color: _successColor, size: 100),
          ),
        ),
      ),
    );

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        Navigator.pop(context);
        _startNewRound();
      }
    });
  }

  void _checkAnswer(int n) {
    if (_showNumbers || _isProcessing) return;
    if (n == _targetNumber) {
      setState(() => _score += 10);
      _showSuccessFeedback();
    } else {
      HapticFeedback.heavyImpact();
      _showGameOver();
    }
  }

  void _showGameOver() {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              title: const Text('Yanlış Kutu! ⚠️'),
              content:
                  Text('Toplam Skorun: $_score\nTekrar denemek ister misin?'),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      setState(() => _score = 0);
                      _startNewRound();
                    },
                    child: const Text('Tekrar Dene'))
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
          title: const Text('Görsel Hafıza'),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DropdownButton<GameLevel>(
                    value: _currentLevel,
                    underline: const SizedBox(),
                    onChanged: (v) {
                      if (!_isProcessing)
                        setState(() {
                          _currentLevel = v!;
                          _score = 0;
                          _startNewRound();
                        });
                    },
                    items: GameLevel.values
                        .map((l) => DropdownMenuItem(
                            value: l,
                            child: Text(l.name.toUpperCase(),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold))))
                        .toList()),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                      color: _primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20)),
                  child: Text('Skor: $_score',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: _primaryColor)),
                ),
              ],
            ),
          ),
          Text(
              _showNumbers ? 'Sayıları Ezberle!' : 'Hedef Sayı: $_targetNumber',
              style: GoogleFonts.poppins(
                  fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _currentLevel == GameLevel.easy ? 2 : 3,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: _numbers.length,
              itemBuilder: (context, i) => GestureDetector(
                onTap: () => _checkAnswer(_numbers[i]),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  decoration: BoxDecoration(
                    gradient: _showNumbers
                        ? const LinearGradient(
                            colors: [Colors.white, Color(0xFFF0F2F5)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight)
                        : LinearGradient(
                            colors: [
                                _primaryColor,
                                _primaryColor.withOpacity(0.8)
                              ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4))
                    ],
                    border: Border.all(
                        color: _showNumbers
                            ? Colors.grey.shade200
                            : Colors.transparent),
                  ),
                  child: Center(
                    child: Text(
                      _showNumbers ? '${_numbers[i]}' : '?',
                      style: GoogleFonts.poppins(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: _showNumbers ? _primaryColor : Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- OYUN 3: GÜNÜN KELİMESİ ---
class DailyWordScreen extends StatefulWidget {
  const DailyWordScreen({super.key});
  @override
  State<DailyWordScreen> createState() => _DailyWordScreenState();
}

class _DailyWordScreenState extends State<DailyWordScreen> {
  final List<Map<String, String>> _words = [
    {
      'word': 'KAYGI',
      'meaning': 'Gelecekteki olası tehlikelere karşı duyulan huzursuzluk.'
    },
    {'word': 'SABIR', 'meaning': 'Zorluklar karşısında direnç gösterme gücü.'},
    {'word': 'DUYGU', 'meaning': 'Ruhsal dünyamızdaki hisler ve heyecanlar.'},
    {'word': 'STRES', 'meaning': 'Baskı altında hissedilen gerginlik hali.'},
    {'word': 'ZİHİN', 'meaning': 'Düşünme ve anlama yetilerinin merkezi.'},
    {'word': 'GÜVEN', 'meaning': 'Korku duymadan inanma ve bağlanma duygusu.'},
    {'word': 'ŞÜKÜR', 'meaning': 'Sahip olunan iyilikler için duyulan minnet.'},
  ];

  late String _targetWord;
  late String _meaning;
  List<String> _guesses = [];
  String _currentGuess = "";
  bool _isGameOver = false;
  Map<String, Color> _letterColors = {};

  @override
  void initState() {
    super.initState();
    _pickWord();
  }

  void _pickWord() {
    final now = DateTime.now();
    final index = (now.year + now.month + now.day) % _words.length;
    _targetWord = _words[index]['word']!;
    _meaning = _words[index]['meaning']!;
  }

  void _onKeyTap(String l) {
    if (_isGameOver || _currentGuess.length >= 5) return;
    HapticFeedback.lightImpact();
    setState(() => _currentGuess += l);
  }

  void _submit() {
    if (_isGameOver || _currentGuess.length < 5) return;
    setState(() {
      _guesses.add(_currentGuess);
      for (int i = 0; i < 5; i++) {
        String l = _currentGuess[i];
        if (_targetWord[i] == l)
          _letterColors[l] = Colors.green;
        else if (_targetWord.contains(l))
          _letterColors[l] ??= Colors.orange;
        else
          _letterColors[l] ??= Colors.grey;
      }
      if (_currentGuess == _targetWord || _guesses.length >= 6) {
        _isGameOver = true;
        HapticFeedback.vibrate();
      }
      _currentGuess = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Günün Kelimesi')),
      body: Column(
        children: [
          Expanded(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(6, (r) {
                    String text = r < _guesses.length
                        ? _guesses[r]
                        : (r == _guesses.length ? _currentGuess : "");
                    return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (c) {
                          String l = c < text.length ? text[c] : "";
                          Color bg = Colors.white;
                          if (r < _guesses.length) {
                            if (_targetWord[c] == l)
                              bg = Colors.green;
                            else if (_targetWord.contains(l))
                              bg = Colors.orange;
                            else
                              bg = Colors.grey;
                          }
                          return Container(
                              width: 50,
                              height: 50,
                              margin: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                  color: bg,
                                  borderRadius: BorderRadius.circular(8),
                                  border:
                                      Border.all(color: Colors.grey.shade300)),
                              child: Center(
                                  child: Text(l,
                                      style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: bg == Colors.white
                                              ? Colors.black
                                              : Colors.white))));
                        }));
                  }))),
          if (_isGameOver)
            Padding(
                padding: const EdgeInsets.all(20),
                child: Column(children: [
                  Text(_targetWord,
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold)),
                  Text(_meaning, textAlign: TextAlign.center)
                ])),
          if (!_isGameOver) _buildKeyboard(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildKeyboard() {
    final rows = [
      ["E", "R", "T", "Y", "U", "I", "O", "P", "Ğ", "Ü"],
      ["A", "S", "D", "F", "G", "H", "J", "K", "L", "Ş", "İ"],
      ["Z", "C", "V", "B", "N", "M", "Ö", "Ç"]
    ];
    return Column(children: [
      ...rows.map((row) => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: row
              .map((l) => GestureDetector(
                  onTap: () => _onKeyTap(l),
                  child: Container(
                      width: 30,
                      height: 45,
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                          color: _letterColors[l] ?? Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: Colors.grey.shade300)),
                      child: Center(
                          child: Text(l,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: _letterColors[l] != null
                                      ? Colors.white
                                      : Colors.black))))))
              .toList())),
      const SizedBox(height: 10),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        ElevatedButton(onPressed: _submit, child: const Text('GİR')),
        const SizedBox(width: 10),
        ElevatedButton(
            onPressed: () => setState(() {
                  if (_currentGuess.isNotEmpty)
                    _currentGuess =
                        _currentGuess.substring(0, _currentGuess.length - 1);
                }),
            child: const Icon(Icons.backspace)),
      ])
    ]);
  }
}
