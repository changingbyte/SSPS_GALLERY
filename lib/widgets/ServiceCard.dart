import 'package:flutter/material.dart';
import 'package:ssps_gallery/widgets/Txt.dart';
import '../models/ServiceResponse.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import '../utils/open_whatsapp.dart'; // Ensure this import is correct

class ServiceCard extends StatefulWidget {
  final ServiceResponse service;
  final String createdByNumber;

  ServiceCard({required this.service, required this.createdByNumber});

  @override
  _ServiceCardState createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      int nextPage = _pageController.page!.round();
      if (_currentPage != nextPage) {
        setState(() {
          _currentPage = nextPage;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildDot(int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      width: _currentPage == index ? 8.0 : 6.0,
      height: _currentPage == index ? 8.0 : 6.0,
      decoration: BoxDecoration(
        color: _currentPage == index ? primaryColor : Colors.grey,
        borderRadius: BorderRadius.circular(4.0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.white, // Set background color to white
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with profile picture, username, and WhatsApp button
          ListTile(
            title: Txt(
              widget.service.name!, // Replace with actual username
              fontWeight: FontWeight.bold,
              fontSize: 25,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // Main image or PageView for multiple images
          AspectRatio(
            aspectRatio: 1.0, // Adjust the aspect ratio as needed
            child: widget.service.photos!.isNotEmpty
                ? Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: widget.service.photos!.length,
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        widget.service.photos![index].photo!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        loadingBuilder: (BuildContext context, Widget child,
                            ImageChunkEvent? loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: Icon(
                              Icons.error,
                              color: Colors.red,
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
                Positioned(
                  bottom: 8.0,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(widget.service.photos!.length, _buildDot),
                  ),
                ),
              ],
            )
                : Container(
              color: Colors.grey[300], // Placeholder color for image
            ),
          ),
          // Service details


          // Interest Text and WhatsApp Icon
          Row(
            children: [

              IconButton(
                icon: Icon(Icons.messenger_outline, color: primaryColor, size: 36),
                onPressed: () {
                  OpenWhatsapp(
                    number: "+91${widget.createdByNumber}",
                    text: "Hi, I am interested in the service: ${widget.service.name}.",
                  );
                },
              ),
              Txt("I am Interested ", fontSize: 18,),
            ],
          ),
        ],
      ),
    );
  }
}
