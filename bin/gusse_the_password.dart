
import 'dart:io';
import 'dart:math';

void main() {
  final rand = Random();

  // توليد الأرقام السرية
  int num1 = 60 + rand.nextInt(21);   // 60 - 80
  int num2 = 10 + rand.nextInt(11);   // 10 - 20
  int num3 = 30 + rand.nextInt(16);   // 30 - 45
  int num4 = 1 + rand.nextInt(9);     // 1 - 9
  int num5 = 100 + rand.nextInt(51);  // 100 - 150

  List<int> password = [num1, num2, num3, num4, num5];

  print("🔐 Guess the 5 numbers (one guess per position).");
  print("1st number: 60 - 80");
  print("2nd number: 10 - 20");
  print("3rd number: 30 - 45");
  print("4th number: 1 - 9");
  print("5th number: 100 - 150\n");

  List<int> guesses = [];

  for (int i = 0; i < 5; i++) {
    stdout.write("Enter your guess for number ${i + 1}: ");
    int guess = int.parse(stdin.readLineSync()!);
    guesses.add(guess);

    if (guess == password[i]) {
      print("✅ Correct!\n");
    } else if (guess > password[i]) {
      print("⬇️ Your guess is bigger than the correct number.\n");
    } else {
      print("⬆️ Your guess is smaller than the correct number.\n");
    }
  }

  // النتيجة
  print("=== Result ===");
  print("Your guesses: $guesses");
  print("Password: $password");
}
