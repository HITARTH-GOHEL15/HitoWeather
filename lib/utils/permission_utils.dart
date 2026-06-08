import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';

Future<bool> handleLocationPermission(BuildContext context) async {
  LocationPermission permission;

  permission = await Geolocator.checkPermission();

  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied) {
      await showPermissionDialog(context);
      return false;
    }
  }

  if (permission == LocationPermission.deniedForever) {
    await showPermissionDialog(context);
    return false;
  }

  return true;
}

Future<void> showPermissionDialog(BuildContext context) async {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: const Text("Location Permission Required"),
      content: const Text(
        "Location permission is required to fetch weather data. "
            "Please allow location permission to continue.",
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            // Close the app
            SystemNavigator.pop();
          },
          child: const Text("OK", style: TextStyle(color: Colors.blue)),
        ),
      ],
    ),
  );
}