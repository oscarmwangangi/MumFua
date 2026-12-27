import 'package:flutter/material.dart';
import 'package:mam_fua/core/constants.dart';
import 'package:mam_fua/core/reusable/book_button.dart';
import 'package:mam_fua/core/reusable/custom_app_bar.dart';
import 'package:mam_fua/pages/customer/data/mamFua.dart';
import 'package:mam_fua/pages/customer/data/worker_service.dart';
import 'package:mam_fua/pages/customer/data/worker_service_price.dart';
import 'package:mam_fua/pages/customer/screen/paymentScreen.dart';
import 'package:mam_fua/pages/customer/data/booking.dart';
class Bookservicesscreen extends StatefulWidget {
  final MamFua? worker;
  final String? addressText;
  final String? description;
  static const String id = "book_services_screen";

  const Bookservicesscreen({
    super.key,
    this.worker,
    this.addressText,
    this.description,
  });

  @override
  State<Bookservicesscreen> createState() => _BookservicesscreenState();
}

class _BookservicesscreenState extends State<Bookservicesscreen> {
  int selectedServiceIndex = 0;
  int? selectedPriceIndex;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  late final TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    _addressController = TextEditingController(
      text: widget.addressText ?? widget.description ?? '',
    );
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  MamFua? get _worker =>
      widget.worker ?? (ModalRoute.of(context)?.settings.arguments as MamFua?);

  WorkerService? get _selectedService {
    final worker = _worker;
    if (worker == null || worker.services.isEmpty) return null;
    if (selectedServiceIndex < 0 ||
        selectedServiceIndex >= worker.services.length) {
      return null;
    }
    return worker.services[selectedServiceIndex];
  }

  WorkerServicePrice? get _selectedPrice {
    final service = _selectedService;
    if (service == null || selectedPriceIndex == null) return null;
    if (selectedPriceIndex! < 0 ||
        selectedPriceIndex! >= service.prices.length) {
      return null;
    }
    return service.prices[selectedPriceIndex!];
  }

  Future<void> _selectDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  void _onBookPressed() {
    if (_selectedPrice == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a pricing option.')),
      );
      return;
    }
    if (selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a pickup date.')),
      );
      return;
    }
    if (selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a pickup time.')),
      );
      return;
    }
    final worker = _worker!;
    final service = _selectedService!;
    final price = _selectedPrice!;

    final scheduledAt = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      selectedTime!.hour,
      selectedTime!.minute,
    );

    final booking = BookingDraft(
      workerId: worker.id,

      workerServiceId: service.id,
      workerServicePriceId: price.id,

      serviceId: service.serviceId,
      optionName: price.optionName,

      workerService: service.serviceName,

      scheduledAt: scheduledAt,

      addressText: _addressController.text.trim(),

      price: price.price,
    );

    // final addressOrDesc = _addressController.text.trim();
    // final noteInfo =
    //     addressOrDesc.isNotEmpty ? '\nNote/Address: $addressOrDesc' : '';

    // ScaffoldMessenger.of(context).showSnackBar(
    //   SnackBar(
    //     content: Text(
    //       'Booking confirmed with ${_worker?.firstName} ${_worker?.lastName} for KES ${_selectedPrice!.price}!$noteInfo',
    //     ),
    //   ),
    // );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentScreen(
          booking: booking,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final worker = _worker;

    if (worker == null) {
      return const Scaffold(
        appBar: CustomAppBar(
          title: "Book Service",
          iconMenu: Icons.arrow_back,
        ),
        body: Center(
          child: Text("Worker service not found"),
        ),
      );
    }

    if (worker.services.isEmpty) {
      return const Scaffold(
        appBar: CustomAppBar(
          title: "Book Service",
          iconMenu: Icons.arrow_back,
        ),
        body: Center(
          child: Text("No services available for this worker"),
        ),
      );
    }

    final currentService = _selectedService;
    final prices = currentService?.prices ?? [];
    final selectedPrice = _selectedPrice;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: const CustomAppBar(
        title: "Book Service",
        iconMenu: Icons.arrow_back,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Select Service",
              style: kCardTitleTextStyle,
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: worker.services.length,
                itemBuilder: (context, index) {
                  final service = worker.services[index];
                  final isSelected = selectedServiceIndex == index;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(service.serviceName),
                      selected: isSelected,
                      selectedColor: kPrimaryColor.withValues(alpha: 0.15),
                      labelStyle: TextStyle(
                        color: isSelected ? kPrimaryColor : kTextColor,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            selectedServiceIndex = index;
                            selectedPriceIndex = null;
                          });
                        }
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Select Option / Basket Size",
              style: kCardTitleTextStyle,
            ),
            const SizedBox(height: 8),
            prices.isEmpty
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.0),
                    child: Center(
                      child: Text("No options available for this service"),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: prices.length,
                    itemBuilder: (context, index) {
                      final price = prices[index];
                      final isSelected = selectedPriceIndex == index;

                      return Card(
                        elevation: 0,
                        color: isSelected
                            ? kPrimaryColor.withValues(alpha: 0.08)
                            : Colors.grey.shade50,
                        shape: RoundedRectangleBorder(
                          borderRadius: kDefaultBorderRadius,
                          side: BorderSide(
                            color: isSelected
                                ? kPrimaryColor
                                : Colors.grey.shade300,
                          ),
                        ),
                        child: ListTile(
                          leading: Icon(
                            isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                            color: isSelected ? kPrimaryColor : Colors.grey,
                          ),
                          title: Text(
                            price.optionName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          trailing: Text(
                            'KES ${price.price}',
                            style: kPriceTextStyle,
                          ),
                          onTap: () {
                            setState(() {
                              selectedPriceIndex = index;
                            });
                          },
                        ),
                      );
                    },
                  ),
            const SizedBox(height: 16),
            const Text(
              "Pickup Date & Time",
              style: kCardTitleTextStyle,
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 0,
              color: Colors.grey.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: kDefaultBorderRadius,
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.calendar_today,
                        color: kPrimaryColor),
                    title: Text(
                      selectedDate == null
                          ? 'Select pickup date'
                          : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                    ),
                    onTap: _selectDate,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading:
                        const Icon(Icons.access_time, color: kPrimaryColor),
                    title: Text(
                      selectedTime == null
                          ? 'Select pickup time'
                          : selectedTime!.format(context),
                    ),
                    onTap: _selectTime,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Address / Description (Optional)",
              style: kCardTitleTextStyle,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _addressController,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: "Enter pickup address or extra description (optional)",
                hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                filled: true,
                fillColor: Colors.grey.shade50,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: kDefaultBorderRadius,
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: kDefaultBorderRadius,
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: kDefaultBorderRadius,
                  borderSide: const BorderSide(color: kPrimaryColor),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Total Amount:",
                  style: kCardTitleTextStyle,
                ),
                Text(
                  selectedPrice == null
                      ? 'KES 0'
                      : 'KES ${selectedPrice.price}',
                  style: kHeaderHighlightStyle.copyWith(fontSize: 20),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: BookButton(
                text: "Continue to Payment",

                onPressed: _onBookPressed,
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
