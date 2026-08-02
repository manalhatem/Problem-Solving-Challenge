class HighScores {
  // Put your code here
 final List<int> scores;
  HighScores(this.scores);

  int latest(){
    return scores.last;
  }
  int personalBest(){
    List<int> sortList= List.from(scores);
    sortList.sort((a, b) => b.compareTo(a));
    return sortList[0];
  }
 List<int> personalTopThree(){
   List<int> sortList= List.from(scores);
   sortList.sort((a, b) => b.compareTo(a));
   List<int> returnList=[];
   for(int i=0;i < sortList.length && i < 3;i++){
     returnList.add(sortList[i]);

   }
    return  returnList;
 }
}