import 'dart:convert';

import 'package:dart_handman/dart_handman.dart' as dart_handman;
import 'dart:math';
import 'dart:io';
import 'dart:convert';

void main(List<String> arguments) async{
  //print('Hello world: ${dart_handman.calculate()}!');
  //I may or may have not accidentally spelt it as handman when 
  //I meant hangman, but eh, we're running with it

  print("Welcome to Handman (hangman, but I can't spell... lets see if you can!)");

  //get the random words txt doc
  var RandoWordsPath = "RandomWords.txt";
  var randoWordDict;
  if(File(RandoWordsPath).existsSync()){
    randoWordDict = File(RandoWordsPath);
    print("Random Word Dictionary Succeccfully loaded in!");
  }else{
    print("User must load in dictionary of random words to choose from!");
  }
  var random = Random();
  int randInt = random.nextInt(100);
  //sanity check
  //print(randInt);
  
  Stream<List<int>> inputStream = randoWordDict.openRead();
  int i=0;
  String guessWord = "";
  var lines = utf8.decoder.bind(inputStream).transform(const LineSplitter());
  await for (final line in lines){
    if(i == randInt){
      guessWord = line;
      //print(guessWord);
      //sanity check
    }
    i++;
  }
  //print(guessWord);
  //sanity check

  int guessWordLength = guessWord.length;
  int misses = 0;
  List priorGuesses = [];

  //the loop till the end of the game
  while(misses < 6){
    String currentSpaces = CurrentGuess(guessWord, guessWordLength, priorGuesses);
    print(currentSpaces);
    if(!currentSpaces.contains("_")){
      //means its correct!
      break;
    }
    print("Prior Guesses: $priorGuesses");
    stdout.write("Whats your guess? __");
    var userGuess = stdin.readLineSync();
    while(userGuess == null){
      stdout.write("Guess cannot be empty. Guess again! __");
      userGuess = stdin.readLineSync();
    }
    /*while(priorGuesses.contains(userGuess)){
      stdout.write("Letter already used!. Guess again! __");
      userGuess = stdin.readLineSync();
    }*/
    if(!guessWord.contains(userGuess)){
      //punishment time
      misses++;
      punishment(misses);
    }
    priorGuesses.add(userGuess);


    //quickstop
    //misses = 6;
  }
  //out of the while loop
  if(misses<6){
    print("You WIN! Congrats!");
  }else{
    print("tuf! the right word was $guessWord");
  }

}

//method for getting the body parts of the hangman
void punishment(int misses){
  switch (misses){
    case 1:
      print("Thats a head!");
    case 2:
      print("Thats the body!");
    case 3:
      print("Thats the left arm!");
    case 4: 
      print("Thats the right arm!");
    case 5:
      print("Thats the left leg! Careful! Only 1 guess left!");
    case 6:
      print("Thats the right leg! That's all!");
  }
}

String CurrentGuess(String word, int wordLength, List guessedLetters){
  String currentBlanks = "_" * wordLength;
  //ofc this ain't efficient, bc I recreate the guessed word every time
  //im also incredible lazy rn to make the more efficient version
  //but if I ever would do it, this fn would take in the current state 
  //i.e. if magazanine was the word to guess, and a, z, and g were already guessed, then
  // one arg would be the string "_agaza____"
  int guessedLettersLength = guessedLetters.length;
  //int holdLocation = 0;
  List<int> holdLocation = [];
  for (int i=0; i<guessedLettersLength; i++){
    //if(word.contains(guessedLetters[i])){}
    //gonna not do if loop bc i can get it all in with nested for
    for(int j=0; j<wordLength; j++){
      //for note taking, i represents the guessed letter list, or the word bank
      //and the j represents every letter of the word
      if(guessedLetters[i] == word.substring(j, j+1)){
        holdLocation.add(j);
      }
      //holdLocation = word.indexOf(guessedLetters[i]);
      //we can't do .indexOf bc that will only give us the first instance
      for (int k=0; k<holdLocation.length; k++){
        currentBlanks = currentBlanks.substring(0, holdLocation[k]) + guessedLetters[i] + currentBlanks.substring(holdLocation[k]+1);
        
      }
      //print(currentBlanks);
      //sanity check
    }
    holdLocation = [];
  }
  String output = "Blanks: $currentBlanks";
  return output;
  //print("Blanks: $currentBlanks");
}
