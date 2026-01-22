import 'package:flutter/material.dart';
import 'package:yes_no_app/config/helpers/get_answer.dart';
import 'package:yes_no_app/config/dominio/mesagge.dart';

class ChatProvider extends ChangeNotifier {
  final GetAnswer getAnswer = GetAnswer();
  final ScrollController chatScrollController = ScrollController();

  List<Message> messageList = [];

  Future<void> sendMessage(String texto) async {
    if (texto.isEmpty) return;

    final newMessage = Message(text: texto, yooEl: YooEl.me);
    messageList.add(newMessage);
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300));
    newMessage.status = MessageStatus.sent; //¡¡Marca como enviado el mensaje
    notifyListeners();

    await moveScrollToBottom();

    if (texto.endsWith('?')) {
      herReply(newMessage); // le pasamos el mensaje del usuario
    }
  }

  Future<void> herReply(Message userMessage) async {
    final herMessage = await getAnswer.getAnswer();
    messageList.add(herMessage);

    //¡¡cuando el bot responde, se marca como leído el último mensaje del usuario
    userMessage.status = MessageStatus.read;
    notifyListeners();

    await moveScrollToBottom();
  }

  Future<void> moveScrollToBottom() async {
    await Future.delayed(const Duration(milliseconds: 100));
    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}
