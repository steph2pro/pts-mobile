// content_api.dart
import 'package:dio/dio.dart';
import 'package:ptsmobile/src/datasource/api_exception.dart';
import 'package:ptsmobile/src/features/profile/models/content_models.dart';
import 'dio_client.dart';

class ContentApi {
  final DioClient _client = DioClient();

  Future<List<Service>> getServices() async {
    try {
      final response = await _client.get('/api/v1/services');
      return (response.data['services'] as List)
          .map((serviceJson) => Service.fromJson(serviceJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Testimonial>> getTemoignages() async {
    try {
      final response = await _client.get('/api/v1/testimonials');
      return (response.data['testimonials'] as List)
          .map((testimonialJson) => Testimonial.fromJson(testimonialJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<FAQ>> getFAQ() async {
    try {
      final response = await _client.get('/api/v1/faq');
      return (response.data['faqs'] as List)
          .map((faqJson) => FAQ.fromJson(faqJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<void> envoyerMessageContact(ContactForm form) async {
    try {
      await _client.post(
        '/api/v1/contact',
        data: form.toJson(),
      );
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur d\'envoi',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }
}