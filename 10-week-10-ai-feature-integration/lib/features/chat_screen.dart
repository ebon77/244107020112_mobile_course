import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../ai/ai_service.dart';

final aiServiceProvider = Provider<AIService>((ref) => AIService());

class ChatMessage {
  ChatMessage({required this.text, required this.isUser, required this.timestamp});
  final String text;
  final bool isUser;
  final DateTime timestamp;
}

class ChatMessagesNotifier extends StateNotifier<List<ChatMessage>> {
  ChatMessagesNotifier(this._aiService)
      : super([
          ChatMessage(
            text: 'Halo! Saya asisten AI Anda. Ada yang bisa saya bantu terkait catatan atau tugas Anda?',
            isUser: false,
            timestamp: DateTime.now(),
          )
        ]);

  final AIService _aiService;
  bool isLoading = false;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty || isLoading) return;

    final userMsg = ChatMessage(text: text, isUser: true, timestamp: DateTime.now());
    state = [...state, userMsg];
    isLoading = true;

    try {
      final reply = await _aiService.ask(text);
      final aiMsg = ChatMessage(text: reply, isUser: false, timestamp: DateTime.now());
      state = [...state, aiMsg];
    } catch (e) {
      final errorMsg = ChatMessage(
        text: 'Layanan AI Sibuk — ${e.toString().replaceAll('Exception: ', '')} Coba lagi nanti atau gunakan mode offline.',
        isUser: false,
        timestamp: DateTime.now(),
      );
      state = [...state, errorMsg];
    } finally {
      isLoading = false;
    }
  }
}

final chatMessagesProvider =
    StateNotifierProvider<ChatMessagesNotifier, List<ChatMessage>>((ref) {
  return ChatMessagesNotifier(ref.watch(aiServiceProvider));
});

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final TextEditingController _apiKeyController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadExistingKey();
  }

  Future<void> _loadExistingKey() async {
    final key = await ref.read(aiServiceProvider).getApiKey();
    if (key != null && mounted) {
      _apiKeyController.text = key;
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _showApiKeyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pengaturan API Key Gemini'),
        content: TextField(
          controller: _apiKeyController,
          decoration: const InputDecoration(
            labelText: 'Gemini API Key',
            hintText: 'Masukkan API Key Anda',
            border: OutlineInputBorder(),
          ),
          obscureText: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              await ref.read(aiServiceProvider).saveApiKey(_apiKeyController.text);
              if (mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('API Key berhasil disimpan securely!')),
                );
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(chatMessagesProvider);
    _scrollToBottom();

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Chat Assistant'),
        actions: [
          IconButton(
            icon: const Icon(Icons.key),
            tooltip: 'Pengaturan API Key',
            onPressed: () => _showApiKeyDialog(context),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: confidentialPadding,
            color: Colors.amber.shade100,
            child: const Row(
              children: [
                Icon(Icons.privacy_tip, size: 20, color: Colors.brown),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Privasi: Jangan kirim NIK, no. telepon, atau data sensitif!',
                    style: TextStyle(fontSize: 12, color: Colors.brown),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                return Align(
                  alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(12),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                    ),
                    decoration: BoxDecoration(
                      color: msg.isUser ? Colors.blue.shade100 : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      msg.text,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Ketik pesan atau pertanyaan ke AI...',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    onSubmitted: (val) {
                      if (val.trim().isNotEmpty) {
                        ref.read(chatMessagesProvider.notifier).sendMessage(val);
                        _controller.clear();
                      }
                    },
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  color: Colors.blue,
                  onPressed: () {
                    final text = _controller.text;
                    if (text.trim().isNotEmpty) {
                      ref.read(chatMessagesProvider.notifier).sendMessage(text);
                      _controller.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

const EdgeInsets confidentialPadding = EdgeInsets.all(8.0);
