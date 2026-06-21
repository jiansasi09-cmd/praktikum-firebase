import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/article_model.dart';
import 'detail_screen.dart';
import 'favorite_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ApiService api = ApiService();

  late Future<List<Article>> articles;

  @override
  void initState() {
    super.initState();
    articles = api.fetchArticles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("SpaceNews Core"),
        centerTitle: true,
      ),

      body: FutureBuilder<List<Article>>(
        future: articles,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error load news"));
          }

          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final article = data[index];

              return Card(
                margin: EdgeInsets.all(10),
                child: ListTile(
                  leading: article.imageUrl != ''
                      ? Image.network(
                        article.imageUrl,
                        width: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 80,
                            color: Colors.grey.shade300,
                            child: Icon(Icons.image_not_supported),
                          );
                        },
                      )
                      : Icon(Icons.image),

                  title: Text(article.title),
                  subtitle: Text(
                    article.summary.length > 50
                        ? article.summary.substring(0, 50) + "..."
                        : article.summary,
                  ),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(article: article),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}