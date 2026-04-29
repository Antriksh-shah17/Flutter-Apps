import 'dart:io';

void main(){
  print("Enter N1 :");
  int n1=int.parse(stdin.readLineSync()!);

  print("Enter N2 :");
  int n2=int.parse(stdin.readLineSync()!);

  int temp=n1;
  n1=n2;
  n2=temp;

  // n1=n1+n2;//10
  // n2=n2+n1;//30
  // n1=n1-n2;

print("N1 is $n1");
print("N2 is $n2");
}