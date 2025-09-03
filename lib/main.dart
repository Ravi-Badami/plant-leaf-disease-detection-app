import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:device_info_plus/device_info_plus.dart';

void main() {
  runApp(PlantDiseaseApp());
}

class PlantDiseaseApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plant Disease Classifier',
      theme: ThemeData(primarySwatch: Colors.green),
      home: ImageClassifierPage(),
    );
  }
}

class ImageClassifierPage extends StatefulWidget {
  @override
  _ImageClassifierPageState createState() => _ImageClassifierPageState();
}

class _ImageClassifierPageState extends State<ImageClassifierPage> {
  File? _image;
  String? _prediction;
  bool _loading = false;
  String deviceName = "Unknown Device";

  @override
  void initState() {
    super.initState();
    _getDeviceInfo();
  }

  Future<void> _getDeviceInfo() async {
    final deviceInfoPlugin = DeviceInfoPlugin();
    final androidInfo = await deviceInfoPlugin.androidInfo;
    setState(() {
      deviceName = androidInfo.model ?? "Unknown Android";
    });
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _prediction = null;
      });

      await _sendImageForPrediction(_image!);
    }
  }

  Future<void> _sendImageForPrediction(File imageFile) async {
    setState(() => _loading = true);

    var request = http.MultipartRequest(
      'POST',
      //Uri.parse('http://192.168.0.126:5000/predict'),
      Uri.parse('http://192.168.30.117:5000/predict'),

    );

    request.fields['device_name'] = deviceName;
    request.files.add(await http.MultipartFile.fromPath('file', imageFile.path));

    var response = await request.send();

    if (response.statusCode == 200) {
      final responseBody = await response.stream.bytesToString();
      final decoded = json.decode(responseBody);
      setState(() {
        _prediction = decoded['prediction'];
      });
    } else {
      setState(() {
        _prediction = "Failed to get prediction.";
      });
    }

    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Plant Disease Classifier")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (_image != null)
              Image.file(_image!, height: 200)
            else
              Container(
                height: 200,
                color: Colors.grey[300],
                child: Center(child: Text("No image selected")),
              ),
            SizedBox(height: 20),
            if (_loading)
              CircularProgressIndicator()
            else if (_prediction != null)
              Text("Prediction: $_prediction", style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _pickImage(ImageSource.gallery),
              icon: Icon(Icons.image),
              label: Text("Pick from Gallery"),
            ),
            ElevatedButton.icon(
              onPressed: () => _pickImage(ImageSource.camera),
              icon: Icon(Icons.camera_alt),
              label: Text("Capture with Camera"),
            ),
          ],
        ),
      ),
    );
  }
}
