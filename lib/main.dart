import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

// Custom Colors based on the personal touch request (Soft Green and Pink)
const Color _kSoftGreen = Color(0xFFE8F6EF); // Light Mint/Green Background
const Color _kSoftPink = Color(0xFFFFE0E6); // Light Pink Accent/Card Background
const Color _kDarkTeal = Color(0xFF004D40); // Dark Teal/Green Text Color
const Color _kAccentPink = Color(0xFFE91E63); // Deep Pink for Button/App Bar

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: _kAccentPink,
      statusBarIconBrightness: Brightness.light,
    ));

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simplex: Affy\'s first build',
      theme: ThemeData(
        primaryColor: _kAccentPink,
        scaffoldBackgroundColor: _kSoftGreen,
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.pink)
            .copyWith(secondary: _kDarkTeal),
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      // Changed home to SimplexHomeWithConsoleFix
      home: const SimplexHome(),
    );
  }
}

class SimplexHome extends StatelessWidget {
  const SimplexHome({super.key});

  // The motivational message that will be printed to the console
  final String _motivationalMessage =
      "Dart with Flutter is tough but fun and I know you can do it, Affy! Gear up, keep coding!";
      
  // New, slightly less private message for the SnackBar
  final String _snackbarMessage = "Motivation engaged! Check your logs!";

  // Reliable landscape image URL
  final String _imageUrl =
      'https://images.pexels.com/photos/1632788/pexels-photo-1632788.jpeg?auto=compress&cs=tinysrgb&w=600';

  void _handleButtonPressed(BuildContext context) {
    // 1. Send the private motivation to the console/logs (Required for assignment)
    print('--- Button Clicked ---');
    print('Private Motivation: $_motivationalMessage');
    print('----------------------');

    // 2. Show a SnackBar on the UI to acknowledge the click
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_snackbarMessage),
        duration: const Duration(milliseconds: 1500),
        backgroundColor: _kAccentPink,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _kAccentPink,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Simplex: Affy\'s first build',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        elevation: 4,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // 1. Welcome Message Text
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: _kSoftPink,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: _kDarkTeal.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Text(
                  'Welcome to Simplex! My very first Flutter work. Let the widget tree bloom!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: _kDarkTeal,
                  ),
                ),
              ),

              // Spacing between Text and Button
              const SizedBox(height: 40),

              // 2. Interactive Button
              ElevatedButton.icon(
                // Pass the context to the handler so it can display the SnackBar
                onPressed: () => _handleButtonPressed(context), 
                icon: const Icon(Icons.flash_on),
                label: const Text(
                  'Click for Motivation!',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: _kAccentPink,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 8,
                ),
              ),

              // Spacing between Button and Image
              const SizedBox(height: 40),

              // 3. Image Display (from the internet)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  width: 300,
                  height: 200,
                  decoration: BoxDecoration(
                    color: _kSoftPink,
                    border: Border.all(color: _kDarkTeal.withOpacity(0.5), width: 2),
                  ),
                  child: Image.network(
                    _imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          color: _kAccentPink,
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => const Center(
                      child: Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Text(
                          'Image failed to load. (Check URL or network connection.)',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: _kDarkTeal, fontSize: 16),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
