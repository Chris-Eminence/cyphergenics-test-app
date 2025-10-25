import 'package:cyphagenics_test/constants/colors.dart';
import 'package:cyphagenics_test/feature/homepage/widgets/crypto_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cyphagenics_test/feature/more_details_page/bloc/crypto_details_bloc.dart';

import '../models/crypto_details_model.dart';
import '../repo/crypto_details_repo.dart';

class CryptoDetailsPage extends HookWidget {
  final String symbol;

  const CryptoDetailsPage({super.key, required this.symbol});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CryptoDetailsBloc(

      )..add(FetchCryptoDetails(symbol: symbol)),
      child: Scaffold(
        backgroundColor: kBackgroundColor,
        appBar: AppBar(
          backgroundColor: kBackgroundColor,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: SvgPicture.asset('assets/svg/back-icon.svg'),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: SvgPicture.asset('assets/svg/analysis-icon.svg'),
            ),
          ],
          title: BlocBuilder<CryptoDetailsBloc, CryptoDetailsState>(
            builder: (context, state) {
              if (state is CryptoDetailsLoaded) {
                return Text(
                  state.cryptoDetails.symbol,
                  style: GoogleFonts.aBeeZee(color: Colors.white),
                );
              }
              return Text(
                'Crypto',
                style: GoogleFonts.aBeeZee(color: Colors.white),
              );
            },
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<CryptoDetailsBloc, CryptoDetailsState>(
          builder: (context, state) {
            if (state is CryptoDetailsLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            } else if (state is CryptoDetailsError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Error: ${state.message}',
                      style: const TextStyle(color: Colors.white),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<CryptoDetailsBloc>().add(
                          FetchCryptoDetails(symbol: symbol),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            } else if (state is CryptoDetailsLoaded) {
              final crypto = state.cryptoDetails;
              return _buildLoadedUI(context, crypto);
            } else {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildLoadedUI(BuildContext context, CryptoDetailsModel crypto) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 5,
                  height: 50,
                  decoration: BoxDecoration(
                    color: kLeafColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      crypto.symbol.replaceAll('USDT', ''), // Remove USDT for display
                      style: GoogleFonts.aBeeZee(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      crypto.symbol,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: kHintTextColor,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$${crypto.last}',
                      style: GoogleFonts.aBeeZee(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '${crypto.dailyChangePercentage}%',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: double.parse(crypto.dailyChangePercentage) >= 0
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/png/chart-frame.png'),
                  fit: BoxFit.fill,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: kLeafColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          'Sale',
                          style: GoogleFonts.aBeeZee(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          'Buy',
                          style: GoogleFonts.aBeeZee(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Additional crypto details
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[800]?.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildDetailRow('24h Low', crypto.lowest),
                  const SizedBox(height: 8),
                  _buildDetailRow('24h High', crypto.highest),
                  const SizedBox(height: 8),
                  _buildDetailRow('Last BTC', crypto.lastBtc),
                  const SizedBox(height: 8),
                  _buildDetailRow('Source', crypto.sourceExchange),
                ],
              ),
            ),

            CryptoListWidget()
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.aBeeZee(
            color: kHintTextColor,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.aBeeZee(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}