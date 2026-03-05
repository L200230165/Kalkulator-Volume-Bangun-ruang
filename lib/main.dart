import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Volume Bangun Ruang',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true, // Aktifkan Material 3 untuk style modern
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 255, 112, 181)),
        scaffoldBackgroundColor: Colors.transparent,
        cardTheme: CardThemeData(
          elevation: 8,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          color: Colors.white.withOpacity(0.85),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 6,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white.withOpacity(0.9),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      home: const VolumeCalculator(),
    );
  }
}

class VolumeCalculator extends StatefulWidget {
  const VolumeCalculator({super.key});

  @override
  State<VolumeCalculator> createState() => _VolumeCalculatorState();
}

class _VolumeCalculatorState extends State<VolumeCalculator> {
  String _selectedShape = 'Kubus';
  final List<String> _shapes = ['Kubus', 'Tabung', 'Kerucut', 'Piramida', 'Bola'];

  final TextEditingController _sideController = TextEditingController();
  final TextEditingController _radiusController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _baseLengthController = TextEditingController();
  final TextEditingController _baseWidthController = TextEditingController();

  double _volume = 0.0;
  String _rumus = 'Pilih bangun ruang untuk melihat rumus';

  void _calculateVolume() {
    double volume = 0.0;

    switch (_selectedShape) {
      case 'Kubus':
        double side = double.tryParse(_sideController.text) ?? 0.0;
        volume = pow(side, 3).toDouble();
        break;
      case 'Tabung':
        double radius = double.tryParse(_radiusController.text) ?? 0.0;
        double height = double.tryParse(_heightController.text) ?? 0.0;
        volume = pi * pow(radius, 2) * height;
        break;
      case 'Kerucut':
        double radius = double.tryParse(_radiusController.text) ?? 0.0;
        double height = double.tryParse(_heightController.text) ?? 0.0;
        volume = (1 / 3) * pi * pow(radius, 2) * height;
        break;
      case 'Piramida':
        double baseLength = double.tryParse(_baseLengthController.text) ?? 0.0;
        double baseWidth = double.tryParse(_baseWidthController.text) ?? 0.0;
        double height = double.tryParse(_heightController.text) ?? 0.0;
        volume = (1 / 3) * baseLength * baseWidth * height;
        break;
      case 'Bola':
        double radius = double.tryParse(_radiusController.text) ?? 0.0;
        volume = (4 / 3) * pi * pow(radius, 3);
        break;
    }

    setState(() => _volume = volume);
  }

  Widget _buildInputFields() {
    switch (_selectedShape) {
      case 'Kubus':
        return _buildTextField('Sisi', _sideController);
      case 'Tabung':
      case 'Kerucut':
        return Column(
          children: [
            _buildTextField('Jari-jari', _radiusController),
            const SizedBox(height: 12),
            _buildTextField('Tinggi', _heightController),
          ],
        );
      case 'Piramida':
        return Column(
          children: [
            _buildTextField('Panjang Alas', _baseLengthController),
            const SizedBox(height: 12),
            _buildTextField('Lebar Alas', _baseWidthController),
            const SizedBox(height: 12),
            _buildTextField('Tinggi', _heightController),
          ],
        );
      case 'Bola':
        return _buildTextField('Jari-jari', _radiusController);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.fromARGB(255, 255, 106, 210), Color.fromARGB(255, 255, 111, 226)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Kalkulator Volume Bangun Ruang',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Hitung dengan mudah & cepat',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        DropdownButton<String>(
                          value: _selectedShape,
                          isExpanded: true,
                          items: _shapes.map((shape) => DropdownMenuItem(
                            value: shape,
                            child: Text(shape),
                          )).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedShape = value!;
                              // Reset input dan volume
                              _sideController.clear();
                              _radiusController.clear();
                              _heightController.clear();
                              _baseLengthController.clear();
                              _baseWidthController.clear();
                              _volume = 0.0;

                              // Update rumus
                              switch (_selectedShape) {
                                case 'Kubus':
                                  _rumus = 'V = s³';
                                  break;
                                case 'Tabung':
                                  _rumus = 'V = π r² t';
                                  break;
                                case 'Kerucut':
                                  _rumus = 'V = ⅓ π r² t';
                                  break;
                                case 'Piramida':
                                  _rumus = 'V = ⅓ × p × l × t';
                                  break;
                                case 'Bola':
                                  _rumus = 'V = ⁴⁄₃ π r³';
                                  break;
                              }
                            });
                          },
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Rumus: $_rumus',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        _buildInputFields(),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: _calculateVolume,
                          child: const Text('Hitung Volume', style: TextStyle(fontSize: 18)),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                if (_volume > 0)
                  AnimatedOpacity(
                    opacity: 1.0,
                    duration: const Duration(milliseconds: 600),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          children: [
                            const Text(
                              'Hasil Volume',
                              style: TextStyle(fontSize: 18, color: Colors.black54),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${_volume.toStringAsFixed(2)} cm³',
                              style: const TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: Colors.indigo,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}