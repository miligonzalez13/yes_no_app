import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart'; // Importante para el IOHttpClientAdapter
import 'package:yes_no_app/config/dominio/mesagge.dart';
import 'package:yes_no_app/config/infraestructura/get_yes_no_model.dart';

class GetAnswer {
  final _dio = Dio();

  GetAnswer() {
    // Este bloque soluciona el error CERTIFICATE_VERIFY_FAILED
    (_dio.httpClientAdapter as IOHttpClientAdapter).onHttpClientCreate =
        (client) {
          client.badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
          return client;
        };
  }

  Future<Message> getAnswer() async {
    try {
      final response = await _dio.get('https://yesno.wtf/api');

      final getYesNoModel = GetYesNoModel.fromJsonMap(response.data);

      return getYesNoModel.toMessageEntity();
    } catch (e) {
      // Si hay un error, lo lanzamos para manejarlo en el Provider
      throw Exception('Error al obtener la respuesta: $e');
    }
  }
}
