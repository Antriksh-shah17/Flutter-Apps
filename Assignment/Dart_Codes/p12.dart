import 'dart:io';

void main(){
  print("Enter the number1:");
  int n1=int.parse(stdin.readLineSync()!);

  print("Enter the number2:");
  int n2=int.parse(stdin.readLineSync()!);

  (n1>n2)?print("$n1 is Maximum Number than $n2"):print("$n1 is Minimum Number than $n2");
}