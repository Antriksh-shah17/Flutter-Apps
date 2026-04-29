import 'dart:io';

void main(){
  print("Enter your Name :");
  String name=stdin.readLineSync()!;

  print("Enter your Age :");
  int age=int.parse(stdin.readLineSync()!);

  print("Enter your Dream Company :");
  String dreamCmp=stdin.readLineSync()!;


print("My Name is $name");
print("My Age is $age");
print("My Dream Company is $dreamCmp");
}