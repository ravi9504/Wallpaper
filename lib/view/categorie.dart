
import 'package:college_project/view/image_view.dart';
import 'package:college_project/widget/widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';


class Categorie extends StatefulWidget {
  final String categorieName;
  const Categorie({super.key, required this.categorieName});

  @override
  State<Categorie> createState() => _CategorieState();
}

class _CategorieState extends State<Categorie> {
  TextEditingController searchController = TextEditingController();
  List images = [];
  int page = 1;
  Future getSearchWallpapers(String searchQuery) async {
    await http.get(
        Uri.parse(
            'https://api.pexels.com/v1/search?query=$searchQuery&per_page=10000'),
        headers: {
          'Authorization':
          'lMvw9CIeH0RbFTwiWmN7kjMgqSC2Z2L7vmjJFYaKq1XzWyB9AELT2GZW'
        }).then((value) {
      Map result = jsonDecode(value.body);
      setState(() {
        images = result['photos'];
      });

    });
  }

  @override
  void initState() {
    getSearchWallpapers(widget.categorieName);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.orange.withOpacity(0.7),
        title: brandName(),
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 14,
          ),
      Expanded(
        child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        /*height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width,*/
        /*color: Colors.cyan,*/
        child: GridView.builder(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: images.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
              childAspectRatio: 8/12,
              crossAxisCount: 2),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Get.to(()=>ImageView(
                  imgUrl: images[index]['src']['portrait'],
                ));
              },
              child: Hero(
                tag: images[index]['src']['portrait'],
                child: Container(
                  color: Colors.white,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      images[index]['src']['portrait'],
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      ),

          const SizedBox(
            height: 4,
          )


        ],
      ),
    );
  }
}
