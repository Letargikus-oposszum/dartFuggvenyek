import "dart:ffi";
import "dart:io";
import "dart:math";

Random random = new Random();
String word = "This is not a word";
List<String> characters = word.split("");
List<String> vowels = ["e", "u", "i", "o", "a"];

int getRandomNumber() {
  int randomNum = random.nextInt(99) + 1;
  return randomNum;
}

String getEvenOdd() {
  int randomNum = random.nextInt(99) + 1;
  if (randomNum % 2 == 0) {
    return "even";
  }
  return "odd";
}

List<int> getDividers() {
  int randomNum = random.nextInt(99) + 1;
  List<int> numDividers = [];
  for (int i = 1; i <= 10; i++) {
    if (randomNum % i == 0) {
      numDividers.add(i);
    }
  }
  print(randomNum);
  return numDividers;
}

List<String> getVowels() {
  List<String> wordVowels = [];

  vowels.forEach(
    (vowel) {
      characters.forEach(
        (character) {
          if (character == vowel) {wordVowels.add(character);};
        }
      );
    }
  );

  return wordVowels;
}

List<String> getConsonants() {
  List<String> wordConsonants = [];

  vowels.forEach(
    (vowel) {
      characters.forEach(
        (character) {
          if (!character.contains(vowel)) {wordConsonants.add(character);};
        }
      );
    }
  );

  return wordConsonants;
}

String getFirst(){
  String? firstChar = characters.first;
  return firstChar;
}

// int sumOfDigits(){
//   String numberRaw = "56";
//   List<String> splittedNum = numberRaw.split("");
// }
void main() {
  print(getRandomNumber());
  print(getEvenOdd());
  print(getDividers());
  print(getVowels());
  print(getConsonants());
  print(getFirst());
  print("");
}
