
class ArmstrongNumbers {

  BigInt power(int base, int exponent) {
    BigInt result = BigInt.one;

    for (int i = 0; i < exponent; i++) {
      result *= BigInt.from(base);
    }

    return result;
  }

  bool isArmstrongNumber(String number){
    bool isArmStrong=false;
    BigInt sum = BigInt.zero;
    for(int i=0; i < number.length;i++){
      sum += power(int.parse(number[i]), number.length);
    }
    sum.toString()==number ? isArmStrong=true:isArmStrong=false;
    return isArmStrong;

  }
}