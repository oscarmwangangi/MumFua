import 'package:flutter/material.dart';
import 'package:mam_fua/core/constants.dart';
import 'package:mam_fua/pages/customer/screen/bookServicesScreen.dart';
import 'package:mam_fua/pages/customer/data/mamFua.dart';
import 'package:mam_fua/core/reusable/custom_app_bar.dart';
import 'package:mam_fua/core/reusable/book_button.dart';

class WorkerprofileScreen extends StatefulWidget {
  final MamFua? worker;

  static const String id = "worker_profile_screen";

  const WorkerprofileScreen({
    this.worker,
    super.key,
  });

  @override
  State<WorkerprofileScreen> createState() => _WorkerprofileState();
}

class _WorkerprofileState extends State<WorkerprofileScreen> {
  @override
  Widget build(BuildContext context) {
    final worker = widget.worker ??
        ModalRoute.of(context)?.settings.arguments as MamFua?;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: const CustomAppBar(
        title: "Worker Profile",
        icon: Icons.notification_add_outlined,
        iconMenu: Icons.arrow_back,
      ),
      body: worker == null
          ? const Center(child: Text("Worker profile not found"))
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 10,bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: kAvatarBackgroundColor,
                      child: const Icon(
                        Icons.person,
                        size: 60,
                        color: kPrimaryColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${worker.firstName} ${worker.lastName}',
                      style: kHeaderTextStyle,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: kRatingStarColor,
                          size: 24,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          worker.averageRating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: Card(
                        elevation: 0,

                        // shape: RoundedRectangleBorder(
                        //   borderRadius: kCardBorderRadius,
                        // ),
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Services & Pricing",
                                style: kCardTitleTextStyle,
                              ),
                              const SizedBox(height: 12),
                              ...worker.services.map((service){
                                return Padding(padding: EdgeInsets.only(bottom: 15),

                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(service.serviceName,
                                      style: kPricePrefixTextStyle,
                                      ),
                                      ...service.prices.map((price){

                                        return Padding(
                                            padding: EdgeInsets.only(bottom: 16),
                                          child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              price.optionName,
                                              style: kPriceTextStyle,
                                            ),
                                            Text(
                                              'KES ${price.price}',
                                              style: kPriceTextStyle,
                                            ),
                                          ],
                                        )

                                        );
                                      })
                                    ],

                                  ),


                                );
                              })
                              // Text.rich(
                              //   TextSpan(
                              //     children: [
                              //       const TextSpan(
                              //         text: "Starting from ",
                              //         style: kPricePrefixTextStyle,
                              //       ),
                              //       TextSpan(
                              //         text: "KSh ${worker.price}",
                              //         style: kPriceTextStyle,
                              //       ),
                              //     ],
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Container(
                      padding: EdgeInsets.all(20),

                      width: double.infinity,
                      child: BookButton(
                        text: "Book Now",
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(
                                builder: (context) => Bookservicesscreen
                                  (worker: worker,),
                              )
                                            );
                        }
                      )
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
