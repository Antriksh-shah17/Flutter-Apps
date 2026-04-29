import 'dart:io';

void main(){
  print("Enter N1 :");
  int n1=int.parse(stdin.readLineSync()!);

  print("Enter N2 :");
  int n2=int.parse(stdin.readLineSync()!);

print("Sum of two numbers is ${n1+n2}");
}