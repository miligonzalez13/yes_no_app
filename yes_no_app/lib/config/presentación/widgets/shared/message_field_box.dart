import 'package:flutter/material.dart';

class MessageFieldBox extends StatelessWidget {
  
  // Función que se ejecutará cuando el usuario envíe el mensaje
  final ValueChanged<String> onValue;

  const MessageFieldBox({
    super.key,
    required this.onValue,
  });

  @override
  Widget build(BuildContext context) {
    // 1. Controlador para el texto
    final textController = TextEditingController();
    
    // 2. Variable para manejar el enfoque (focus) del input
    final focusNode = FocusNode();

    // 3. Decoración del input
    final outlineInputBorder = UnderlineInputBorder(
      borderSide: const BorderSide(color: Colors.transparent),
      borderRadius: BorderRadius.circular(40),
    );

    final inputDecoration = InputDecoration(
      hintText: 'Escribe un mensaje aquí',
      enabledBorder: outlineInputBorder,
      focusedBorder: outlineInputBorder,
      filled: true,
      
      // 4. Ícono del botón de enviar
      suffixIcon: IconButton(
        icon: const Icon(Icons.send_outlined),
        onPressed: () {
          final textValue = textController.value.text;
          // Llama a la función de callback que enviará el mensaje al provider
          onValue(textValue);
          
          // Limpia el input y retorna el enfoque
          textController.clear();
          focusNode.requestFocus();
        },
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: TextFormField(
        // Retorna el enfoque al input después de enviar o tocar la pantalla
        onTapOutside: (event) {
          focusNode.unfocus();
        },
        
        focusNode: focusNode,
        controller: textController,
        decoration: inputDecoration,
        
        // 5. Envío al presionar 'Enter' en el teclado
        onFieldSubmitted: (value) {
          // Llama a la función de callback
          onValue(value);
          
          // Limpia el input y retorna el enfoque
          textController.clear();
          focusNode.requestFocus();
        },
      ),
    );
  }
}