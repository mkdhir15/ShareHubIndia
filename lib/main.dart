import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter/widgets.dart';

// Conditional imports for web-specific code
import 'web_utils_stub.dart'
if (dart.library.html) 'web_utils_web.dart' as web_utils;

void main() {
  // Fix status bar color globally (important for WebView apps)
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark, // Android
      statusBarBrightness: Brightness.light, // iOS
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShareHub India',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  WebViewController? _controller;
  bool _isLoading = true;

  final String _websiteUrl = 'https://sharehubindia.lovable.app/';
  static const String _iframeViewType = 'sharehub-iframe';

  @override
  void initState() {
    super.initState();

    if (kIsWeb) {
      _setupWebIframe();
      _isLoading = false;
    } else {
      _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(Colors.white)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageStarted: (_) {
              setState(() => _isLoading = true);
            },
            onPageFinished: (_) {
              setState(() => _isLoading = false);
            },
          ),
        )
        ..loadRequest(Uri.parse(_websiteUrl));
    }
  }

  void _setupWebIframe() {
    if (kIsWeb) {
      web_utils.setupWebIframe(_websiteUrl, _iframeViewType);
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🌐 WEB
    if (kIsWeb) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: HtmlElementView(viewType: _iframeViewType),
      );
    }

    // 📱 ANDROID / IOS
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          top: true,
          bottom: false,
          child: Stack(
            children: [
              if (_controller != null)
                WebViewWidget(controller: _controller!),
              if (_isLoading)
                const Center(child: CircularProgressIndicator()),
            ],
          ),
        ),
      ),
    );
  }
}
