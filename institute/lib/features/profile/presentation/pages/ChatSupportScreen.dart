import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';

class ChatSupportScreen extends StatefulWidget {
  static const String name = "ChatSupportScreen";
  const ChatSupportScreen({super.key});

  @override
  State<ChatSupportScreen> createState() => _ChatSupportScreenState();
}

class _ChatSupportScreenState extends State<ChatSupportScreen> {
  final TextEditingController _txtQuery = TextEditingController();
  late OpenAI openAI;
  Future<ChatCTResponse?>? _chatResponseFuture;
  List<Map<String, String>> _messages = [];

  @override
  void initState() {
    super.initState();
    openAI = OpenAI.instance.build(
      token:
          'YOUR_OPENAI_API_KEY_HERE', // Replace with your OpenAI API key
      baseOption: HttpSetup(
        receiveTimeout: const Duration(seconds: 20),
        connectTimeout: const Duration(seconds: 20),
      ),
      enableLog: true,
    );
  }

  void _sendQuery() async {
    final userMessage = _txtQuery.text;
    setState(() {
      _messages.add({"role": "user", "content": userMessage});
      _txtQuery.clear();
    });

    final request = ChatCompleteText(
      messages:  [
        Map.of({"role": "user", "content": userMessage})
      ], maxToken: 200, model: Gpt4oMiniChatModel()// Using latest model
    );

    setState(() {
      _chatResponseFuture = openAI.onChatCompletion(request: request);
    });

    final response = await _chatResponseFuture;
    final botMessage = response?.choices.last.message?.content ?? "Error".tr();

    setState(() {
      _messages.add({"role": "bot", "content": botMessage});
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text('chat_support'.tr()),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isUser = message["role"] == "user";
                return ListTile(
                  title: Align(
                    alignment:
                        isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      padding: EdgeInsets.all(10.0),
                      decoration: BoxDecoration(
                        color: isUser ? Colors.blueAccent : Colors.grey[300],
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Text(
                        message["content"]!,
                        style: TextStyle(
                            color: isUser ? Colors.white : Colors.black),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          _inputCard(size),
        ],
      ),
    );
  }

  Widget _inputCard(Size size) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      alignment: Alignment.bottomCenter,
      width: size.width,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.12),
            offset: const Offset(0, -3),
            blurRadius: 6,
            spreadRadius: .5,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "type_your_message".tr(),
              ),
              controller: _txtQuery,
              maxLines: 1,
              textInputAction: TextInputAction.send,
              onSubmitted: (value) => _sendQuery(),
            ),
          ),
          IconButton(
            icon: Icon(Icons.send, color: Colors.blueAccent),
            onPressed: _sendQuery,
          ),
        ],
      ),
    );
  }
}
