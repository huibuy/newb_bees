import 'package:newb_bees/src/extension/newb/string_ext.dart';

void main() {
  //"https://cdn.static.newb.bio/100x100/outside/80/user/upload/image/7bec8c81-5dc5-40a8-8aef-6df09e51a693.jpg"
  const baseUrl =
      '"https://cdn.static.newb.bio/user/upload/image/7bec8c81-5dc5-40a8-8aef-6df09e51a693.jpg"';

  print(baseUrl.compressUrl(size: 100));
}
