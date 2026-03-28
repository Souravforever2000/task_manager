import 'dart:io';

import 'package:dio/dio.dart' as dioClient;
import 'package:flutter/foundation.dart';

import 'base.dart';

class TaskApiService {
  static Future<dioClient.Response?> fetchTasks() async {
    try {
      final dioClient.Response response = await DioClient().dio.get(
        "todos",
        queryParameters: {"_limit": 10},
        options: dioClient.Options(
          contentType: "application/json",
          headers: {"Accept": "application/json", "User-Agent": "Mozilla/5.0"},
        ),
      );

      if (kDebugMode) {
        print("Fetch Tasks Response >> ${response.data}");
      }

      return response;
    } on SocketException {
      if (kDebugMode) {
        print(" No internet connection");
      }
      return null;
    } on dioClient.DioException catch (e) {
      if (e.response != null) {
        if (kDebugMode) {
          print(" Dio Error Response >> ${e.response}");
        }
        return e.response;
      } else {
        if (kDebugMode) {
          print(" Dio Error >> ${e.message}");
        }
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        print(" Unknown Error >> $e");
      }
      return null;
    }
  }
}
