class WordCount {
  // Put your code here
  Map<String, int> countWords(String allWords) {
    final regex = RegExp(
      r"[a-z0-9]+(?:'[a-z0-9]+)*",
      caseSensitive: false,
    );

    final matches = regex.allMatches(allWords);

    Map<String, int> result = {};

    for (var match in matches) {
      final word = match.group(0)!.toLowerCase();

      result[word] = (result[word] ?? 0) + 1;
    }

    return result;
  }

}