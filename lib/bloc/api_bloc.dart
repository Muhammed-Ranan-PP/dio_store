import 'package:dio_store/bloc/api_event.dart';
import 'package:dio_store/bloc/api_state.dart';
import 'package:dio_store/service/api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ApiBloc extends Bloc<ApiEvent, ApiState> {
  final ApiService apiService;
  ApiBloc(this.apiService) : super(ApiInitial()) {
    on<FetchProduct>((event, emit) async {
      emit(ApiLoading());

      try {
        final product = await apiService.fetchProduct();
        emit(ApiSuccess(product));
      } catch (e) {
        emit(ApiError(e.toString()));
      }
    });
    on<AddProduct>((event, emit) async {
      emit(PostLoading());

      try {
        final product = await apiService.addProduct();
        emit(PostSuccess(product));
      } catch (e) {
        emit(ApiError(e.toString()));
      }
    });
  }
}
