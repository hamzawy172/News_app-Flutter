import 'package:flutter/material.dart';
import 'package:newa_flutter/Models/News_Model.dart';
import 'package:newa_flutter/Services/News_Service.dart';

class NewsProvider extends ChangeNotifier {
  NewsModel? newsModel;

  Future<void> getbussinesprovider() async {
    newsModel = await NewsService.getbusiness();
    notifyListeners();
  }

  Future<void> getsportsprovider() async {
    newsModel = await NewsService.getsports();
    notifyListeners();
  }

  Future<void> gettechnologyrovider() async {
    newsModel = await NewsService.gettechnology();
    notifyListeners();
  }
}
