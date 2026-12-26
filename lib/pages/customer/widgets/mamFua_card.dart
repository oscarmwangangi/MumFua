import 'package:flutter/material.dart';
import 'package:mam_fua/pages/customer/data/mamFua.dart';
import 'package:mam_fua/core/constants.dart';
import 'package:mam_fua/pages/customer/screen/workerProfileScreen.dart';
import 'package:mam_fua/pages/customer/data/mamFua.dart';


class MamFuaCard extends StatelessWidget {
  final MamFua worker;
  final String distance;

  const MamFuaCard({super.key, required this.worker, required this.distance});

  @override
  Widget build(BuildContext context) {

    final prices = worker.services
        .expand((service) => service.prices)
        .toList();

    final int? startingPrice = prices.isEmpty
        ? null
        : prices.map((price) => price.price).reduce(
          (a, b) => a < b ? a : b,
    );


    return Material(
      color: kBackgroundColor,
      borderRadius: kCardBorderRadius,
      child: InkWell(
        borderRadius: kCardBorderRadius,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => WorkerprofileScreen(
              worker:worker,
            )),
          );
        },
        child: Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: kAvatarRadius,
                backgroundColor: kAvatarBackgroundColor,
                child: const Icon(
                  Icons.person,
                  color: kPrimaryColor,
                  size: kAvatarIconSize,
                ),
              ),
              kSizedBoxWidth14,

              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${worker.firstName} ${worker.lastName}', style: kCardTitleTextStyle),

                        Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(
                                text: "From KSh ",
                                style: kPricePrefixTextStyle,
                              ),
                              TextSpan(
                                text: startingPrice?.toString() ?? "N/A",
                                style: kPriceTextStyle,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    kSizedBoxHeight6,
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: kRatingStarColor,
                          size: 18,
                        ),
                        kSizedBoxWidth4,
                        Text(worker.averageRating.toStringAsFixed(1), style: kRatingTextStyle),
                        kSizedBoxWidth12,
                        const Icon(
                          Icons.location_on_outlined,
                          color: kGreyTextColor,
                          size: 16,
                        ),
                        kSizedBoxWidth2,
                        Text(distance, style: kDistanceTextStyle),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


































