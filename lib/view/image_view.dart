import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_wallpaper_manager/flutter_wallpaper_manager.dart';

import 'dart:io';

import 'package:gallery_saver/gallery_saver.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class ImageView extends StatefulWidget {
  final String imgUrl;

  const ImageView({super.key, required this.imgUrl});

  @override
  State<ImageView> createState() => _ImageViewState();
}

class _ImageViewState extends State<ImageView> {
  Future<void> setWallpaper() async {
    Get.snackbar("Congratulations", "Wallpaper changed Succesfully");
    int location = WallpaperManager.HOME_SCREEN;
    var file =await DefaultCacheManager().getSingleFile(widget.imgUrl);
     (await WallpaperManager.setWallpaperFromFile(file.path, location)) as String;
  }

  Future<void> setWallpaper1() async {
    Get.snackbar("Congratulations", "Wallpaper changed Succesfully");
     int location = WallpaperManager.LOCK_SCREEN;
     var file =await DefaultCacheManager().getSingleFile(widget.imgUrl);
      (await WallpaperManager.setWallpaperFromFile(file.path, location)) as String;
  }

  Future<void> setWallpaper2() async {
    Get.snackbar("Congratulations", "Wallpaper changed Succesfully");
     int location = WallpaperManager.BOTH_SCREEN;
     var file =await DefaultCacheManager().getSingleFile(widget.imgUrl);
      (await WallpaperManager.setWallpaperFromFile(file.path, location)) as String;
  }

  Future<void> saveImageToGallery(String imageUrl) async {
    Get.snackbar("Congratulations", "Wallpaper Saved Succesfully");
    final Directory directory = await getApplicationDocumentsDirectory();
    final String imagePath = '${directory.path}/tempImage.png';
    final File imageFile = File(imagePath);

    // Download the image from the URL
    final http.Response response = await http.get(Uri.parse(imageUrl));

    // Write the image bytes to the file
    await imageFile.writeAsBytes(response.bodyBytes);

    // Save the image to the gallery
    await GallerySaver.saveImage(imagePath);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Hero(
            tag: widget.imgUrl,
            child: SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: Image.network(
                  widget.imgUrl,
                  fit: BoxFit.cover,
                )),
          ),
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width / 1.9,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(
                      0xf2282020,
                    ),
                    border: Border.all(color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: GestureDetector(
                    onTap: () async {
                      await saveImageToGallery(widget.imgUrl);
                    },
                    child: const Column(
                      children: [
                        Text("Save Wallpaper",
                            style:
                                TextStyle(fontSize: 16, color: Colors.white)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: MediaQuery.of(context).size.width / 1.9,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(
                      0xf2282020,
                    ),
                    border: Border.all(color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: GestureDetector(
                    onTap: () async {
                      await setWallpaper();
                      await saveImageToGallery(widget.imgUrl);
                    },
                    child: const Column(
                      children: [
                        Text("Set Wallpaper on Home Screen",
                            style:
                                TextStyle(fontSize: 16, color: Colors.white)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: MediaQuery.of(context).size.width / 1.9,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(
                      0xf2282020,
                    ),
                    border: Border.all(color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: GestureDetector(
                    onTap: () async {
                      await setWallpaper1();
                    },
                    child: const Column(
                      children: [
                        Text("Set Wallpaper on Lock Screen",
                            style:
                                TextStyle(fontSize: 16, color: Colors.white)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: MediaQuery.of(context).size.width / 1.9,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(
                      0xf2282020,
                    ),
                    border: Border.all(color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: GestureDetector(
                    onTap: () async {
                      await setWallpaper2();
                    },
                    child: const Column(
                      children: [
                        Text("Set Wallpaper on Both Screen",
                            style:
                                TextStyle(fontSize: 16, color: Colors.white)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const SizedBox(
                  height: 30,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
