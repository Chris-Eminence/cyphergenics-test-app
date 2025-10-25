import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../constants/colors.dart';

class HomepageHeaderSection extends StatelessWidget {
  const HomepageHeaderSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        top: 40,
        left: 32,
        right: 32,
        bottom: 12,
      ),
      decoration: BoxDecoration(
        color: kLighterDarkShadeColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(backgroundColor: Colors.white),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome Back',
                    style: GoogleFonts.aBeeZee(color: Colors.white),
                  ),
                  Text(
                    'John',
                    style: GoogleFonts.aBeeZee(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              SvgPicture.asset('assets/svg/wallet-icon.svg'),
              const SizedBox(width: 7),
              SvgPicture.asset('assets/svg/scan-icon.svg'),
            ],
          ),
          const SizedBox(height: 30),
          TextField(
            decoration: InputDecoration(
              filled: true,
              fillColor: kBackgroundColor,
              hintText: 'Search...',
              hintStyle: GoogleFonts.aBeeZee(color: kHintTextColor),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset('assets/svg/search-icon.svg'),
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset('assets/svg/filter-icon.svg'),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SvgPicture.asset('assets/svg/bar-asset.svg'),
        ],
      ),
    );
  }
}