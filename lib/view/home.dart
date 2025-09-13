import 'dart:convert';
import 'package:college_project/model/categories.dart';
import 'package:college_project/view/search.dart';
import 'package:college_project/widget/widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/data.dart';

import 'package:http/http.dart' as http;

import 'categorie.dart';
import 'image_view.dart';


class Homescr extends StatefulWidget {
  const Homescr({super.key});

  @override
  State<Homescr> createState() => _HomescrState();
}

class _HomescrState extends State<Homescr> {
  List<CategoriesModel> categories = [];
  List images = [];
  int page = 1;
  TextEditingController searchController = TextEditingController();





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.orange.withOpacity(0.7),
        title: brandName(),
      ),
      body: SafeArea(
        child: Column(
            children: [
              const SizedBox(
                height: 12,
              ),
              Container(
                  decoration: BoxDecoration(
                    color:  const Color(0xf2282020,),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.symmetric(horizontal: 16),

                  child:  Row(
                    children: [
                       Expanded(

                          child: TextField(
                            style: const TextStyle(color: Colors.white),

                            controller: searchController,
                        decoration:  InputDecoration(
                            hintText: "Search",
                            hintStyle: const TextStyle(color: Colors.white),
                            border: UnderlineInputBorder(borderRadius: BorderRadius.circular(30))),
                      )),
                      GestureDetector(

                        onTap: (){
                          Get.to(()=> Search(searchQuery: searchController.text,));
                        },
                        child:  const Icon(Icons.search,color: Colors.white),
                      ),
                    ],
                  )),
              const SizedBox(
                height: 12,
              ),
              SizedBox(
                height: 60,
                child: ListView.builder(

                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemCount: categories.length,
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return CategoriesTile(
                          imgUrl: categories[index].imgUrl,
                          title: categories[index].categorieName);
                    }),
              ),

              Expanded(
                child: Container(
                  color:  Colors.white70,
                  padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 4),
                  margin: const EdgeInsets.symmetric(horizontal: 4,vertical: 4),
                  /*height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width,*/

                  child: GridView.builder(
                    physics: const ClampingScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: images.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisSpacing: 4,

                        mainAxisSpacing: 4,
                        childAspectRatio: 8/12,
                        crossAxisCount: 2), itemBuilder: (context,  index) {
                    return InkWell(
                      onTap: (){
                        Get.to(()=> ImageView(imgUrl: images[index]['src']['portrait'],));
                      },
                      child: Hero(
                        tag: images[index]['src']['portrait'],
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(images[index]['src']['portrait'],fit: BoxFit.cover,)),
                      ),
                    );
                  },),
                ),
              ),
              Container( color: Colors.white,
                child: ElevatedButton(
                  onPressed: (){
                    loadmore();
                  },style:  const ButtonStyle(
                  backgroundColor: MaterialStatePropertyAll<Color>(Colors.blue),
                ),
                  child: Container(

                    decoration: BoxDecoration(

                      borderRadius: BorderRadius.circular(14)
                    ),
                    height: 50,

                    width: 100,
                    child: const Center(child: Text('Load more',style: TextStyle(
                        color: Colors.white,fontSize: 16
                    ),)),
                  ),
                ),
              ),
              const SizedBox(
                height: 4,
              )




            ],
          ),

      ),
    );
  }
  Future getTrendingWallpapers() async {

    await http.get(Uri.parse('https://api.pexels.com/v1/curated?per_page=32'),
        headers: {'Authorization': 'lMvw9CIeH0RbFTwiWmN7kjMgqSC2Z2L7vmjJFYaKq1XzWyB9AELT2GZW'}).then( (value) {

      Map result = jsonDecode(value.body);
      setState(() {
        images= result['photos'];
      });

    });

  }

  loadmore() async{
    setState(() {
      page=  page+1;
    });
    String url = 'https://api.pexels.com/v1/curated?per_page=20&page=$page';
    await http.get(Uri.parse(url),
        headers: {'Authorization': 'lMvw9CIeH0RbFTwiWmN7kjMgqSC2Z2L7vmjJFYaKq1XzWyB9AELT2GZW'}).then((value) {
      Map result = jsonDecode(value.body);
      setState(() {
        images.addAll(result['photos']);
      });
    });
  }

  @override
  void initState() {
    getTrendingWallpapers();


    categories = getCategories();
    super.initState();
  }
}

class CategoriesTile extends StatelessWidget {
  final String imgUrl, title;


  const CategoriesTile({super.key, required this.imgUrl, required this.title});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Get.to(Categorie(categorieName: title.toLowerCase()));
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Stack(
          children: [
            Hero(
                tag:  imgUrl,
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(19),
                    child: Image.network(
                      imgUrl,
                      height: 50,
                      width: 100,
                      fit: BoxFit.cover,
                    )),

            ),
            Container(
              alignment: Alignment.center,
              height: 50,
              width: 100,
              child: Text(
                title,
                style: const TextStyle(
                    color: Colors.white,fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }
}
