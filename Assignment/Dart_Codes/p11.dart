import 'dart:io';

void main(){
  print("Enter the number:");
  int n=int.parse(stdin.readLineSync()!);

  (n>0)?print("$n is Positive Number"):print("$n is Negative Number");
}