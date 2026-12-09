import 'package:flutter/material.dart';
import 'package:mam_fua/core/reusable/custom_app_bar.dart';
import 'package:mam_fua/pages/customer/data/mamFua.dart';

class Bookservicesscreen extends StatelessWidget {

  final MamFua? worker;
  static const String id = "book_services_screen";

  const Bookservicesscreen({
    super.key,
    this.worker

  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          title: "Book Service"
      ),

      body: worker == null ?
      const Center(child: Text("Worker service not found")):

      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
         Text("Services"),

          Expanded(
                    child: ListView.builder(
                        itemCount: worker!.services.length,
                        itemBuilder: (context, index){
                         final service = worker!.services[index];
                         return Padding(
                           padding: const EdgeInsets.symmetric(
                             horizontal: 16,
                             vertical: 8,
                           ),
                           child: Container(
                             padding: const EdgeInsets.all(16),
                             decoration: BoxDecoration(
                               borderRadius: BorderRadius.circular(10),
                               border: Border.all(
                                 color: Colors.grey.shade300,
                               ),
                             ),
                             child: Text(service.serviceName),
                           ),
                         );
                        }

                    ),






          )

        ],
      ),
    );
  }
}
