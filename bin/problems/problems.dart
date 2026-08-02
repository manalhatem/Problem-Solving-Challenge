import '../problems/two_fer.dart';
import '../problems/leap.dart';
import '../problems/scrabble_score.dart';
import '../problems/atbash_cipher.dart';
import '../problems/egg.dart';
import '../problems/etl.dart';
void runAllProblems(){
  // TwoFerSolution
  print('TwoFer : ${twoFer("manal")} without name ${twoFer()}'); 
  // LeapSolution
  print('Leap: ${leapYear(2010)}');
  // ScrabbleScoreSolution
  print('Scores: ${score("Scrabble")}');
  //atbash Cipher
  print('atbash Cipher: ${AtbashCipher().encode("Hello World!")}');
  //etl
  print('Etl: ${Etl().transform({"1":['a','b','n']})}');

}