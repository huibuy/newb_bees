//newb项目通用的裁剪方法
extension StringNewbEx on String {
  String compressUrl({
    required int size,
    int quality = 80,
    String? format, // bmp gif png jpg webp avif
    String resize =
        'outside', // cover , contain, fill , outside, inside https://sharp.pixelplumbing.com/api-resize
    String serverHost = 'cdn.static.newb.bio',
  }) {
    final originalUrl = this;
    if (originalUrl.contains(serverHost)) {
      var extParam = 'thumb/${size}x$size/$resize/$quality';
      var retUrl = originalUrl.replaceAll(serverHost, '$serverHost/$extParam');
      if (format != null && format.isNotEmpty) {
        retUrl = '$retUrl?f=$format';
      }
      return retUrl;
    } else {
      return originalUrl;
    }
  }
}
