abstract final class LogoUrls {
  static String forSubscription(String name) {
    final key = name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return _logos[key] ?? _fallback(name);
  }

  static String forBank(String name) {
    final key = name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return _bankLogos[key] ?? _fallback(name);
  }

  static String _fallback(String name) {
    final domain = name
        .toLowerCase()
        .replaceAll('+', '')
        .replaceAll(' ', '')
        .replaceAll('icloud', 'apple');
    return 'https://www.google.com/s2/favicons?domain=$domain.com&sz=128';
  }

  static const _logos = <String, String>{
    'netflix':
        'https://images.ctfassets.net/4cd45et68cgf/7LrExJ6PAj6MSIPkDyCO86/542b1dfb3f781f14e6d0aa1a19f98d87/netflix-logo.png',
    'adobecreativecloud':
        'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4c/Adobe_Creative_Cloud_rainbow_icon.svg/240px-Adobe_Creative_Cloud_rainbow_icon.svg.png',
    'spotify':
        'https://storage.googleapis.com/pr-newsroom-wp/1/2023/05/Spotify_Primary_Logo_RGB_Green.png',
    'duolingo':
        'https://upload.wikimedia.org/wikipedia/en/thumb/0/04/Duolingo_bird_icon.svg/240px-Duolingo_bird_icon.svg.png',
    'crave':
        'https://www.google.com/s2/favicons?domain=crave.ca&sz=128',
    'githubcopilot':
        'https://github.githubassets.com/assets/GitHub-Mark-ea2971cee799.png',
    'notion':
        'https://upload.wikimedia.org/wikipedia/commons/4/45/Notion_app_logo.png',
    'dropbox':
        'https://cfl.dropboxstatic.com/static/images/logo_catalog/dropbox_logo_glyph_2024_m1.png',
    'appleicloud':
        'https://www.google.com/s2/favicons?domain=apple.com&sz=128',
    'headspace':
        'https://www.google.com/s2/favicons?domain=headspace.com&sz=128',
    'canvapro':
        'https://static.canva.com/static/images/favicon-32x32.png',
    'linkedinpremium':
        'https://upload.wikimedia.org/wikipedia/commons/c/ca/LinkedIn_logo_initials.png',
  };

  static const _bankLogos = <String, String>{
    'tdbank':
        'https://www.google.com/s2/favicons?domain=td.com&sz=128',
    'rbc':
        'https://www.google.com/s2/favicons?domain=rbc.com&sz=128',
    'scotiabank':
        'https://www.google.com/s2/favicons?domain=scotiabank.com&sz=128',
    'bmo':
        'https://www.google.com/s2/favicons?domain=bmo.com&sz=128',
    'cibc':
        'https://www.google.com/s2/favicons?domain=cibc.com&sz=128',
    'eqbank':
        'https://www.google.com/s2/favicons?domain=eqbank.ca&sz=128',
  };
}
