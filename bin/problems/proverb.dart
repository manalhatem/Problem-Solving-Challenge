class Proverb {
  // Put your code here
  String recite(List<String> words){
    List<String> result=[];
    if(words.length==1){
      result.add("And all for the want of a ${words[0]}.");
    }
    for(int i=0; i<words.length-1; i++){
      result.add("For want of a ${words[i]} the ${words[i+1]} was lost.");
      if(i==words.length-2){
        result.add("And all for the want of a ${words[0]}.");
      }
    }
    return result.join('\n');
  }
}