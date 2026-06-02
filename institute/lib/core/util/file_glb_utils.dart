bool  isGlbFile(String url) {
  try {
    final uri = Uri.parse(url);
    final path = uri.path;
    return path.toLowerCase().endsWith('.glb');
  } catch (e) {
    return false;
  }
}