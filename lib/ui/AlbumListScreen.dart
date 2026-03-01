import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:ssps_gallery/controllers/AlbumController.dart';
import 'package:ssps_gallery/models/ImageSearchResponse.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/utils/AppCommonFunction.dart';
import 'package:ssps_gallery/widgets/Txt.dart';
import 'ImagePreviewScreen.dart';

class AlbumListScreen extends StatefulWidget {
  final List<ImageDatum>? photosList; // Assume both photos and videos are part of this
  final String title;

  const AlbumListScreen({super.key, required this.photosList, required this.title});

  @override
  State<AlbumListScreen> createState() => _AlbumListScreenState();
}

class _AlbumListScreenState extends State<AlbumListScreen> with SingleTickerProviderStateMixin {
  AlbumController albumController = Get.put(AlbumController());
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this); // Two tabs: Photos and Videos
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    // Filter photos and videos from the data
    List<ImageDatum> photos = widget.photosList!;
    List<ImageDatum> videos = widget.photosList!;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(150.0), // Adjust height of AppBar to accommodate Tabs
        child: AppBar(
          elevation: 0,
          backgroundColor: BG,
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: BG,
            statusBarIconBrightness: Brightness.dark,
          ),
          flexibleSpace: Padding(
            padding: const EdgeInsets.only(top: 30.0), // Adjust the top padding here
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Txt(
                  "Shyam Sarkar Photo Studio",
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  fontFamily: "Prata",
                  color: primaryColor,
                ),
                Txt(
                  widget.title, // Display album or event title dynamically
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: "League",
                ),
              ],
            ),
          ),
          centerTitle: true,
          bottom: TabBar(
            controller: _tabController,
            tabs: [
              Tab(text: 'Photos'),
              Tab(text: 'Videos'),
            ],
            indicatorColor: Colors.white,
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Photos Section
          _buildGridView(photos, size),
          // Videos Section
          _buildGridView(videos, size),
        ],
      ),
    );
  }

  // Helper function to build grid view for both photos and videos
  Widget _buildGridView(List<ImageDatum> items, Size size) {
    return Container(
      decoration: bgImage(),
      child: GridView.builder(
        itemCount: items.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, // Adjust the number of columns
        ),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ImagePreviewScreen(
                    imageData: items,
                    mainIndex: index,
                  ),
                ),
              );
            },
            child: Container(
              margin: EdgeInsets.all(3),
              child: Stack(
                children: [
                  Image.network(
                    items[index].thumbnailUrl ?? "",
                    fit: BoxFit.cover,
                    height: size.height / 4,
                    width: double.maxFinite,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        "assets/logo/photo_phactory_logo.png",
                        height: 80,
                        width: Get.width,
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
