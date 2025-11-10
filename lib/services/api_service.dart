import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:luminarapi/models/products_all.dart/products_all.dart';

import 'package:luminarapi/models/user.dart';
import 'package:logger/logger.dart';
import 'package:luminarapi/services/user_services.dart';

class ApiService {
  final String baseurl = "https://freeapi.luminartechnohub.com";
  Logger logger = Logger();
  UserService userService = UserService();

  Future<User?> login({required String email, required String password}) async {
    Uri url = Uri.parse("$baseurl/login");

    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
    };

    var body = jsonEncode({"email": "$email", "password": "$password"});

    logger.i("$baseurl/login");
    logger.i("Headers : : $headers");
    logger.i("Body : : $body");

    try {
      final response = await http.post(url, headers: headers, body: body);
      logger.w("${response.body}");
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        var user = await User.fromJson(json);
        return user;
      }
    } catch (e) {
      logger.e("$e");
    }
  }

  Future<bool> registration({
    required String name,
    required String phone,
    required String place,
    required String pincode,
    required String password,
    required String email,
  }) async {
    Uri url = Uri.parse("$baseurl/registration/");

    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
    };

    var body = jsonEncode({
      "name": name,
      "phone": phone,
      "place": place,
      "pincode": pincode,
      "email": email,
      "password": password,
    });

    logger.i("$baseurl/registration/");
    logger.i("Headers : : $headers");
    logger.i("Body : : $body");

    try {
      final response = await http.post(url, headers: headers, body: body);
      logger.w("${response.body}");
      if (response.statusCode == 200) {
        return true;
      }
      return false;
    } catch (e) {
      logger.e("$e");
      return false;
    }
  }

  Future<List<Data>?> getproducts(String token) async {
    Uri url = Uri.parse("$baseurl/products-all/");

    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    logger.i("$baseurl/products-all/");
    logger.i("Headers : : $headers");

    try {
      final response = await http.get(url, headers: headers);
      logger.w("${response.body}");
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        var resp = ProductsAll.fromJson(json);
        return resp.data;
      }
    } catch (e) {
      logger.e("$e");
    }
  }

  Future<bool?> addproduct({
    required String name,
    required String description,
    required String price,
    required String stock,
    required String category,
    File? image,
  }) async {
    Uri url = Uri.parse("$baseurl/product-create/");
    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${await userService.getAccessToken()}",
    };
    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);
    //{
    // "name": "string",
    // "description": "string",
    // "price": 0,
    // "stock": 2147483647,
    // "category": "string"
    //}
    request.fields["name"] = name;
    request.fields["description"] = description;
    request.fields["price"] = price;
    request.fields["stock"] = stock;
    request.fields["category"] = category;

    logger.i("$baseurl/product-create/");
    logger.i("Headers : : $headers");

    if (image != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          "image",
          image.path,
          filename: image.path.split("/").last,
        ),
      );
    }
    try {
      var stremedresponse = await request.send();
      var response = await http.Response.fromStream(stremedresponse);
      logger.w("${response.body}");

      if (stremedresponse.statusCode == 200 ||
          stremedresponse.statusCode == 201) {
        // var response = await http.Response.fromStream(stremedresponse);
        // logger.w("${response.body}");
        // var jsom = jsonDecode(response.body);
        return true;
      } else {
        return false;
      }
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  Future<List<Data>?> myproductlist(String token) async {
    Uri url = Uri.parse("$baseurl/my-products/");

    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    logger.i("$baseurl/my-products/");
    logger.i("Headers : : $headers");

    try {
      final response = await http.get(url, headers: headers);
      logger.w("${response.body}");
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        var resp = ProductsAll.fromJson(json);
        return resp.data;
      }
    } catch (e) {
      logger.e("$e");
    }
  }

  Future<bool?> editproduct({
    required num id,
    required String name,
    required String description,
    required String price,
    required String stock,
    required String category,
    File? image,
  }) async {
    Uri url = Uri.parse("$baseurl/product-update/$id/");
    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${await userService.getAccessToken()}",
    };
    var request = http.MultipartRequest("PUT", url);
    request.headers.addAll(headers);
    request.fields["name"] = name;
    request.fields["description"] = description;
    request.fields["price"] = price;
    request.fields["stock"] = stock;
    request.fields["category"] = category;

    logger.i("$baseurl/product-create/");
    logger.i("Headers : : $headers");

    if (image != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          "image",
          image.path,
          filename: image.path.split("/").last,
        ),
      );
    }
    try {
      var stremedresponse = await request.send();
      var response = await http.Response.fromStream(stremedresponse);
      logger.w("${response.body}");

      if (stremedresponse.statusCode == 200 ||
          stremedresponse.statusCode == 201) {
        // var response = await http.Response.fromStream(stremedresponse);
        // logger.w("${response.body}");
        // var jsom = jsonDecode(response.body);
        return true;
      } else {
        return false;
      }
    } catch (e) {
      logger.e(e);
      return false;
    }
  }

  Future<bool?> deleteproduct({required String id}) async {
    Uri url = Uri.parse("$baseurl/product-delete/$id/");

    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer ${await userService.getAccessToken()}",
    };
    logger.i("$baseurl/product-delete/$id/");
    logger.e(headers);

    try {
      var response = await http.delete(url, headers: headers);
      print(response.body);
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }
}
