import 'package:dio/dio.dart';
import 'package:dio_store/model/product_model.dart';

class ApiService {
  final Dio dio = Dio(BaseOptions(baseUrl: "https://fakestoreapi.com"));
  Future<List<ProductModel>> fetchProduct() async {
    final respone = await dio.get("/products");
    final List data = respone.data;
    return data.map((json) => ProductModel.fromJson(json)).toList();
  }
}
