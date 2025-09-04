abstract class CategoriesEvent {}

class FetchCategoriesEvent extends CategoriesEvent {}

class SelectCategoryEvent extends CategoriesEvent {
  final String category;

  SelectCategoryEvent(this.category);
}
