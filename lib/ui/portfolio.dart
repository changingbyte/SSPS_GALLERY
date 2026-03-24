import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:ssps_gallery/ui/on_boarding/MobileNumberScreen.dart';
import 'package:ssps_gallery/utils/AppColors.dart';

import '../helper/PreferenceHelper.dart';
import '../models/AppDataResponse.dart';
import '../utils/AppStyle.dart';
import '../widgets/Txt.dart';
import 'DashboardScreen.dart';

class PortfolioPage extends StatefulWidget {
  final bool showEnterButton;

  PortfolioPage({this.showEnterButton = true}); // Default is true

  @override
  _PortfolioPageState createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  List<Map<String, String>> portfolioData = [];
  List<String> bannerImages = [];
  List<String> filters = [];
  String selectedFilter = "";

  PageController? _pageController;
  Timer? _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _loadAppData();
    _pageController = PageController();
  }

  Future<void> _loadAppData() async {
    PreferenceHelper preferenceHelper = PreferenceHelper();
    final appResponseString = await preferenceHelper.getAppResponse();

    if (appResponseString != null) {
      final Map<String, dynamic> appResponseJson = jsonDecode(appResponseString);
      AppData appData = AppData.fromJson(appResponseJson);

      setState(() {
        portfolioData = appData.portfolioData ?? [];
        bannerImages = appData.bannerImages ?? [];
        filters =  appData.filters ?? [];
        selectedFilter = filters.first; // Set default filter
      });

      // Check if both bannerImages and portfolioData are empty
      if (bannerImages.isEmpty && portfolioData.isEmpty) {
        // Navigate to MobileNumberScreen
        if(widget.showEnterButton) {
          Get.off(MobileNumberScreen());
        }
        else
        {
          Get.off(DashboardScreen());
        }
      } else {
        // Start auto-slide if there's banner data
        _startAutoSlide();
      }
    }
  }
  void _onFilterSelected(String filter) {
    setState(() {
      selectedFilter = filter;
    });
  }
  void _startAutoSlide() {
    _timer = Timer.periodic(Duration(seconds: 3), (timer) {
      if (_currentPage < bannerImages.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _pageController?.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController?.dispose();
    super.dispose();
  }

  List<Map<String, String>> get filteredData {
    if (selectedFilter == "") {
      return portfolioData;
    } else {
      return portfolioData.where((item) => item['type'] == selectedFilter).toList();
    }
  }

  void _showPreview(String imageUrl) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    } else {
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                              (loadingProgress.expectedTotalBytes ?? 1)
                              : null,
                        ),
                      );
                    }
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Center(child: Text('Failed to load image'));
                  },
                ),
              ),
              Positioned(
                right: 10,
                top: 10,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withOpacity(0.6),
                    child: Icon(Icons.close, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onFABPressed() {
    Get.off(MobileNumberScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 56.0,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.white,
          statusBarIconBrightness: Brightness.dark,
        ),
        backgroundColor: Colors.white,
        automaticallyImplyLeading: widget.showEnterButton ? false : true,
        title: Center(
          child: Txt(
            "Shyam Sarkar Photo Studio",
            fontSize: 20,
            fontFamily: fontPrata,
            fontWeight: FontWeight.w700,
            color: primaryColor,
          ),
        ),
      ),
      body: Column(
        children: [
          // Banner section with auto-slide
          Container(
            height: 200,
            width: double.infinity,
            child: bannerImages.isNotEmpty
                ? PageView.builder(
              controller: _pageController,
              itemCount: bannerImages.length,
              itemBuilder: (context, index) {
                return Image.network(
                  bannerImages[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey.shade300,
                    child: Icon(Icons.image_not_supported, size: 48, color: Colors.grey),
                  ),
                );
              },
            )
                : Center(child: Text('No Banner Images')),
          ),

          // Filter buttons dynamically generated from the list
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: filterTagList(
              filters,
              selectedFilter,
              _onFilterSelected,
            ),
          ),

          // Grid of portfolio items
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: filteredData.isNotEmpty
                  ? GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8.0,
                  mainAxisSpacing: 8.0,
                  childAspectRatio: 3 / 4,
                ),
                itemCount: filteredData.length,
                itemBuilder: (context, index) {
                  return PortfolioItem(
                    imageUrl: filteredData[index]['image_url']!,
                    type: filteredData[index]['type']!,
                    onTap: () => _showPreview(filteredData[index]['image_url']!),
                  );
                },
              )
                  : Center(child: Text('No Portfolio Items')),
            ),
          ),
        ],
      ),
      floatingActionButton: widget.showEnterButton
          ? Align(
        alignment: Alignment.bottomRight,
        child: GestureDetector(
          onTap: _onFABPressed,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
            height: 70.0,
            margin: EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              color: primaryColor,
              borderRadius: BorderRadius.circular(28.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 6.0,
                  spreadRadius: 1.0,
                ),
              ],
            ),
            child: Center(
              child: Text(
                "Click Here To Login",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  fontFamily: fontLeague,
                ),
              ),
            ),
          ),
        ),
      )
          : null,
    );
  }

}




class FilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onPressed;

  const FilterButton({
    required this.label,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        primary: isSelected ? primaryColor : Colors.white, // Background color
        padding: EdgeInsets.symmetric(vertical: 10.0),
        elevation: isSelected ? 8.0 : 2.0, // Elevation for selected button
        shadowColor: isSelected ? Colors.black.withOpacity(0.4) : Colors.transparent, // Shadow for selected button
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
          side: BorderSide(
            color: primaryColor, // Border color for selected button
            width: isSelected ? 0.0 : 5.0,
          ),
        ),
      ),
      onPressed: onPressed,
      child: Txt(
        label.toUpperCase(), // Uppercase text
        fontWeight: FontWeight.bold,
        color: isSelected ? Colors.white : primaryColor, // Text color
      ),
    );
  }
}

class PortfolioItem extends StatelessWidget {
  final String imageUrl;
  final String type;
  final VoidCallback onTap;

  const PortfolioItem({
    required this.imageUrl,
    required this.type,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey.shade300,
                child: Icon(Icons.image_not_supported, color: Colors.grey),
              ),
            ),
            Container(
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, Colors.black54],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Text(
                type,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
Widget filterTagList(List<String> filters, String selectedFilter, Function(String) onFilterSelected) {
  return filters.isEmpty
      ? SizedBox.shrink()
      : Container(
    height: 50,
    alignment: Alignment.center,
    child: ListView.builder(
      itemCount: filters.length,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        final filter = filters[index];
        final isSelected = filter == selectedFilter;

        return GestureDetector(
          onTap: () {
            onFilterSelected(filter); // Call the callback function with the selected filter
          },
          child: AnimatedContainer(
            duration: Duration(milliseconds: 300),
            margin: const EdgeInsets.all(8.0),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? primaryColor : Colors.transparent,
              border: Border.all(
                width: 0.7,
                color: isSelected ? Colors.transparent : Colors.grey,
              ),
              borderRadius: BorderRadius.all(Radius.circular(3)),
            ),
            child: Text(
              filter.toUpperCase(),
              style: TextStyle(
                fontFamily: fontLeague,
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        );
      },
    ),
  );
}
