import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  File? _profileImage;
  bool _isDarkMode = false;

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 45, 17, 70),
      padding: const EdgeInsets.only(top: 80, left: 24, right: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: _pickImage,
            child: CircleAvatar(
              radius: 45,
              backgroundColor: Colors.white.withOpacity(0.2),
              backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
              child: _profileImage == null 
                  ? const Icon(Icons.add_a_photo, size: 30, color: Colors.white) 
                  : null,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Mennah Ameer",
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Text(
            "Test@test.com",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Dark Mode", 
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)
              ),
              AnimatedToggleSwitch<bool>.dual(
                current: _isDarkMode,
                first: false,
                second: true,
                spacing: 10,
                height: 40,
                onChanged: (b) => setState(() => _isDarkMode = b),
                styleBuilder: (b) => ToggleStyle(
                  indicatorColor: b ? Colors.orange : Colors.grey.shade400,
                  backgroundColor: Colors.white.withOpacity(0.1),
                ),
                iconBuilder: (value) => value
                    ? const Icon(Icons.nightlight_round, color: Colors.white, size: 18)
                    : const Icon(Icons.wb_sunny, color: Colors.white, size: 18),
                textBuilder: (value) => value 
                    ? const Center(child: Text('ON', style: TextStyle(color: Colors.white, fontSize: 12))) 
                    : const Center(child: Text('OFF', style: TextStyle(color: Colors.white, fontSize: 12))),
              ),
            ],
          ),
        ],
      ),
    );
  }
}