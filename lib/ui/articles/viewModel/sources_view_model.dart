import 'package:flutter/material.dart';
import 'package:news/core/remote/api/api_manager.dart';
import 'package:news/model/sources_response/source.dart';

class SourcesViewModel extends ChangeNotifier {
  String? errorMessage;
  bool isLoading = false;
  List<Source>?sources;

  Future<void> getSources(String categoryId) async {
    isLoading = true;
    errorMessage = null;
    sources = null;
    notifyListeners();

    try {
      var response = await ApiManager.getSources(categoryId);
      isLoading = false;

      if (response.status != "error") {
        //success state
        sources = response.sources;
      } else {
        //server error
        errorMessage = response.message;
      }
      notifyListeners();
    }
    catch (e) {
      //exception error
      isLoading = false;
      errorMessage = "No Internet Connection";
      notifyListeners();
    }
  }
}
