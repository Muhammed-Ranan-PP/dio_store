import 'package:dio/dio.dart';
import 'package:dio_store/model/product_model.dart';

class ApiService {
  final Dio dio = Dio(BaseOptions(baseUrl: "https://fakestoreapi.com"));
  Future<List<ProductModel>> fetchProduct() async {
    final respone = await dio.get("/products");
    final List data = respone.data;
    return data.map((json) => ProductModel.fromJson(json)).toList();
  }

  Future<ProductModel> addProduct() async {
    final response = await dio.post(
      "/products",
      data: {
        "title": "New Phone",
        "price": 500,
        "description": "My New Phone",
        "image": "https://i.pravtar.cc",
        "category": "electronics",
      },
    );
    return ProductModel.fromJson(response.data);
  }
}
