import 'package:flutter/material.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';
import '../widgets/message_bubble.dart';

class ChatDetailPage extends StatefulWidget {
  final ChatModel chat;

  const ChatDetailPage({super.key, required this.chat});

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // Sample messages sesuai wireframe
  late List<MessageModel> _messages;

  @override
  void initState() {
    super.initState();
    _messages = _getSampleMessages();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  List<MessageModel> _getSampleMessages() {
    final name = widget.chat.name;

    if (name == 'Pacar 1') {
      return const [
        MessageModel(
          id: '1',
          text: 'Sayang, kamu lagi dimana?',
          time: '10:28',
          isSent: false,
        ),
        MessageModel(
          id: '2',
          text: 'Lagi di rumah nih, kenapa sayang?',
          time: '10:29',
          isSent: true,
        ),
        MessageModel(
          id: '3',
          text: 'Kangen aja hehe 😊',
          time: '10:30',
          isSent: false,
        ),
        MessageModel(
          id: '4',
          text: 'Aku juga kangen banget sama kamu ❤️',
          time: '10:31',
          isSent: true,
        ),
        MessageModel(
          id: '5',
          text: 'Nanti sore mau kemana?',
          time: '10:32',
          isSent: false,
        ),
      ];
    } else if (name == 'Gebetan 1') {
      return const [
        MessageModel(
          id: '1',
          text: 'Eh tau gak tadi ada yang lucu banget',
          time: '09:10',
          isSent: false,
        ),
        MessageModel(
          id: '2',
          text: 'Apaan? cerita dong',
          time: '09:12',
          isSent: true,
        ),
        MessageModel(
          id: '3',
          text: 'Haha iya nih, lucu banget',
          time: '09:15',
          isSent: false,
        ),
      ];
    } else if (name == 'Mama') {
      return const [
        MessageModel(
          id: '1',
          text: 'Nak, udah makan belum?',
          time: 'Kemarin',
          isSent: false,
        ),
        MessageModel(
          id: '2',
          text: 'Belum ma, nanti dulu',
          time: 'Kemarin',
          isSent: true,
        ),
        MessageModel(
          id: '3',
          text: 'Jangan lupa makan siang ya nak',
          time: 'Kemarin',
          isSent: false,
        ),
      ];
    }

    return [];
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        MessageModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: text,
          time: _currentTime(),
          isSent: true,
        ),
      );
    });

    _messageController.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  String _currentTime() {
    final now = DateTime.now();
    return '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAE6DF), // wallpaper WhatsApp khas
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(child: _buildMessageList()),
          _buildInputBar(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF075E54),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: widget.chat.avatarColor,
            child: Text(
              widget.chat.avatarInitial,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.chat.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (widget.chat.isOnline)
                const Text(
                  'online',
                  style: TextStyle(color: Color(0xFFB2DFDB), fontSize: 12),
                ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.phone_outlined, color: Colors.white),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.videocam_outlined, color: Colors.white),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildMessageList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        return MessageBubble(message: _messages[index]);
      },
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      color: const Color(0xFFEAE6DF),
      child: Row(
        children: [
          // Text input field
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.emoji_emotions_outlined,
                      color: Color(0xFF8696A0),
                    ),
                    onPressed: () {},
                  ),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: const TextStyle(
                        color: Color(0xFF111B21),
                        fontSize: 15,
                      ),
                      decoration: const InputDecoration(
                        hintText: 'Ketik pesan',
                        hintStyle: TextStyle(color: Color(0xFF8696A0)),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.attach_file,
                      color: Color(0xFF8696A0),
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Send / Mic button
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _messageController,
            builder: (context, value, _) {
              final hasText = value.text.trim().isNotEmpty;
              return GestureDetector(
                onTap: hasText ? _sendMessage : null,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: Color(0xFF075E54),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    hasText ? Icons.send : Icons.mic,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
