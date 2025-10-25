import 'package:cyphagenics_test/constants/colors.dart';
import 'package:cyphagenics_test/feature/homepage/bloc/homepage_bloc.dart';
import 'package:cyphagenics_test/feature/homepage/widgets/homepage_header_section.dart';
 import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

 import '../widgets/crypto_list_item.dart';

class Homepage extends HookWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final scrollController = useScrollController();

    useEffect(() {
      // Fetch initial data when widget is built
      context.read<HomepageBloc>().add(const HomepageFetch());
      return null;
    }, []);

    // Setup scroll listener for pagination
    useEffect(() {
      void onScroll() {
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200) {
          context.read<HomepageBloc>().add(const HomepageLoadMore());
        }
      }

      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [scrollController]);

    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Fixed Header Section
          HomepageHeaderSection(),

          // 🔹 Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              controller: scrollController,
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Portfolio Card
                  Container(
                    margin: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF17261f), Color(0xFF102135)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Portfolio Value',
                                style: GoogleFonts.aBeeZee(color: Colors.white),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '\$24,568.00',
                                style: GoogleFonts.aBeeZee(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 11),
                              Row(
                                children: [
                                  SvgPicture.asset('assets/svg/arrow-up.svg'),
                                  const SizedBox(width: 4),
                                  Text(
                                    '\$453.85(+1.6%)',
                                    style: GoogleFonts.aBeeZee(
                                      color: kLeafColor,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const Spacer(),
                                  SvgPicture.asset(
                                    'assets/svg/graph-asset.svg',
                                  ),
                                ],
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                  top: 16,
                                  bottom: 16,
                                ),
                                height: 1,
                                width: double.infinity,
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xffc213029),
                                      Color(0xFFC4C4C400),
                                      Colors.white,
                                      Color(0xFFC4C4C400),
                                      Color(0xFFC1a2332),
                                    ],
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    'See More',
                                    style: GoogleFonts.aBeeZee(
                                      color: const Color(0xFF6D7180),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  const Icon(
                                    Icons.keyboard_arrow_right_sharp,
                                    color: Color(0xFF6D7180),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: SvgPicture.asset(
                            'assets/svg/top-corner-lines.svg',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          child: SvgPicture.asset(
                            'assets/svg/bottom-corner-lines.svg',
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 🔹 Watchlist Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'Watchlist',
                      style: GoogleFonts.aBeeZee(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 🔹 Crypto List with extracted widget
                  const CryptoListWidget(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

