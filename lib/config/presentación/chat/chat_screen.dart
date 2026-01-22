import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/config/dominio/mesagge.dart';
import 'package:yes_no_app/config/presentación/provider/chat_provider.dart'; // Ruta ajustada
import 'package:yes_no_app/config/presentación/widgets/my_message_buble.dart'; // Ruta ajustada
import 'package:yes_no_app/config/presentación/widgets/otros_message_buble.dart'; // Ruta ajustada
import 'package:yes_no_app/config/presentación/widgets/shared/message_field_box.dart'; // Ruta ajustada

// Aquí se asume la existencia de ContactProvider
class ContactProvider extends ChangeNotifier {
  String _contactName = 'Shrek';

  String get contactName => _contactName;

  void setContactName(String newName) {
    if (_contactName != newName) {
      _contactName = newName;
      notifyListeners();
    }
  }
}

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
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRz3bEaGE0uAGisdzBcyPOqXuTivw_molRMuQ&s',
            ),
          ),
        ),
        // INICIO: Código reemplazado para el title
        title: Consumer<ContactProvider>(
          builder: (context, contactProvider, child) {
            return GestureDetector(
              onTap: () async {
                final newName = await showDialog<String>(
                  context: context,
                  builder: (context) {
                    String tempName = contactProvider.contactName;
                    return AlertDialog(
                      title: const Text("Cambiar nombre del contacto"),
                      content: TextField(
                        autofocus: true,
                        decoration: const InputDecoration(hintText: "Nombre"),
                        onChanged: (value) => tempName = value,
                        controller: TextEditingController(
                          text: contactProvider.contactName,
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Cancelar"),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, tempName),
                          child: const Text("Guardar"),
                        ),
                      ],
                    );
                  },
                );

                if (newName != null && newName.isNotEmpty) {
                  contactProvider.setContactName(newName);
                }
              },
              child: Text(contactProvider.contactName),
            );
          },
        ),
        // FIN: Código reemplazado para el title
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
                controller: chatProvider
                    .chatScrollController, // enlazar con el scrollcontroller
                itemCount: chatProvider
                    .messageList
                    .length, // saber cuántos mensajes hay
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];
                  final contactName = context
                      .watch<ContactProvider>()
                      .contactName;

                  // Identificar de quién es el mensaje para abrir la clase correspondiente
                  return (message.yooEl == YooEl.hers)
                      ? OtrosMessageBubble(
                          message: message,
                          contactName: contactName,
                        )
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
