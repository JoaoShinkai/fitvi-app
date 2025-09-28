import 'package:fitvi_app/model/category_model.dart';

abstract class ICategoryRepository {
  Future<List<CategoryModel>> list();
}
