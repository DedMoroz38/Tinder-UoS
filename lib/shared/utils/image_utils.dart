class ImageUtils {
  static const String baseImageUrl = 'http://localhost:3000';
  
  /// Formats an image URL to ensure it loads from localhost:3000
  /// Handles both relative and absolute URLs
  static String formatImageUrl(String url) {
    // If the URL is already absolute and starts with http/https, return as is
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return url;
    }
    
    // If the URL starts with a slash, it's a relative URL from root
    if (url.startsWith('/')) {
      return '$baseImageUrl$url';
    }
    
    // If the URL doesn't start with a slash, add one
    return '$baseImageUrl/$url';
  }
}

