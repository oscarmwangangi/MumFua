import 'package:flutter/material.dart';
import 'package:mam_fua/core/reusable/custom_app_bar.dart';
import 'package:mam_fua/pages/customer/data/mamFua.dart';

class Bookservicesscreen extends StatefulWidget {

  final MamFua? worker;
  static const String id = "book_services_screen";

  const Bookservicesscreen({
    super.key,
    this.worker

  });

  @override
  State<Bookservicesscreen> createState() => _BookservicesscreenState();
}

class _BookservicesscreenState extends State<Bookservicesscreen> {
  int selectedServiceIndex = 0;
  @override
  Widget build(BuildContext context) {

    final worker = widget.worker;

    return Scaffold(
      appBar: CustomAppBar(
          title: "Book Service"
      ),

      body: widget.worker == null ?
      const Center(child: Text("Worker service not found")):

      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

         Text("Services"),

          Expanded(
                    child: ListView.builder(
                        itemCount: widget.worker!.services.length,
                        itemBuilder: (context, index){
                         final service = widget.worker!.services[index];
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
                             child: InkWell(
                               onTap: () {
                         setState(() {
                         selectedServiceIndex = index;
                         });
                         },
                           child: Container(
                             padding: const EdgeInsets.all(12),
                             decoration: BoxDecoration(
                               color: selectedServiceIndex == index
                                   ? Colors.blue.shade50
                                   : Colors.white,
                               borderRadius: BorderRadius.circular(10),
                               border: Border.all(
                                 color: selectedServiceIndex == index
                                     ? Colors.blue
                                     : Colors.grey.shade300,
                               ),
                             ),
                             child: Text(service.serviceName),
                           ),
                         ),
                           ),
                         );
                        }

                    ),






          ),
          Text("Select Basket size"),
          Expanded(
              child: ListView.builder(
                itemCount:  widget.worker!.services[selectedServiceIndex].prices.length ,
                  itemBuilder: (context,index){
                    final price = widget.worker!.services[selectedServiceIndex].prices[index];

                    return
                      ListTile(
                        title: Text(price.optionName),
                        trailing: Text("KES ${price.price}"),
                      );

                  }

              ))

        ],
      ),
    );
  }
}
