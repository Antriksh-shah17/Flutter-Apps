import 'dart:io';

void main(){
  print("Enter Principal Amount :");
  int P=int.parse(stdin.readLineSync()!);

  print("Enter rate of interest(%) :");
  int R=int.parse(stdin.readLineSync()!);

   print("Enter time (in years) :");
  int T=int.parse(stdin.readLineSync()!);

print("Simple Interest is ${(P*R*T)/100}");
}