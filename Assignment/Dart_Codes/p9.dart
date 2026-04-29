import 'dart:io';

void main(){
  print("Enter Radius :");
    int R=int.parse(stdin.readLineSync()!);

   double pi=3.14;

print("Area of circle is ${pi*R*R}");
}