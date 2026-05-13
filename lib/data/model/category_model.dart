class CategoryModel {
  String title, image, id;

  CategoryModel({required this.id, required this.title, required this.image});

  static List<CategoryModel>categories = [
    CategoryModel(
      title: "General",
      id: "general",
      image:"assets/images/general.png"
    ),
    CategoryModel(
      title: "Business",
      id: "business",
      image: "assets/images/business.png"
    ),
    CategoryModel(
      title: "Sports",
      id: "sports",
      image: "assets/images/sports.png"
    ),
    CategoryModel(
      title: "Technology",
      id: "technology",
      image: "assets/images/technology.png"
    ),
    CategoryModel(
      title: "Health",
      id: "health",
      image: "assets/images/health.png"
    ),
    CategoryModel(
      title: "Entertainment",
      id: "entertainment",
      image: "assets/images/entertainment.png"
    ),
    CategoryModel(
      title: "Science",
      id: "science",
      image: "assets/images/science.png"
    ),
  ];
}