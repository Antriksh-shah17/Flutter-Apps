import 'dart:io';

void main(){
  print("Enter the number:");
  int n=int.parse(stdin.readLineSync()!);

  (n%2==0)?print("$n is Even Number"):print("$n is Odd Number");
}