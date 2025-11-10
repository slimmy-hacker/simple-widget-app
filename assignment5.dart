import 'package:my_flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // Root widget and app-level configuration
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Simple App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  // Main screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Simple App'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          // SingleChildScrollView prevents overflow on small screens
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Welcome to My Simple App!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                // ElevatedButton with icon, style and accessible tooltip
                ElevatedButton.icon(
                  onPressed: () {
                    // Use ScaffoldMessenger to show feedback instead of print()
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Button clicked!')),
                    );
                  },
                  icon: const Icon(Icons.touch_app),
                  label: const Text('Click Me'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 12.0),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                ),
                const SizedBox(height: 20),
                // Image with loading indicator and graceful error handling
                Semantics(
                  label: 'Flutter logo',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      'https://flutter.dev/images/flutter-logo-sharing.png',
                      width: 150,
                      height: 150,
                      fit: BoxFit.contain,
                      // Loading builder shows a progress indicator while image loads
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        final expected = loadingProgress.expectedTotalBytes;
                        final received = loadingProgress.cumulativeBytesLoaded;
                        final progress =
                            (expected != null && expected > 0) ? received / expected : null;
                        return SizedBox(
                          width: 150,
                          height: 150,
                          child: Center(
                            child: CircularProgressIndicator(value: progress),
                          ),
                        );
                      },
                      // Error builder shows an icon and optional message on failure
                      errorBuilder: (context, error, stackTrace) {
                        return SizedBox(
                          width: 150,
                          height: 150,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.broken_image, size: 48, color: Colors.grey),
                              SizedBox(height: 6),
                              Text(
                                'Image failed to load',
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                            ],
                          ),
                        );
                      },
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