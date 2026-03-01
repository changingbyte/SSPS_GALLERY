// Flutter imports:
// ignore_for_file: must_be_immutable

// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:ssps_gallery/utils/AppColors.dart';

class BlackDivider extends StatelessWidget {
  BlackDivider({
    super.key,
    this.color,
  });
  Color? color = black;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 1.1,
        width: MediaQuery.of(context).size.width * 0.95,
        margin: const EdgeInsets.symmetric(vertical: 30),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Colors.transparent,
              color ?? black,
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }
}
