import 'package:dio_store/bloc/api_bloc.dart';
import 'package:dio_store/bloc/api_event.dart';
import 'package:dio_store/bloc/api_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ApiBloc>().add(FetchProduct());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products")),
      body: BlocBuilder<ApiBloc, ApiState>(
        builder: (context, state) {
          if (state is ApiLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is ApiSuccess) {
            return ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                final product = state.products[index];
                return ListTile(
                  title: Text(product.id.toString()),
                  subtitle: Column(
                    children: [
                      Text("Title: ${product.title}"),
                      Text("Price: ${product.price}"),
                      Text("Description: ${product.description}"),
                      Text("Category: ${product.category}"),
                      Text("Image: ${product.image}"),
                    ],
                  ),
                );
              },
            );
          }
          if (state is ApiError) {
            return Center(child: Text(state.message));
          }
          if (state is PostLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is PostSuccess) {
            final product = state.product;
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Product added Successfully"),
                  Text("Id: ${product.id}"),
                  Text("Title: ${product.title}"),
                  Text("Price: ${product.price}"),
                ],
              ),
            );
          }
          return Center(child: Text("No Products"));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<ApiBloc>().add(AddProduct());
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
