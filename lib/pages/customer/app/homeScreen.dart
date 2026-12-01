import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:mam_fua/core/constants.dart';
import 'package:mam_fua/pages/customer/widgets/mamFua_card.dart';
import 'package:mam_fua/pages/customer/data/mamFua.dart';
import 'package:mam_fua/pages/customer/data/mamFua_repository.dart';
import 'package:mam_fua/pages/customer/widgets/mamFua_map.dart';


class CustomerHomeScreen extends StatefulWidget {
  static const String id = 'customer_home_screen';

  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  LatLng _userPosition = kDefaultUserPosition;
  bool _isLoading = true;

  final MamFuaRepository _repository = FakeMamFuaRepository();

  List<MamFua> _mamfuaList = [];

  Future<void> _loadMamFua() async{
    try {
      final result = await _repository.getNearby(_userPosition);

      if (!mounted) return;

      setState(() {
        _mamfuaList = result;
        _isLoading = false;
      });
    } catch (e){
      if (!mounted){
        setState(() {
          _isLoading = false;
        });
      }
      debugPrint("Error loading Mamafua: $e");
    }
  }
  @override
  void initState() {
    super.initState();
    _getUserLocation();

  }

  String _distanceText(MamFua mamFua) {
    final meters = Geolocator.distanceBetween(
      _userPosition.latitude,
      _userPosition.longitude,
      mamFua.position.latitude,
      mamFua.position.longitude,
    );

    if (meters < 1000) {
      return "${meters.round()} m away";
    }
    return "${(meters / 1000).toStringAsFixed(1)} km away";
  }

  Future<void> _getUserLocation() async {
    try {
      final serviceEnabled =
      await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        await _loadMamFua();
        return;
      }

      var permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        await _loadMamFua();
        return;
      }

      final position = await Geolocator.getCurrentPosition();

      if (!mounted) return;

      setState(() {
        _userPosition = LatLng(
          position.latitude,
          position.longitude,
        );
      });

      await _loadMamFua();

    } catch (e) {
      debugPrint("Location error: $e");

      await _loadMamFua();
    }
  }
  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: kBackgroundColor,
        body: Center(child: CircularProgressIndicator(color: kPrimaryColor)),
      );
    }

    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: kAppBarHeight,
        elevation: 0,
        backgroundColor: kBackgroundColor,
        title: Column(
          children: [
            const Text("Location", style: kLocationTitleTextStyle),
            kSizedBoxHeight8,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.location_on, size: 20, color: kPrimaryColor),
                    kSizedBoxWidth6,
                    Text(
                      "Kasarani, Nairobi",
                      style: kLocationSubTitleTextStyle,
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {},
                  child: const Text("Change", style: kActionTextStyle),
                ),
              ],
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Map section takes 1/4 of remaining screen
          Expanded(
            flex: 1,
            child: ClipRRect(
              child: MamfuaMap(userPosition: _userPosition, mamfuaList: _mamfuaList),
            ),
          ),

          // Cards list section takes 3/4 of remaining screen
          Expanded(
            flex: 3,
            child: ListView.separated(
              padding: kCardListPadding,
              itemCount: _mamfuaList.length,
              separatorBuilder: (context, index) => kCardSeparator,
              itemBuilder: (context, index) {
                final mfua = _mamfuaList[index];
                return MamFuaCard(
                worker: mfua,
                distance: _distanceText(mfua),

                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
