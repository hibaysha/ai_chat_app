import 'package:ai_chat_app/chat_page/chat_page.dart';
import 'package:ai_chat_app/home/language_dropdown.dart';
import 'package:flutter/material.dart';

// Chat History Manager
class ChatHistoryManager {
  static final ChatHistoryManager _instance = ChatHistoryManager._internal();
  factory ChatHistoryManager() => _instance;
  ChatHistoryManager._internal();

  final List<ChatHistoryItem> _chatHistory = [];

  List<ChatHistoryItem> get chatHistory => List.unmodifiable(_chatHistory);
  //This provides read-only access to the list

  void addChatHistory(String userMessage, String aiResponse) {
    final existingIndex = _chatHistory.indexWhere(
      (item) => item.userMessage == userMessage,
    );

    if (existingIndex != -1) {
      // Update existing chat
      _chatHistory[existingIndex] = ChatHistoryItem(
        userMessage: userMessage,
        aiResponse: aiResponse,
      );
    } else {
      // Add new chat
      _chatHistory.insert(
        0,
        ChatHistoryItem(userMessage: userMessage, aiResponse: aiResponse),
      );
    }

    // Keep only last 20 conversations
    if (_chatHistory.length > 20) {
      _chatHistory.removeRange(20, _chatHistory.length);
    }
  }

  void clearHistory() {
    _chatHistory.clear();
  }
}

class ChatHistoryItem {
  final String userMessage;
  final String aiResponse;

  ChatHistoryItem({required this.userMessage, required this.aiResponse});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ChatHistoryManager _historyManager = ChatHistoryManager();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF221F20),
      body: CustomScrollView(
        slivers: [
          // Header as a sliver
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFAC1ED6), Color(0xFFC26E73)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CircleAvatar(
                        backgroundColor: Colors.white24,
                        child: Icon(Icons.menu, color: Colors.white),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF221F20),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Try premium',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Title and other content
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // Title
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Create, explore,\nbe inspired',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Feature Cards Row
                SizedBox(
                  height: 150,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      GestureDetector(
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ChatPage()),
                          );
                          // Refresh the home screen when returning from chat
                          setState(() {});
                        },
                        child: FeatureCard(title: "AI for general\nknowledge"),
                      ),
                      GestureDetector(
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ChatPage()),
                          );
                          setState(() {});
                        },
                        child: FeatureCard(title: "AI text\ngenerator"),
                      ),
                      GestureDetector(
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ChatPage()),
                          );
                          setState(() {});
                        },
                        child: FeatureCard(title: "AI code\ngenerator"),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Language Dropdown
                // function not added
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: LanguageDropdown(
                    initialValue: 'English',
                    width: 200,
                    onChanged: (selectedLanguage) {
                      print('Selected: $selectedLanguage');
                    },
                  ),
                ),

                const SizedBox(height: 30),

                // History Section Header
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'History',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),

          // History List as a sliver
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final chatHistory = _historyManager.chatHistory;

                if (chatHistory.isEmpty) {
                  return Container(
                    height: 200,
                    child: const Center(
                      child: Text(
                        'No chat history yet.\nStart a conversation to see your history here.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white54, fontSize: 16),
                      ),
                    ),
                  );
                }

                final historyItem = chatHistory[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 2, left: 20, right: 20),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 0,
                    ),
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.edit,
                        color: Color(0xFFAC1ED6),
                        size: 20,
                      ),
                    ),
                    title: const Text(
                      'Text writer',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      historyItem.userMessage.length > 60
                          ? '${historyItem.userMessage.substring(0, 60)}...'
                          : historyItem.userMessage,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white54,
                      size: 16,
                    ),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => ChatPage(
                                initialMessage: historyItem.userMessage,
                              ),
                        ),
                      );
                      setState(() {});
                    },
                  ),
                );
              },
              childCount:
                  _historyManager.chatHistory.isEmpty
                      ? 1
                      : _historyManager.chatHistory.length,
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final String title;
  const FeatureCard({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white54, width: 1),
        borderRadius: BorderRadius.circular(20),
        color: Colors.transparent,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Align(
            alignment: Alignment.bottomRight,
            child: Icon(Icons.arrow_outward, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}
