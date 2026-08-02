class House {
  final List<String> subjects = [
    "the house that Jack built.",
    "the malt",
    "the rat",
    "the cat",
    "the dog",
    "the cow with the crumpled horn",
    "the maiden all forlorn",
    "the man all tattered and torn",
    "the priest all shaven and shorn",
    "the rooster that crowed in the morn",
    "the farmer sowing his corn",
    "the horse and the hound and the horn",
  ];

  final List<String> actions = [
    "",
    "that lay in",
    "that ate",
    "that killed",
    "that worried",
    "that tossed",
    "that milked",
    "that kissed",
    "that married",
    "that woke",
    "that kept",
    "that belonged to",
  ];

  String build(int verse) {
    if (verse == 1) {
      return subjects[0];
    }

    return "${subjects[verse - 1]} ${actions[verse - 1]} ${build(verse - 1)}";
  }

  String recite(int startVerse, int endVerse) {
    List<String> result = [];

    for (int i = startVerse; i <= endVerse; i++) {
      result.add("This is ${build(i)}");
    }

    return result.join('\n');
  }
}