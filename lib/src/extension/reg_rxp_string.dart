extension StringRegRxp on String {
  bool get isValidTikTok {
    const _tiktokRegExpString = r'^(http(s?))?.*(tiktok.com){1}.*$';
    return RegExp(_tiktokRegExpString, caseSensitive: false).hasMatch(this);
  }

  bool get isValidInstagram {
    const _instagramRegExpString = r'^(http(s?))?.*(instagram.com){1}.*$';
    return RegExp(_instagramRegExpString, caseSensitive: false).hasMatch(this);
  }

  bool get isValidEmail {
    return RegExp(
            r"^^[\w!#$%&'*+/=?^_`{|}~-]+(?:\.[\w!#$%&'*+/=?^_`{|}~-]+)*@(?:[\w](?:[\w-]*[\w])?\.)+[\w](?:[\w-]*[\w])?$")
        .hasMatch(this);
  }

  bool get isValidUrl {
    return RegExp(r'(https|http)?:\/\/([\w-]+\.)+[\w-]+(.*)$').hasMatch(this);
  }
}
