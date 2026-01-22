// Cambiado de YooE1 a YooEl (letra L)
enum YooEl { me, hers }

// ¡¡Para ver estado del mensaje (enviado, leído)
enum MessageStatus { sending, sent, read }

class Message {
  final String text;
  final String? imageUrl;
  final YooEl yooEl;

  // Nuevo campo de estado del mensaje 
  MessageStatus status;

  Message({
    required this.text,
    this.imageUrl,
    required this.yooEl,
    this.status = MessageStatus.sending, // por defecto al crear
  });
}
