import 'package:flutter/material.dart';
import 'package:mam_fua/core/constants.dart';
import 'package:mam_fua/pages/customer/data/mamFua.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MamfuaMap extends StatelessWidget {
  const MamfuaMap({
    super.key,
    required LatLng userPosition,
    required List<MamFua> mamfuaList,
  }) : _userPosition = userPosition, _mamfuaList = mamfuaList;

  final LatLng _userPosition;
  final List<MamFua> _mamfuaList;

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: _userPosition,
        initialZoom: kDefaultMapZoom,
      ),
      children: [
        TileLayer(
          urlTemplate: kMapTileUrlTemplate,
          userAgentPackageName: kMapUserAgentPackageName,
        ),
        MarkerLayer(
          markers: [
            // User location marker
            Marker(
              point: _userPosition,
              width: kMarkerDimension,
              height: kMarkerDimension,
              child: const Icon(
                Icons.my_location,
                color: kUserLocationMarkerColor,
                size: kUserLocationIconSize,
              ),
            ),
            // MamFua markers
            ..._mamfuaList.map(
                  (mfua) => Marker(
                point: mfua.position,
                width: kMarkerDimension,
                height: kMarkerDimension,
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${mfua.firstName} ${mfua.lastName}'),
                        duration: kSnackBarDuration,
                      ),
                    );
                  },
                  child: const Icon(
                    Icons.location_on,
                    color: kPrimaryColor,
                    size: kMamFuaMarkerIconSize,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

