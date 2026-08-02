class AtbashCipher {
  List<String> alphabet= [ 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l','m',
    'n', 'o', 'p', 'q', 'r', 's','t', 'u', 'v', 'w', 'x', 'y', 'z'];

  String encode(String word){
    String result="";
    word=word.toLowerCase();
    for (int i = 0; i < word.length; i++) {
      int index= alphabet.indexOf(word[i]);
      if(index != -1) {
        result += alphabet[alphabet.length - 1 - index];
      }
      else if (int.tryParse(word[i]) != null) {
        result += word[i];}
    }
    String finalResult='';
    for(int i=0; i< result.length;i++){
      finalResult += result[i];
      if((i+1)%5==0 && i!= result.length-1){
        finalResult+=" ";
      }
    }
    return finalResult;
  }

  String decode(String word){
    String result="";
    String allText= word.replaceAll(" ","");
    for(int i=0; i < allText.length ;i++){
      int index= alphabet.indexOf(allText[i]);
      if(index != -1) {
        result += alphabet[alphabet.length - 1 - index];
      }
      else if (int.tryParse(allText[i]) != null) {
        result += allText[i];}
    }
    return result;
  }

}