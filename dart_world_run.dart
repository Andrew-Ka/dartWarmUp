//import 'package:dart_world_run/dart_world_run.dart' as dart_world_run;
import 'dart:collection';
import 'dart:ffi';
import 'dart:io';

void main(List<String> arguments) {
  //print('Hello world: ${dart_world_run.calculate()}!');
  print('making a terminal app is ez');
  print('Give me 2 words (or sentences), and i\'ll tell you if its a palindrome!' );
  print("Word 1:");
  var word1 = stdin.readLineSync();
  if(word1 == null){
    while(word1 == null){
      print("Word 1 cannot be null, re-enter word 1.");
      print("Word 1:");
      word1 = stdin.readLineSync();
    }
  }
  print("Word 2:");
  var word2 = stdin.readLineSync();
  if(word2 == null){
    while(word2 == null){
      print("Word 2 cannot be null, re-enter word 1.");
      print("Word 2:");
      word2 = stdin.readLineSync();
    }
  }

  bool isPali = pali(word1, word2);
  if(isPali){
    print("$word1 and $word2 ARE palindromes!");
    /*
      2 things:
        1. its bad practice in dart to use + to concatenate strings. Hence, using
           $ for interprolation is better
        2. when using interprolation, avoid using curly braces when not needed
      alongside these two, but not seen here, u can concat strings (more effectively)
      by using 'a new' 
      'line without' separating them with a + symbol
      all this is more effective in dart and can be found in docs 
      (https://dart.dev/effective-dart/usage#strings)
    */
  }else{
    print("$word1 and $word2 ARE NOT palindromes!");
  }
}

bool pali(var str1, var str2){
  num? lesgo = str1?.length.toInt();
  if(lesgo == null){
    return false;
  }
  if(str1.length != str2.length){
    print("$str1 and $str2 are two different lengths");
    return false;
  }
  final reverseStr1 = List<String>.filled(lesgo.toInt(), '');
  for(int i=0; i<lesgo; i++){
    reverseStr1[i] = str1?.substring(lesgo-i-1, lesgo-i);
  }

  //checker
  /*
  for(int i=0; i<lesgo; i++){
    print(reverseStr1[i]);
  }
  */

  for(int i=0; i<lesgo; i++){
    if(reverseStr1[i] != str2.substring(i, i+1)){
      return false;
    }
  }
  
  //else, its all the same, palindrome
  return true;
}