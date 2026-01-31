import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final service = GetIt.instance;

class JetService {
  Future<List<String>> fetchJets(String model) async{
    try{
      final response = await service<Dio>().get('/aircraft?manufacturer=&model=${model}');

      final List<dynamic> jets = response.data as List<dynamic>;

      return jets
        .map((jet) => (jet as Map<String, dynamic>)['manufacturer'] as String)
        .toList();
    } on DioException catch(e){
      print('API ERROR ${e.message}');
      if(e.response != null){
        print('Status: ${e.response?.statusCode}');
        print('Body: ${e.response?.data}');
      }
      return[];
    } catch (e){
      print('Unexpectederror $e');
      return[];
    }
  }
}