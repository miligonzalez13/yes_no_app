import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import agregado previamente
import 'package:yes_no_app/config/dominio/mesagge.dart';
import 'package:yes_no_app/config/presentación/provider/chat_provider.dart'; // Ruta ajustada
import 'package:yes_no_app/config/presentación/widgets/my_message_buble.dart'; // Ruta ajustada
import 'package:yes_no_app/config/presentación/widgets/otros_message_buble.dart'; // Ruta ajustada
import 'package:yes_no_app/config/presentación/widgets/shared/message_field_box.dart'; // Ruta ajustada

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(5.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://i.pinimg.com/736x/37/ac/93/37ac93d784624df1fdcffc55168502d4.jpg',
            ),
          ),
        ),
        title: const Text("Homero"), //nombre del contacto
        centerTitle: false,
      ),
      body: const _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  const _ChatView();

  @override
  Widget build(BuildContext context) {
    // Referencia al provider (pendiente a los cambios que ocurren en la clase)
    final chatProvider = context.watch<ChatProvider>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              // Dentro del ListView se encuentra el scroll
              child: ListView.builder(
                controller: chatProvider.chatScrollController, // enlazar con el scrollcontroller
                itemCount: chatProvider.messageList.length, // saber cuántos mensajes hay
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];

                  // Identificar de quién es el mensaje para abrir la clase correspondiente
                  return (message.yooEl == YooEl.hers)
                      ? OtrosMessageBubble(message: message)
                      : MyMessageBubble(message: message);
                },
              ),
            ),

            // Caja de texto inferior para enviar mensajes
            MessageFieldBox(
              onValue: (value) => chatProvider.sendMessage(value),
            ),
          ],
        ),
      ),
    );
  }
}