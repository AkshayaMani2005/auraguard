class ScanResult {
  final String status; // Safe, Suspicious, Dangerous
  final String color; // green, yellow, red
  final String tip;

  const ScanResult({required this.status, required this.color, required this.tip});

  Map<String, String> toJson() => {
        'status': status,
        'color': color,
        'tip': tip,
      };
}

class RuleBasedScanner {
  static const List<String> suspiciousKeywords = [
    'urgent',
    'verify now',
    'click here',
    'free gift',
    'update password',
  ];

  static const List<String> fakeDomainFragments = [
    'paytm-secure',
    'bank-login',
    'otp-verify',
  ];

  static ScanResult scan(String input) {
    final String lower = input.trim().toLowerCase();

    if (lower.isEmpty) {
      return const ScanResult(
        status: 'Safe',
        color: 'green',
        tip: 'No content provided.',
      );
    }

    // Dangerous if clearly malicious indicators are present
    if (_containsHttpNotHttps(lower) || _containsFakeDomain(lower)) {
      return const ScanResult(
        status: 'Dangerous',
        color: 'red',
        tip: 'Detected insecure link or fake-looking domain.',
      );
    }

    // Suspicious if phishing-y language is used
    if (_containsSuspiciousKeywords(lower)) {
      return const ScanResult(
        status: 'Suspicious',
        color: 'yellow',
        tip: 'Message contains common phishing keywords. Proceed with caution.',
      );
    }

    return const ScanResult(
      status: 'Safe',
      color: 'green',
      tip: 'No obvious phishing indicators detected.',
    );
  }

  static bool _containsHttpNotHttps(String text) {
    // Look for http:// not followed by s
    return text.contains('http://');
  }

  static bool _containsFakeDomain(String text) {
    for (final String frag in fakeDomainFragments) {
      if (text.contains(frag)) return true;
    }
    return false;
  }

  static bool _containsSuspiciousKeywords(String text) {
    for (final String k in suspiciousKeywords) {
      if (text.contains(k)) return true;
    }
    return false;
  }
}


