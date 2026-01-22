import 'package:flutter/material.dart';
import 'package:yes_no_app/config/dominio/mesagge.dart';

class OtrosMessageBubble extends StatelessWidget {
  final Message message;
  final String contactName;

  const OtrosMessageBubble({
    super.key,
    required this.message,
    required this.contactName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 77, 55, 64),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              message.text,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),

        // Si message.imageUrl es nulo, esta parte no se renderiza.
        if (message.imageUrl != null) ...[
          const SizedBox(height: 5),
          _ImageBubble(
            imageUrl: message.imageUrl!,
            contactName: contactName,
          ), // Validamos que no sea nulo
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _ImageBubble extends StatelessWidget {
  final String imageUrl;
  final String contactName;

  const _ImageBubble({required this.imageUrl, required this.contactName});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        imageUrl,
        width: size.width * 0.7,
        height: 150,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;

          return Container(
            width: size.width * 0.7,
            height: 150,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Text('$contactName está enviando un GIF...'),
          );
        },
        // OPCIONAL: Manejo de errores de carga
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: size.width * 0.7,
            height: 150,
            color: Colors.grey[300],
            child: const Center(child: Text('No se pudo cargar el GIF')),
          );
        },
      ),
    );
  }
}
