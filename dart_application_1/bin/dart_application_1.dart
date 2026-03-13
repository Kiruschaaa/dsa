void formatName({required String name, required String surname, String? middleName}) {
  if (middleName == null) {
    print('$surname, $name');
  } else {
    print('$surname, $name, $middleName');
  }
}

double? calc({required double num1, required double num2, String? operation}){
  switch(operation){
    case'+':
      return num1+num2;
    case'-':
      return num1-num2;
    case'*':
      return num1*num2;
    case'/':
    if(num2==0){
      return null;
    }else{
      return num1/num2;
    }
    default:
      return null;
  }
}

void countSigns(List<int> list){
  int positive = 0;
  int negative = 0;
  int nullnum = 0;
  for (var element in list) {
    if(element > 0){
      positive++;
    }else if(element<0){
      negative++;
    }else{
      nullnum++;
    }
  }
  print('Положительные: $positive; Отрицательные: $negative; Нулевые: $nullnum');

}

List<double> transformList(List<double> list1, double Function(double) transformNum){
  List<double> result = [];
  for (var element in list1) {
    result.add(transformNum(element));
  }
  return result;
}

double transformNum(double num){
  return num*3;
}


void main() {
  formatName(name: "sds", surname: "asdsad",);

  print(calc(num1: 30, num2: 3, operation: "+"));

  countSigns([1,4,12,4,1,4,1,-2,-1,0]);

  List<double> result = transformList([3, 1, 2], transformNum);
  print(result);
}
