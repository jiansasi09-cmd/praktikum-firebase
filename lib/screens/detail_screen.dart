import 'package:flutter/material.dart';
import '../models/article_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DetailScreen extends StatelessWidget {
  final Article article;

  DetailScreen({required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail News"),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border),
            onPressed: () async {

              final user = FirebaseAuth.instance.currentUser;

              await FirebaseFirestore.instance
                  .collection("favorites")
                  .add({
                "articleId": article.id,
                "title": article.title,
                "userId": user?.uid,
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Berhasil ditambahkan ke Favorite"),
                ),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            article.imageUrl != ''
                ? Image.network(
                    article.imageUrl,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 200,
                        color: Colors.grey.shade300,
                        child: Center(
                          child: Icon(
                            Icons.image_not_supported,
                            size: 50,
                          ),
                        ),
                      );
                    },
                  )
                : SizedBox(),

            Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    article.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text("Source: ${article.newsSite}"),

                  SizedBox(height: 10),

                  Text(article.summary),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}