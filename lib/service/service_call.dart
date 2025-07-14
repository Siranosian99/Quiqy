import 'package:dio/dio.dart';
import 'package:quiqy/models/quiz_model.dart';
import 'package:quiqy/service/service_consts.dart';

class ApiService{
  //?amount=50&difficulty=easy
  final _dio=Dio(BaseOptions(baseUrl: ServiceConsts().baseUrl));

  Future<List<QuizModel>> fetchData(int amount,String difficulty,String chooseType)async{
    List<QuizModel> quizs=[];
    final response=await _dio.get('?amount=$amount&difficulty=$difficulty&type=$chooseType');
    if(response.statusCode ==200){
      List<dynamic> data= response.data['results'];
      quizs = data.map((v) => QuizModel.fromJson(v)).toList();
      // print(quizs[0]);

    }
    return quizs;
  }
}