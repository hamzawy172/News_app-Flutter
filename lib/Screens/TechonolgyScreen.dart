import 'package:flutter/material.dart';
import 'package:newa_flutter/Providers/News_Provider.dart';
import 'package:provider/provider.dart';

class Techonolgyscreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Technology",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Consumer<NewsProvider>(
        builder: (context, value, child) {
          final sports = value.newsModel?.articles;
          if (sports == null) {
            value.gettechnologyrovider();
            return Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: value.newsModel!.articles!.length,
            itemBuilder: (context, index) {
              final obj = value.newsModel!.articles![index];
              return Card(
                elevation: 4,

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image(
                      image: NetworkImage(
                        obj["urlToImage"] ?? "https://media.cnn.com/api/v1/images/stellar/prod/best-tvs-best-tested-cnnu-lg-c5-01.jpg?c=16x9&q=w_800,c_fill",
                      ),
                      errorBuilder: (context, error, stackTrace) {
                        return Image.network("");
                      },
                    ),
                    Text(obj["title"]),
                    Text(obj["description"] ?? "no description found"),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
