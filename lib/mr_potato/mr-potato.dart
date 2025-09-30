import 'package:flutter/material.dart';

class MrPotato extends StatefulWidget {
  const MrPotato({super.key});

  @override
  State<MrPotato> createState() => _MrPotatoState();
}

class _MrPotatoState extends State<MrPotato> {
  // Map to hold the visibility of each part
  final Map<String, bool> _partsVisibility = {
    'body': true,
    'arms': true,
    'ears': true,
    'eyes': true,
    'eyebrows': true,
    'glasses': true,
    'hat': true,
    'mouth': true,
    'mustache': true,
    'nose': true,
    'shoes': true,
  };

  // Map to hold image file names
  final Map<String, String> _imageFiles = {
    'body': 'assets/body.png',
    'arms': 'assets/arms.png',
    'ears': 'assets/ears.png',
    'eyes': 'assets/eyes.png',
    'eyebrows': 'assets/eyebrows.png',
    'glasses': 'assets/glasses.png',
    'hat': 'assets/hat.png',
    'mouth': 'assets/mouth.png',
    'mustache': 'assets/mustache.png',
    'nose': 'assets/nose.png',
    'shoes': 'assets/shoes.png',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mr. Potato'),
        centerTitle: true,
        backgroundColor: Colors.brown[400],
      ),
      backgroundColor: const Color(0xFFFFFFCC), // Light yellow
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: SizedBox(
                width: 300,
                height: 400,
                child: Stack(
                  alignment: Alignment.center,
                  children: _partsVisibility.entries.map((entry) {
                    final partName = entry.key;
                    final isVisible = entry.value;
                    return Visibility(
                      visible: isVisible,
                      child: Image.asset(
                        _imageFiles[partName]!,
                        fit: BoxFit.contain,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              childAspectRatio: 3,
              physics: const NeverScrollableScrollPhysics(),
              children: _partsVisibility.keys.map((partName) {
                return CheckboxListTile(
                  value: _partsVisibility[partName],
                  onChanged: (value) {
                    setState(() {
                      _partsVisibility[partName] = value!;
                    });
                  },
                  title: Text(partName),
                  controlAffinity: ListTileControlAffinity.leading,
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
