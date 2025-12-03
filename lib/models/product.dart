import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final String imageAsset;
  final double price;
  final String description;
  final double rating;
  final Map<String, String> specs;
  final Color backgroundColor;

  const Product({
    required this.id,
    required this.name,
    required this.imageAsset,
    required this.price,
    required this.description,
    required this.rating,
    required this.specs,
    this.backgroundColor = Colors.white,
  });
}

final List<Product> dummyProducts = [
  Product(
    id: '1',
    name: 'V8 Engine',
    imageAsset: 'assets/images/products/engine.jpg',
    price: 4500.00,
    description: 'High-performance V8 engine suitable for sports cars. Features advanced fuel injection and lightweight construction.',
    rating: 4.8,
    specs: {
      'Type': 'V8',
      'Displacement': '5.0L',
      'Horsepower': '450 HP',
      'Torque': '400 lb-ft',
    },
    backgroundColor: const Color(0xFFEFEBE9),
  ),
  Product(
    id: '2',
    name: 'Ceramic Brakes',
    imageAsset: 'assets/images/products/brakes.png',
    price: 1200.00,
    description: 'Premium ceramic brake kit for superior stopping power and heat dissipation. Includes calipers and pads.',
    rating: 4.9,
    specs: {
      'Material': 'Carbon Ceramic',
      'Caliper': '6-Piston',
      'Rotor Size': '380mm',
      'Compatibility': 'Universal Sport',
    },
    backgroundColor: const Color(0xFFEFEBE9),
  ),
  Product(
    id: '3',
    name: 'Turbocharger',
    imageAsset: 'assets/images/products/turbo.jpg',
    price: 850.00,
    description: 'Twin-scroll turbocharger designed to reduce lag and increase power output at lower RPMs.',
    rating: 4.7,
    specs: {
      'Type': 'Twin-Scroll',
      'Boost': '25 PSI',
      'Cooling': 'Oil & Water',
      'Inlet': '3 inch',
    },
    backgroundColor: const Color(0xFFE3F2FD),
  ),
  Product(
    id: '4',
    name: 'Master Cylinder',
    imageAsset: 'assets/images/products/cylinder.png',
    price: 150.00,
    description: 'Durable brake master cylinder ensuring consistent hydraulic pressure for your braking system.',
    rating: 4.5,
    specs: {
      'Material': 'Aluminum',
      'Bore Size': '1 inch',
      'Reservoir': 'Included',
      'Warranty': '2 Years',
    },
    backgroundColor: const Color(0xFFE3F2FD),
  ),
  Product(
    id: '5',
    name: 'ECU Unit',
    imageAsset: 'assets/images/products/ecu.png',
    price: 600.00,
    description: 'Programmable Engine Control Unit for tuning fuel maps and ignition timing.',
    rating: 4.6,
    specs: {
      'Channels': '8',
      'Interface': 'USB / CAN',
      'Software': 'Included',
    },
    backgroundColor: const Color(0xFFFAFAFA),
  ),
  Product(
    id: '6',
    name: 'Water Pump',
    imageAsset: 'assets/images/products/pump.png',
    price: 80.00,
    description: 'High-flow water pump to keep your engine running cool under all conditions.',
    rating: 4.4,
    specs: {
      'Flow Rate': '50 GPM',
      'Material': 'Cast Iron',
      'Drive': 'Belt',
    },
    backgroundColor: const Color(0xFFFAFAFA),
  ),
  Product(
    id: '7',
    name: 'Sport Exhaust',
    imageAsset: 'assets/images/products/exhaust.png',
    price: 950.00,
    description: 'Titanium sport exhaust system with aggressive tone and improved flow for maximum performance.',
    rating: 4.9,
    specs: {
      'Material': 'Titanium',
      'Diameter': '3 inch',
      'Sound Level': '95 dB',
      'Weight': '15 lbs',
    },
    backgroundColor: const Color(0xFFEFEBE9),
  ),
  Product(
    id: '8',
    name: 'Coilover Kit',
    imageAsset: 'assets/images/products/coilover.png',
    price: 1800.00,
    description: 'Adjustable coilover suspension kit for precise handling and ride height customization.',
    rating: 4.8,
    specs: {
      'Adjustment': '32-way Damping',
      'Spring Rate': 'Variable',
      'Ride Height': '0-3 inch drop',
      'Warranty': '3 Years',
    },
    backgroundColor: const Color(0xFFE3F2FD),
  ),
  Product(
    id: '9',
    name: 'Racing Seats',
    imageAsset: 'assets/images/products/seats.png',
    price: 1200.00,
    description: 'FIA-approved racing bucket seats with carbon fiber shell and 6-point harness compatibility.',
    rating: 4.7,
    specs: {
      'Material': 'Carbon Fiber',
      'Weight': '12 kg',
      'FIA Approved': 'Yes',
      'Color Options': '5',
    },
    backgroundColor: const Color(0xFFFAFAFA),
  ),
  Product(
    id: '10',
    name: 'Performance Clutch',
    imageAsset: 'assets/images/products/clutch.png',
    price: 550.00,
    description: 'Heavy-duty performance clutch kit capable of handling up to 600HP with smooth engagement.',
    rating: 4.6,
    specs: {
      'Capacity': '600 HP',
      'Material': 'Ceramic',
      'Pedal Feel': 'Stock-like',
      'Includes': 'Pressure Plate',
    },
    backgroundColor: const Color(0xFFEFEBE9),
  ),
];
