import 'package:dio/dio.dart';
import 'package:to_do_list/todomodel.dart';

class ToDoService {
  static Dio dio = Dio();
  static Future<TodoModel> getData() async {
    try {
      Response getresponse = await dio.get(
        "https://mytodoapi.runasp.net/api/TodoItems/",
      );
      return TodoModel.fromJson(getresponse.data);
    } on DioException catch (dioError) {
      throw Exception("Failed to fetch data: ${dioError.message}");
    } catch (error) {
      throw Exception("An unexpected error occurred: ${error.toString()}");
    }
  }

  static Future<void> addItem({required String newTask}) async {
    try {
      await dio.post(
        "https://mytodoapi.runasp.net/api/TodoItems/",
        data: {"title": newTask},
      );
    } on DioException catch (dioError) {
      throw Exception("Failed to add task: ${dioError.message}");
    } catch (error) {
      throw Exception("An unexpected error occurred: ${error.toString()}");
    }
  }

  static Future<void> deleteItem({required int id}) async {
    try {
      await dio.delete("https://mytodoapi.runasp.net/api/TodoItems/$id");
    } on DioException catch (dioError) {
      throw Exception("Failed to delete task: ${dioError.message}");
    } catch (error) {
      throw Exception("An unexpected error occurred: ${error.toString()}");
    }
  }

  static Future<void> updateItem({
    required int id,
    required String title,
  }) async {
    try {
      await dio.post(
        "https://mytodoapi.runasp.net/api/TodoItems/$id",
        data: {"title": title},
      );
    } on DioException catch (dioError) {
      throw Exception("Failed to update task: ${dioError.message}");
    } catch (error) {
      throw Exception("An unexpected error occurred: ${error.toString()}");
    }
  }
}
