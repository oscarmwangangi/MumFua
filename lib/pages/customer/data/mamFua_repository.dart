import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:mam_fua/pages/customer/data/mamFua.dart';

abstract class MamFuaRepository{
  Future<List<MamFua>> getNearby(LatLng userPosition);

}

class FakeMamFuaRepository implements MamFuaRepository{

  @override
  Future<List<MamFua>> getNearby(LatLng userPosition) async {
    await Future.delayed(
      const Duration(seconds: 1),
    );

    return const[
      MamFua(
        id: 1,
        name: "Mama Sarah",
        position: LatLng(-1.2910, 36.8225),
        rating: 4.8,
        price: "500",
      ),
      MamFua(
        id: 2,
        name: "Mama Jane",
        position: LatLng(-1.2930, 36.8210),
        rating: 4.5,
        price: "600",
      ),
      MamFua(
        id:3,
        name: "Mama Mary",
        position: LatLng(-1.2925, 36.8230),
        rating: 4.2,
        price: "450",
      ),

    ];
  }

}