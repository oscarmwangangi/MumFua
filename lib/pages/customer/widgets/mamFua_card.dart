import 'package:flutter/material.dart';
import 'package:mam_fua/pages/customer/data/mamFua.dart';
import 'package:mam_fua/core/constants.dart';
import 'package:mam_fua/pages/customer/app/workerProfileScreen.dart';

class MamFuaCard extends StatelessWidget {
  final MamFua mamFua;
  final String distance;

  const MamFuaCard({super.key, required this.mamFua, required this.distance});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: kBackgroundColor,
      borderRadius: kCardBorderRadius,
      child: InkWell(
        borderRadius: kCardBorderRadius,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => WorkerprofileScreen(
              worker:mamFua,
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
                        Text(mamFua.name, style: kCardTitleTextStyle),
                        Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(
                                text: "From KSh ",
                                style: kPricePrefixTextStyle,
                              ),
                              TextSpan(
                                text: mamFua.price,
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
                        Text(mamFua.rating.toString(), style: kRatingTextStyle),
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


































