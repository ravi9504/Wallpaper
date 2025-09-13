import 'dart:convert';
import 'package:college_project/view/image_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../widget/widget.dart';


class Search extends StatefulWidget {
 final  String searchQuery;
   const Search({super.key, required this.searchQuery});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  List images = [];
  int page = 1;

  TextEditingController searchController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.orange.withOpacity(0.7),
        title: brandName(),
        elevation: 0.0,
      ),
      body: Column(
          children: [
            const SizedBox(
              height: 14,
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

                        child: TextField(style: const TextStyle(color: Colors.white),
                          controller: searchController,
                          decoration:  InputDecoration(  hintText: "Search",hintStyle: const TextStyle(color: Colors.white),border: UnderlineInputBorder(borderRadius: BorderRadius.circular(30))),
                        )),
                    GestureDetector(

                      onTap: (){
                        getSearchWallpapers(searchController.text);
                      },
                      child:  const Icon(Icons.search,color: Colors.white),
                    ),
                  ],
                )),
            const SizedBox(
              height: 16,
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
            ElevatedButton(
              onPressed: (){
               loadmore(searchController.text);
              },
              style:  const ButtonStyle(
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
            const SizedBox(
              height: 4,
            )
          ],
        ),

    );
  }
  Future getSearchWallpapers(String searchQuery) async {
    await http.get(
        Uri.parse(
            'https://api.pexels.com/v1/search?query=$searchQuery&per_page=28'),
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
 Future loadmore(String searchQuery) async{
    setState(() {
      page=  page+1;
    });
    String url = 'https://api.pexels.com/v1/search?query=$searchQuery&per_page=20&page=$page';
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
    getSearchWallpapers(widget.searchQuery);
    searchController.text = widget.searchQuery;
    super.initState();

  }
}

