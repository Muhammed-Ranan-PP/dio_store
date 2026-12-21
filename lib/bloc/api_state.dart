import 'package:dio_store/model/product_model.dart';

abstract class ApiState {}

class ApiInitial extends ApiState{}

class ApiLoading extends ApiState{}
class ApiSuccess extends ApiState{
  final List<ProductModel>products;
  ApiSuccess(this.products);
}
class ApiError extends ApiState{
  final String message;
  ApiError(this.message);
}
class PostLoading extends ApiState{}

class PostSuccess extends ApiState{
  final ProductModel product;
  PostSuccess(this.product);
}