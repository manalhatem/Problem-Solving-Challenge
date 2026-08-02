class Etl {

  Map<String,int> transform (Map <String, List<String>> oldMap){
    Map<String,int> returnMap={};

    oldMap.forEach((score,letters){

      for(var let in letters){
        returnMap[let.toLowerCase()]=int.parse(score);
      }
    });
    return returnMap;

  }
}