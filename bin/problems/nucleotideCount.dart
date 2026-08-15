class InvalidNucleotideException implements Exception {}

class NucleotideCount {
  // Put your code here
  Map<String , int > count(String text){
    int A=0;
    int T=0;
    int C=0;
    int G=0;
    for(var char in text.toLowerCase().split('')){
      if(char=='a') {
        A++;}
      else if(char=='c') {
        C++;
      } else if(char=='g') {
        G++;
      }else if(char=='t') {
        T++;
      }
      else {
        throw InvalidNucleotideException();
      }
    }
    return {
      'A': A, 'C': C, 'G': G, 'T': T
    };


  }
}