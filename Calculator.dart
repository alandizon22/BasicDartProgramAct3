import 'dart:io';

void main() {
  print('Simple Dart Calculator'); // Display the title of the calculator
  print('------------------------'); 

  while (true) { // Start an infinite loop to allow multiple calculations
    stdout.write('\nEnter first number: '); // Ask the user to input the first number
    String? input1 = stdin.readLineSync(); 
    double? num1 = double.tryParse(input1 ?? ''); 
    if (num1 == null) { // If the input is not a valid number
      print('Invalid input for the first number.'); // Print an error message
      continue; 
    }

    stdout.write('Enter an operator (+, -, *, /): '); // Ask the user to input an operator
    String? operator = stdin.readLineSync(); 
    if (operator == null || !['+', '-', '*', '/'].contains(operator)) { 
      print('Invalid operator.'); // Print an error message
      continue; // Restart the loop and ask for a valid operator
    }

    stdout.write('Enter second number: '); // Ask the user to input the second number
    String? input2 = stdin.readLineSync(); // Read the user's input for the second number
    double? num2 = double.tryParse(input2 ?? ''); 
    if (num2 == null) { // If the second number is invalid
      print('Invalid input for the second number.'); // Print an error message
      continue; // Restart the loop and ask for the second number again
    }

    double result; // Declare a variable to store the result of the operation

    // Perform the calculation based on the operator
    switch (operator) {
      case '+':
        result = num1 + num2; // Perform addition if the operator is '+'
        break;
      case '-':
        result = num1 - num2; // Perform subtraction if the operator is '-'
        break;
      case '*':
        result = num1 * num2; // Perform multiplication if the operator is '*'
        break;
      case '/':
        if (num2 == 0) { 
          print('Error: Division by zero is not allowed.'); // Print an error message
          continue; 
        }
        result = num1 / num2; 
        break;
      default:
        print('Unknown error.'); 
        continue; // Restart the loop
    }

    print('Result: $num1 $operator $num2 = $result'); // Display the result of the calculation

    stdout.write('\nTry another Calculation? (y/n): '); // Ask the user if they want to perform another calculation
    String? choice = stdin.readLineSync(); // Read the user's response
    if (choice == null || choice.toLowerCase() != 'y') { // If the user does not enter 'y'
      print('Thank you for trying this app!'); // Display a message
      break; // Exit the loop and end the program
    }
  }
}
