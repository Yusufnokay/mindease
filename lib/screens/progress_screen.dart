import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/mood_provider.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final moodProvider = Provider.of<MoodProvider>(context);
    final stats = moodProvider.getMoodStats();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'İlerleme',
          style: GoogleFonts.poppins(
            color: const Color(0xFF2D3748),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Stats overview
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ruh Hali İstatistikleri',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF2D3748),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 200,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: 40,
                      sections: _generatePieChartSections(stats),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildLegend(),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Mood entries count
          _buildStatCard(
            title: 'Toplam Kayıt',
            value: moodProvider.moodEntries.length.toString(),
            emoji: '📊',
            color: const Color(0xFF6B8CFF),
          ),
          
          const SizedBox(height: 16),
          
          // Streak card
          _buildStatCard(
            title: 'Bu Hafta',
            value: '${moodProvider.moodEntries.where((e) {
              final now = DateTime.now();
              final weekAgo = now.subtract(const Duration(days: 7));
              return e.timestamp.isAfter(weekAgo);
            }).length} gün',
            emoji: '🔥',
            color: const Color(0xFFF59E0B),
          ),
          
          const SizedBox(height: 16),
          
          // Most common mood
          _buildStatCard(
            title: 'En Sık Hissettiğin',
            value: _getMostCommonMood(stats),
            emoji: _getMoodEmoji(_getMostCommonMood(stats)),
            color: const Color(0xFF10B981),
          ),
          
          const SizedBox(height: 20),
          
          // Recent entries
          Text(
            'Son Kayıtlar',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2D3748),
            ),
          ),
          const SizedBox(height: 12),
          
          ...moodProvider.moodEntries.take(5).map((entry) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Text(
                    _getMoodEmoji(entry.mood),
                    style: const TextStyle(fontSize: 32),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _getMoodText(entry.mood),
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF2D3748),
                          ),
                        ),
                        Text(
                          _formatDate(entry.timestamp),
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: const Color(0xFF718096),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  List<PieChartSectionData> _generatePieChartSections(Map<String, int> stats) {
    final colors = {
      'happy': const Color(0xFF10B981),
      'good': const Color(0xFF6B8CFF),
      'neutral': const Color(0xFF718096),
      'sad': const Color(0xFF8B5CF6),
      'anxious': const Color(0xFFF59E0B),
    };

    final total = stats.values.fold(0, (sum, count) => sum + count);
    if (total == 0) {
      return [
        PieChartSectionData(
          value: 1,
          color: const Color(0xFF718096),
          title: '',
          radius: 50,
        ),
      ];
    }

    return stats.entries.where((e) => e.value > 0).map((entry) {
      final percentage = (entry.value / total * 100).toStringAsFixed(0);
      return PieChartSectionData(
        value: entry.value.toDouble(),
        color: colors[entry.key],
        title: '$percentage%',
        radius: 50,
        titleStyle: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  Widget _buildLegend() {
    final items = [
      {'label': 'Mutlu', 'color': const Color(0xFF10B981)},
      {'label': 'İyi', 'color': const Color(0xFF6B8CFF)},
      {'label': 'Normal', 'color': const Color(0xFF718096)},
      {'label': 'Üzgün', 'color': const Color(0xFF8B5CF6)},
      {'label': 'Endişeli', 'color': const Color(0xFFF59E0B)},
    ];

    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: items.map((item) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: item['color'] as Color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              item['label'] as String,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: const Color(0xFF718096),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String emoji,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 30)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: const Color(0xFF718096),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2D3748),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getMostCommonMood(Map<String, int> stats) {
    if (stats.values.every((v) => v == 0)) return 'Yok';
    
    var maxMood = 'neutral';
    var maxCount = 0;
    
    stats.forEach((mood, count) {
      if (count > maxCount) {
        maxCount = count;
        maxMood = mood;
      }
    });
    
    return _getMoodText(maxMood);
  }

  String _getMoodText(String mood) {
    switch (mood) {
      case 'happy':
        return 'Mutlu';
      case 'good':
        return 'İyi';
      case 'neutral':
        return 'Normal';
      case 'sad':
        return 'Üzgün';
      case 'anxious':
        return 'Endişeli';
      default:
        return 'Bilinmeyen';
    }
  }

  String _getMoodEmoji(String mood) {
    switch (mood) {
      case 'happy':
      case 'Mutlu':
        return '😊';
      case 'good':
      case 'İyi':
        return '🙂';
      case 'neutral':
      case 'Normal':
        return '😐';
      case 'sad':
      case 'Üzgün':
        return '😔';
      case 'anxious':
      case 'Endişeli':
        return '😰';
      default:
        return '😐';
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    
    if (diff.inDays == 0) {
      return 'Bugün';
    } else if (diff.inDays == 1) {
      return 'Dün';
    } else if (diff.inDays < 7) {
      return '${diff.inDays} gün önce';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
