import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/error/app_exception.dart';
import '../data/chat_repository.dart';
import '../domain/chat_message.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository _repository = ChatRepository();

  final List<ChatMessage> messages = [];
  bool isTyping = false;
  String? errorMessage;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    errorMessage = null;
    messages.add(ChatMessage(text: text, sender: MessageSender.user));
    notifyListeners();

    isTyping = true;
    notifyListeners();

    try {
      final fullResponse = await _repository.sendMessage(text);
      
      messages.add(ChatMessage(text: '', sender: MessageSender.ai));
      final aiIndex = messages.length - 1;
      
      isTyping = false;
      notifyListeners();

      String currentText = '';
      for (int i = 0; i < fullResponse.length; i++) {
        await Future.delayed(const Duration(milliseconds: 10));
        currentText += fullResponse[i];
        messages[aiIndex] =
            ChatMessage(text: currentText, sender: MessageSender.ai);
        notifyListeners();
      }
    } on AppException catch (e) {
      errorMessage = e.message;
      notifyListeners();
    } catch (e) {
      errorMessage = 'An unexpected error occurred.';
      notifyListeners();
    } finally {
      isTyping = false;
      notifyListeners();
    }
  }

  void clearError() {
    errorMessage = null;
    notifyListeners();
  }
}
