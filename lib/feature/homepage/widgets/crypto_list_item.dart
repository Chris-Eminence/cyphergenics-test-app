import 'package:cyphagenics_test/constants/colors.dart';
import 'package:cyphagenics_test/feature/homepage/bloc/homepage_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../more_details_page/ui/crypto_details_page.dart';

class CryptoListWidget extends StatelessWidget {
  const CryptoListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomepageBloc, HomepageState>(
      builder: (context, state) {
        // Initial/Loading State
        if (state is HomepageInitial || state is HomepageLoading) {
          return const Padding(
            padding: EdgeInsets.all(24.0),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // Error State
        if (state is HomepageError) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Text(
                  'Error: ${state.message}',
                  style: GoogleFonts.aBeeZee(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomepageBloc>().add(const HomepageFetch());
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        // Loaded State
        if (state is HomepageLoaded) {
          final cryptos = state.cryptos;

          if (cryptos.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                'No cryptocurrencies found',
                style: GoogleFonts.aBeeZee(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            );
          }

          return Column(
            children: [
              // Crypto List Items
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: cryptos.length + (state.hasReachedMax ? 0 : 1),
                itemBuilder: (context, index) {
                  // Loading indicator for pagination
                  if (index >= cryptos.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  final crypto = cryptos[index];
                  return _CryptoListItem(crypto: crypto);
                },
              ),

              // End of list message
              if (state.hasReachedMax && cryptos.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'All ${cryptos.length} cryptocurrencies loaded',
                    style: GoogleFonts.aBeeZee(
                      color: kHintTextColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          );
        }

        // Fallback
        return const SizedBox();
      },
    );
  }
}

class _CryptoListItem extends StatelessWidget {
  final dynamic crypto; // Replace with your actual crypto model type

  const _CryptoListItem({required this.crypto});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CryptoDetailsPage(symbol: crypto.symbol),
          ),
        );
        // Show symbol when tapped
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Tapped: ${crypto.symbol} - ${crypto.name}'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF18171c),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            // Left section - Icon and Text
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: kLighterDarkShadeColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.currency_bitcoin,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          crypto.name,
                          style: GoogleFonts.aBeeZee(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          crypto.symbol,
                          style: GoogleFonts.aBeeZee(
                            color: kHintTextColor,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Middle section - Graph icon
            Expanded(
              flex: 1,
              child: Center(
                child: SvgPicture.asset(
                  'assets/svg/graph-asset.svg',
                  width: 40,
                  height: 24,
                ),
              ),
            ),

            // Right section - Price info
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$34,568.00',
                    style: GoogleFonts.aBeeZee(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SvgPicture.asset(
                        'assets/svg/arrow-up.svg',
                        width: 12,
                        height: 12,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          '+1.6%', // Shortened to prevent overflow
                          style: GoogleFonts.aBeeZee(
                            color: kLeafColor,
                            fontSize: 10,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}