/// A utility class for converting between Kana types and to Romaji.
class KanaConverter {
  // A comprehensive map for Hiragana to Romaji conversion.
  // Longer sequences must come before shorter ones to ensure correct matching (e.g., "っか" before "っ").
  static const Map<String, String> _hiraganaToRomajiMap = {
    'きゃ': 'kya', 'きゅ': 'kyu', 'きょ': 'kyo',
    'しゃ': 'sha', 'しゅ': 'shu', 'しょ': 'sho',
    'ちゃ': 'cha', 'ちゅ': 'chu', 'ちょ': 'cho',
    'にゃ': 'nya', 'にゅ': 'nyu', 'にょ': 'nyo',
    'ひゃ': 'hya', 'ひゅ': 'hyu', 'ひょ': 'hyo',
    'みゃ': 'mya', 'みゅ': 'myu', 'みょ': 'myo',
    'りゃ': 'rya', 'りゅ': 'ryu', 'りょ': 'ryo',
    'ぎゃ': 'gya', 'ぎゅ': 'gyu', 'ぎょ': 'gyo',
    'じゃ': 'ja', 'じゅ': 'ju', 'じょ': 'jo',
    'ぢゃ': 'ja', 'ぢゅ': 'ju', 'ぢょ': 'jo',
    'びゃ': 'bya', 'びゅ': 'byu', 'びょ': 'byo',
    'ぴゃ': 'pya', 'ぴゅ': 'pyu', 'ぴょ': 'pyo',

    // Geminated consonants (small tsu 'っ')
    'っか': 'kka', 'っき': 'kki', 'っく': 'kku', 'っけ': 'kke', 'っこ': 'kko',
    'っさ': 'ssa', 'っし': 'sshi', 'っす': 'ssu', 'っせ': 'sse', 'っそ': 'sso',
    'った': 'tta', 'っち': 'tchi', 'っつ': 'ttsu', 'って': 'tte', 'っと': 'tto',
    'っな': 'nna', 'っに': 'nni', 'っぬ': 'nnu', 'っね': 'nne', 'っの': 'nno',
    'っは': 'hha', 'っひ': 'hhi', 'っふ': 'ffu', 'っへ': 'hhe', 'っほ': 'hho',
    'っま': 'mma', 'っみ': 'mmi', 'っむ': 'mmu', 'っめ': 'mme', 'っも': 'mmo',
    'っや': 'yya', 'っゆ': 'yyu', 'っよ': 'yyo',
    'っら': 'rra', 'っり': 'rri', 'っる': 'rru', 'っれ': 'rre', 'っろ': 'rro',
    'っわ': 'wwa',
    'っを': 'wo', // Small tsu before ん, を is less common, but included.
    'っが': 'gga', 'っぎ': 'ggi', 'っぐ': 'ggu', 'っげ': 'gge', 'っご': 'ggo',
    'っざ': 'zza', 'っじ': 'zzji', 'っず': 'zzu', 'っぜ': 'zze', 'っぞ': 'zzo',
    'っだ': 'dda', 'っぢ': 'ddji', 'っづ': 'ddzu', 'っで': 'dde', 'っど': 'ddo',
    'っば': 'bba', 'っび': 'bbi', 'っぶ': 'bbu', 'っべ': 'bbe', 'っぼ': 'bbo',
    'っぱ': 'ppa', 'っぴ': 'ppi', 'っぷ': 'ppu', 'っぺ': 'ppe', 'っぽ': 'ppo',

    // Basic Hiragana
    'あ': 'a', 'い': 'i', 'う': 'u', 'え': 'e', 'お': 'o',
    'か': 'ka', 'き': 'ki', 'く': 'ku', 'け': 'ke', 'こ': 'ko',
    'さ': 'sa', 'し': 'shi', 'す': 'su', 'せ': 'se', 'そ': 'so',
    'た': 'ta', 'ち': 'chi', 'つ': 'tsu', 'て': 'te', 'と': 'to',
    'な': 'na', 'に': 'ni', 'ぬ': 'nu', 'ね': 'ne', 'の': 'no',
    'は': 'ha', 'ひ': 'hi', 'ふ': 'fu', 'へ': 'he', 'ほ': 'ho',
    'ま': 'ma', 'み': 'mi', 'む': 'mu', 'め': 'me', 'も': 'mo',
    'や': 'ya', 'ゆ': 'yu', 'よ': 'yo',
    'ら': 'ra', 'り': 'ri', 'る': 'ru', 'れ': 're', 'ろ': 'ro',
    'わ': 'wa', 'を': 'wo', 'ん': 'n',

    // Dakuten/Handakuten Hiragana
    'が': 'ga', 'ぎ': 'gi', 'ぐ': 'gu', 'げ': 'ge', 'ご': 'go',
    'ざ': 'za', 'じ': 'ji', 'ず': 'zu', 'ぜ': 'ze', 'ぞ': 'zo',
    'だ': 'da', 'ぢ': 'ji', 'づ': 'zu', 'で': 'de', 'ど': 'do',
    'ば': 'ba', 'び': 'bi', 'ぶ': 'bu', 'べ': 'be', 'ぼ': 'bo',
    'ぱ': 'pa', 'ぴ': 'pi', 'ぷ': 'pu', 'ぺ': 'pe', 'ぽ': 'po',

    // Less common/obsolete Hiragana
    'ゔぁ': 'va', 'ゔぃ': 'vi', 'ゔ': 'vu', 'ゔぇ': 've', 'ゔぉ': 'vo',
    'ゐ': 'wi', 'ゑ': 'we',

    // Small Hiragana characters (usually handled by preceding character, but included for completeness if they appear alone)
    'ぁ': 'a', 'ぃ': 'i', 'ぅ': 'u', 'ぇ': 'e', 'ぉ': 'o',
    'っ': '', // Small tsu alone is silent or a pause.
    'ゃ': 'ya', 'ゅ': 'yu', 'ょ': 'yo',
    'ゎ': 'wa',
  };

  // Memoize the sorted keys for performance
  static final List<String> _sortedHiraganaKeys = _hiraganaToRomajiMap.keys
      .toList()
    ..sort((a, b) => b.length.compareTo(a.length));

  /// Converts a Japanese string containing Katakana to Hiragana.
  /// Non-Katakana characters (Hiragana, Kanji, punctuation, spaces, Romaji) are left unchanged.
  static String convertKatakanaToHiragana(String katakanaText) {
    final StringBuffer hiraganaBuffer = StringBuffer();
    for (int i = 0; i < katakanaText.length; i++) {
      final int charCode = katakanaText.codeUnitAt(i);
      // Katakana Unicode range: U+30A0 – U+30FF
      // Hiragana Unicode range: U+3040 – U+309F
      if (charCode >= 0x30A0 && charCode <= 0x30FF) {
        // Most Katakana characters have a direct Hiragana equivalent by subtracting 0x60
        hiraganaBuffer.writeCharCode(charCode - 0x60);
      } else {
        // Keep non-Katakana characters as they are
        hiraganaBuffer.writeCharCode(charCode);
      }
    }
    return hiraganaBuffer.toString();
  }

  static String replaceElongatedDotSymbol(String hiragana) {
    final vowelMap = {'a': 'あ', 'i': 'い', 'u': 'う', 'e': 'え', 'o': 'お'};
    final characters = hiragana.split("");
    for (var i = 1; i < characters.length; i++) {
      if (characters[i] == "゜") {
        final character = _hiraganaToRomajiMap[characters[i - 1]];
        if (character != null) {
          final vowel = vowelMap[character[character.length - 1]];
          if (vowel != null) {
            characters[i] = vowel;
          }
        }
      }
    }
    return characters.join("");
  }

  /// Converts a Japanese string containing Hiragana to Romaji.
  /// Kanji, Katakana, punctuation, spaces, and Romaji characters are left unchanged.
  /// This function assumes the input has already had any Katakana converted to Hiragana if desired.
  static String convertHiraganaToRomaji(String hiraganaText) {
    String result = replaceElongatedDotSymbol(hiraganaText);

    // Iterate through sorted keys (longer sequences first) to replace Hiragana with Romaji
    for (final key in _sortedHiraganaKeys) {
      if (result.contains(key)) {
        result = result.replaceAll(key, _hiraganaToRomajiMap[key]!);
      }
    }

    // Handle the special case of 'ん' followed by certain consonants (e.g., 'んば' -> 'nba' not 'nbba')
    // This is a simplified rule for the 'n' sound.
    // More complex rules might involve 'm' before 'b' or 'p'.
    result =
        result.replaceAll('nb', 'n-b'); // Prevent 'nba' from becoming 'nbba'
    result =
        result.replaceAll('np', 'n-p'); // Prevent 'npa' from becoming 'nppa'
    result =
        result.replaceAll('nm', 'n-m'); // Prevent 'nma' from becoming 'nmma'

    return result;
  }

  static bool isHiragana(String text) {
    // This regular expression checks if the string contains only characters
    // within the Hiragana Unicode block (U+3040 to U+309F).
    final hiraganaRegex = RegExp(r'^[\u3040-\u309F]+$');
    return hiraganaRegex.hasMatch(text);
  }

  static bool isKanji(String text) {
    // This regular expression is designed to match strings that contain ONLY Kanji.
    // \u4E00-\u9FFF: The primary CJK Unified Ideographs block, covering most common Kanji.
    final kanjiRegex = RegExp(r'^[\u4E00-\u9FFF]*$');
    return kanjiRegex.hasMatch(text);
  }
}
