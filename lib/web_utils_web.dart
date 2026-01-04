// Web-specific implementation
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

void setupWebIframe(String url, String viewType) {
  // Create iframe element
  final iframe = html.IFrameElement()
    ..src = url
    ..style.border = 'none'
    ..style.width = '100%'
    ..style.height = '100%'
    ..allowFullscreen = true
    ..allow = 'camera; microphone; geolocation; payment';

  // Register the platform view
  ui_web.platformViewRegistry.registerViewFactory(
    viewType,
    (int viewId) => iframe,
  );
}

