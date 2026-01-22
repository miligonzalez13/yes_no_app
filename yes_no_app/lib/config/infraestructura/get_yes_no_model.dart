import 'package:yes_no_app/config/dominio/mesagge.dart';

class GetYesNoModel {
  final String answer;
  final bool forced;
  final String image;

  GetYesNoModel({
    required this.answer,
    required this.forced,
    required this.image,
  });
  
  // Método que crea el objeto modelo a partir del JSON (Map)
  factory GetYesNoModel.fromJsonMap(Map<String, dynamic> json)
  => GetYesNoModel(
      answer: json["answer"],
      forced: json["forced"],
      image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "answer": answer,
    "forced": forced,
    "image": image,
  };

  // Método que convierte el Modelo (infraestructura) a la Entidad (dominio) Message
  Message toMessageEntity () => Message(
    // Regla de negocio: Cambiar a español
    text: answer == 'yes' ? 'Sí' : (answer == 'no' ? 'No' : 'Tal vez'),
    yooEl: YooEl.hers,
    imageUrl: image
  );
}