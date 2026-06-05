import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];

  @override
  void initState() {
    super.initState();
    _messages.add(ChatMessage(
      text:
          'Merhaba! Ben MindEase AI asistanınızım. Size nasıl yardımcı olabilirim? Duygularınızı benimle paylaşabilir, stres yönetimi teknikleri öğrenebilir veya sadece sohbet edebilirsiniz. 😊',
      isUser: false,
      timestamp: DateTime.now(),
    ));
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(
        text: _messageController.text,
        isUser: true,
        timestamp: DateTime.now(),
      ));
    });

    final userMessage = _messageController.text;
    _messageController.clear();

    // Scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });

    // Simulate AI response
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _messages.add(ChatMessage(
          text: _getAIResponse(userMessage),
          isUser: false,
          timestamp: DateTime.now(),
        ));
      });

      Future.delayed(const Duration(milliseconds: 100), () {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    });
  }

  String _getAIResponse(String message) {
    final lowerMessage = message.toLowerCase();

    if (lowerMessage.contains('üzgün') ||
        lowerMessage.contains('mutsuz') ||
        lowerMessage.contains('kötü')) {
      return 'Üzgün hissettiğinizi duyduğuma üzüldüm. Bu duyguları yaşamak normaldir. Kendinize karşı nazik olmayı deneyin. Derin nefes egzersizleri veya kısa bir meditasyon yapmak ister misiniz? Size rehberlik edebilirim. 💙';
    } else if (lowerMessage.contains('kaygı') ||
        lowerMessage.contains('endişe') ||
        lowerMessage.contains('stres')) {
      return 'Kaygı ve stres yaşıyorsunuz anladığım kadarıyla. Bunlar çok yaygın duygulardır. Size yardımcı olabilecek bazı teknikler: Derin nefes alma (4 saniye nefes al, 7 saniye tut, 8 saniye ver), progresif kas gevşetme, veya zihin dağıtıcı aktiviteler. Hangisini denemek istersiniz?';
    } else if (lowerMessage.contains('uyku') ||
        lowerMessage.contains('uykusuz')) {
      return 'Uyku sorunları ruh sağlığını önemli ölçüde etkiler. İyi bir uyku için öneriler: Düzenli uyku saatleri, yatak odasını karanlık ve serin tutmak, ekran kullanımını azaltmak, gevşeme egzersizleri. Uyumadan önce rehberli meditasyon denemek ister misiniz?';
    } else if (lowerMessage.contains('mutlu') ||
        lowerMessage.contains('iyi') ||
        lowerMessage.contains('harika')) {
      return 'Ne güzel! Mutlu olduğunuzu duymak harika. Bu pozitif enerjiyi korumak için şükür günlüğü tutmayı veya sevdiğiniz aktiviteler yapmayı öneriyorum. Size günlük şükür egzersizi önerebilirim. 😊';
    } else if (lowerMessage.contains('yalnız') ||
        lowerMessage.contains('kimse')) {
      return 'Yalnızlık hissetmek zor olabilir. Unutmayın ki, bu duygular geçicidir ve siz değerli birisiniz. Topluluk forumumuza katılarak benzer deneyimleri olan insanlarla bağlantı kurabilirsiniz. Size ait olduğunuz bir yer var. 🤗';
    } else if (lowerMessage.contains('teşekkür') ||
        lowerMessage.contains('sağol')) {
      return 'Rica ederim! Size yardımcı olabildiğime sevindim. Her zaman buradayım. Başka bir konuda konuşmak ister misiniz? 💚';
    } else {
      return 'Anlıyorum. Duygularınızı benimle paylaştığınız için teşekkür ederim. Size nasıl yardımcı olabilirim? Meditasyon, nefes egzersizleri veya başka bir aktivite denemek ister misiniz?';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6B8CFF),
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text('🤖', style: TextStyle(fontSize: 20)),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Asistan',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Her zaman çevrimiçi',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Messages list
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return _buildMessageBubble(message);
              },
            ),
          ),

          // Input field
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F6FA),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: TextField(
                        controller: _messageController,
                        decoration: InputDecoration(
                          hintText: 'Mesajınızı yazın...',
                          hintStyle: GoogleFonts.poppins(
                            color: const Color(0xFF718096),
                          ),
                          border: InputBorder.none,
                        ),
                        maxLines: null,
                        textCapitalization: TextCapitalization.sentences,
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFF6B8CFF),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white),
                      onPressed: _sendMessage,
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

  Widget _buildMessageBubble(ChatMessage message) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) ...[
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF6B8CFF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('🤖', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: message.isUser ? const Color(0xFF6B8CFF) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: message.isUser
                          ? Colors.white
                          : const Color(0xFF2D3748),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('HH:mm').format(message.timestamp),
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: message.isUser
                          ? Colors.white.withOpacity(0.7)
                          : const Color(0xFF718096),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (message.isUser) ...[
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(left: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFE8ECFF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Icon(Icons.person, size: 18, color: Color(0xFF6B8CFF)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}
