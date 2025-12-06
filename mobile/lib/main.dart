import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FarmSense',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  File? _image;
  final picker = ImagePicker();

  Future pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.camera, imageQuality: 80);
    if (picked != null) {
      setState(() => _image = File(picked.path));
      await uploadImage(_image!);
    }
  }

  Future uploadImage(File image) async {
    try {
      // For physical devices, replace 127.0.0.1 with your computer's local IP
      // Example: 'http://192.168.1.100:8000/api/reports/'
      var uri = Uri.parse('http://127.0.0.1:8000/api/reports/');
      var request = http.MultipartRequest('POST', uri);
      
      // Add authentication token if available
      // request.headers['Authorization'] = 'Bearer YOUR_TOKEN_HERE';
      
      request.files.add(await http.MultipartFile.fromPath('image', image.path));
      
      var res = await request.send();
      var responseBody = await res.stream.bytesToString();
      
      if (res.statusCode == 201 || res.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Image uploaded successfully!')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Upload failed: ${res.statusCode}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('FarmSense')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_image != null) Image.file(_image!, height: 300),
            SizedBox(height: 20),
            ElevatedButton(onPressed: pickImage, child: Text('Take Photo')),
          ],
        ),
      ),
    );
  }
}
