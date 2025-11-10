import 'package:flutter/material.dart';
import 'package:luminarapi/models/products_all.dart/products_all.dart';
import 'package:luminarapi/services/api_service.dart';
import 'package:luminarapi/services/user_services.dart';
import 'package:luminarapi/views/product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UserService userService = UserService();
  ApiService apiService = ApiService();
  List<Data>? productlist = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetch();
  }

  Future<void> fetch() async {
    var key = await userService.getAccessToken();
    productlist = await apiService.getproducts(key!);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _body(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Productsaddpage()),
          );
        },
        child: Text("Add"),
      ),
    );
  }

  Widget _body() {
    if (productlist == null || productlist!.isEmpty) {
      return Center(child: CircularProgressIndicator());
    } else {
      return ListView.builder(
        itemCount: productlist!.length,
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            // leading: CircleAvatar(
            //   child: Image.asset("${productlist![index].imageUrl}"),
            // ),
            title: Text("${productlist![index].name}"),
            subtitle: Text("${productlist![index].description}"),
            trailing: Text("${productlist![index].price}"),
          );
        },
      );
    }
  }
}
