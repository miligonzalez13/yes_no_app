import 'package:flutter/material.dart';
import 'package:yes_no_app/config/dominio/mesagge.dart';

class MyMessageBubble extends StatelessWidget {
  final Message message;

  const MyMessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final isRead = message.status == MessageStatus.read;
    final isSent = message.status == MessageStatus.sent;

    IconData getStatusIcon() {
      if (isRead) return Icons.done_all;
      if (isSent) return Icons.done;
      return Icons.access_time; // reloj mientras se envía
    }

    Color getStatusColor() {
      if (isRead) return Colors.white;
      return Colors.black;
    }

    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 15, 129, 204),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Flexible(
              child: Text(
                message.text,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(width: 6),
            Icon(
              getStatusIcon(),
              size: 16,
              color: getStatusColor(),
            ),
          ],
        ),
      ),
    );
  }
}
