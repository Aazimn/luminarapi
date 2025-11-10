import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:luminarapi/models/products_all.dart/products_all.dart';
// import 'package:luminarapi/models/products_all.dart/products_all.dart';

import 'package:luminarapi/services/api_service.dart';
import 'package:luminarapi/services/user_services.dart';
import 'package:luminarapi/views/dashboard.dart';
import 'package:luminarapi/views/edit_product.dart';

class Myproducts extends StatefulWidget {
  const Myproducts({super.key});

  @override
  State<Myproducts> createState() => _MyproductsState();
}

class _MyproductsState extends State<Myproducts> {
  ApiService apiService = ApiService();
  UserService userService = UserService();
  List<Data>? productlist = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetch();
  }

  Future<void> fetch() async {
    var key = await userService.getAccessToken();
    productlist = await apiService.myproductlist(key!);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => Dashboard()),
            );
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: _body(),
    );
  }

  Widget _body() {
    if (productlist == null) {
      return Center(child: CircularProgressIndicator());
    } else if (productlist!.isEmpty) {
      return Center(child: Text("No Data"));
    } else {
      return ListView.builder(
        itemCount: productlist!.length,
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      EditProduct(product: productlist![index]),
                ),
              );
            },
            title: Text("${productlist![index].name}"),
            subtitle: Text("${productlist![index].description}"),
            trailing: IconButton(
              onPressed: () async {
                bool? result = await apiService.deleteproduct(
                  id: "${productlist![index].id}",
                );
                if (result!) {
                  productlist!.removeAt(index);
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Item Deleted")));
                  setState(() {});
                }
              },
              icon: Icon(Icons.delete),
            ),
          );
        },
      );
    }
  }
}
