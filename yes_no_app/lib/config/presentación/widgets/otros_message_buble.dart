import 'package:flutter/material.dart';
import 'package:yes_no_app/config/dominio/mesagge.dart';

class OtrosMessageBubble extends StatelessWidget {
  const OtrosMessageBubble({
    super.key,
    required this.message,
  });

  final Message message;

  @override
  Widget build(BuildContext context) {
    

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 68, 72, 92),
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
          const SizedBox(height: 5), // Espacio antes de la imagen
          _ImageBubble(imageUrl: message.imageUrl!), // Validamos que NO sea nulo
          const SizedBox(height: 10), // Espacio después de la imagen
        ],
      ],
    );
  }
}

class _ImageBubble extends StatelessWidget {
  final String imageUrl;

  const _ImageBubble({
    required this.imageUrl,
  });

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
      ),
    );
  }
}
