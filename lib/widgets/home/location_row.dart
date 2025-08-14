import 'package:flutter/material.dart';

class LocationGreetingRow extends StatelessWidget {
  final String selectedLocation;
  final List<String> locations;
  final String username;
  final ValueChanged<String?> onLocationChanged;

  const LocationGreetingRow({
    Key? key,
    required this.selectedLocation,
    required this.locations,
    required this.username,
    required this.onLocationChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(Icons.location_on, color: Colors.orange, size: 20),
            SizedBox(width: 4),
            DropdownButton<String>(
              value: selectedLocation,
              underline: SizedBox(), 
              icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey, size: 18),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black,
              ),
              onChanged: onLocationChanged,
              items: locations.map((String location) {
                return DropdownMenuItem<String>(
                  value: location,
                  child: Text(location),
                );
              }).toList(),
            ),
          ],
        ),
        Text(
          "Hi, $username",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}
