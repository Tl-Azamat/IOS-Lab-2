import UIKit

//problem 1
for number in 1...100 {
    if number % 3 == 0 && number % 5 == 0 {
        print("FizzBuzz")
    } else if number % 3 == 0 {
        print("Fizz")
    } else if number % 5 == 0 {
        print("Buzz")
    } else {
        print(number)
    }
}

//problem2
func isPrime(_ number: Int) -> Bool {
    if number < 2 {
        return false
    }
    for i in 2...Int(sqrt(Double(number))) {
        if number % i == 0 {
            return false
        }
    }
    return true
}

print("Prime numbers from 1 to 100:")
for n in 1...100 {
    if isPrime(n) {
        print(n)
    }
}


//problem3
func celsiusToFahrenheit(_ c: Double) -> Double {
    return (c * 9/5) + 32
}

func celsiusToKelvin(_ c: Double) -> Double {
    return c + 273.15
}

func fahrenheitToCelsius(_ f: Double) -> Double {
    return (f - 32) * 5/9
}

func fahrenheitToKelvin(_ f: Double) -> Double {
    return (f - 32) * 5/9 + 273.15
}

func kelvinToCelsius(_ k: Double) -> Double {
    return k - 273.15
}

func kelvinToFahrenheit(_ k: Double) -> Double {
    return (k - 273.15) * 9/5 + 32
}

// Основная программа
print("Введите температуру:")
if let input = readLine(), let value = Double(input) {
    print("Укажите единицу измерения (C, F, K):")
    if let unit = readLine()?.uppercased() {
        switch unit {
        case "C":
            print("\(value)°C = \(celsiusToFahrenheit(value))°F = \(celsiusToKelvin(value))K")
        case "F":
            print("\(value)°F = \(fahrenheitToCelsius(value))°C = \(fahrenheitToKelvin(value))K")
        case "K":
            print("\(value)K = \(kelvinToCelsius(value))°C = \(kelvinToFahrenheit(value))°F")
        default:
            print("Ошибка: некорректная единица измерения.")
        }
    }
} else {
    print("Ошибка: введите число.")
}


//problem4
var shoppingList: [String] = []
var isRunning = true

func showMenu() {
    print("""
    
    === Menu ===
    1. Add an item
    2. Remove an item
    3. Show shopping list
    4. Exit
    Choose an option (1-4):
    """)
}

while isRunning {
    showMenu()
    
    if let choice = readLine() {
        switch choice {
        case "1":
            print("Enter the item to add:")
            if let item = readLine(), !item.isEmpty {
                shoppingList.append(item)
                print("'\(item)' has been added to the list.")
            } else {
                print("Error: please enter a valid item.")
            }
            
        case "2":
            print("Enter the item to remove:")
            if let item = readLine(), let index = shoppingList.firstIndex(of: item) {
                shoppingList.remove(at: index)
                print("'\(item)' has been removed from the list.")
            } else {
                print("Error: item not found in the list.")
            }
            
        case "3":
            if shoppingList.isEmpty {
                print("Your shopping list is empty.")
            } else {
                print("Current shopping list:")
                for (index, item) in shoppingList.enumerated() {
                    print("\(index + 1). \(item)")
                }
            }
            
        case "4":
            print("Exiting the program. Goodbye!")
            isRunning = false
            
        default:
            print("Error: please choose a number between 1 and 4.")
        }
    }
}

//problem5
print("Enter a sentence:")

if let input = readLine() {
    let lowercased = input.lowercased()
    let cleaned = lowercased.components(separatedBy: CharacterSet.punctuationCharacters).joined()
    let words = cleaned.split(separator: " ").map { String($0) }
    var wordFrequency: [String: Int] = [:]
    
    for word in words {
        wordFrequency[word, default: 0] += 1
    }
    
    print("\nWord frequencies:")
    for (word, count) in wordFrequency {
        print("\(word): \(count)")
    }
} else {
    print("Error: no input received.")
}

//problem6
func fibonacci(_ n: Int) -> [Int] {
    if n <= 0 {
        return []
    } else if n == 1 {
        return [0]
    } else if n == 2 {
        return [0, 1]
    }
    
    var sequence = [0, 1]
    for _ in 2..<n {
        let next = sequence[sequence.count - 1] + sequence[sequence.count - 2]
        sequence.append(next)
    }
    return sequence
}

print("Enter how many Fibonacci numbers you want:")
if let input = readLine(), let n = Int(input) {
    let result = fibonacci(n)
    print("First \(n) Fibonacci numbers: \(result)")
} else {
    print("Error: please enter a valid integer.")
}

//problem7
let students: [String: Int] = [
    "Aza": 85,
    "Ali": 72,
    "Nurilk": 90,
    "Diana": 65,
    "Askar": 78
]

let totalScore = students.values.reduce(0, +)
let average = Double(totalScore) / Double(students.count)

if let highest = students.max(by: { $0.value < $1.value }),
   let lowest = students.min(by: { $0.value < $1.value }) {
    
    print("📊 Grade Report")
    print("Average score: \(String(format: "%.2f", average))")
    print("Highest score: \(highest.key) with \(highest.value)")
    print("Lowest score: \(lowest.key) with \(lowest.value)\n")
    
    // Display each student’s result
    for (name, score) in students {
        if Double(score) >= average {
            print("\(name): \(score) above or equal to average")
        } else {
            print("\(name): \(score) below average")
        }
    }
}

//problem8
func isPalindrome(_ text: String) -> Bool {
    let cleaned = text.lowercased().filter { char in
        char.isLetter || char.isNumber
    }
    return cleaned == String(cleaned.reversed())
}

// Example usage
print("Enter a word or sentence to check:")
if let input = readLine() {
    if isPalindrome(input) {
        print(" '\(input)' is a palindrome.")
    } else {
        print(" '\(input)' is not a palindrome.")
    }
}

//problem9

func add(_ a: Double, _ b: Double) -> Double {
    return a + b
}

func subtract(_ a: Double, _ b: Double) -> Double {
    return a - b
}

func multiply(_ a: Double, _ b: Double) -> Double {
    return a * b
}

func divide(_ a: Double, _ b: Double) -> Double? {
    if b == 0 {
        return nil
    }
    return a / b
}

var isCalcRunning = true

while isCalcRunning {
    print("\nEnter first number:")
    guard let input1 = readLine(), let num1 = Double(input1) else {
        print("Error: invalid number.")
        continue
    }
    
    print("Enter second number:")
    guard let input2 = readLine(), let num2 = Double(input2) else {
        print("Error: invalid number.")
        continue
    }
    
    print("Choose operation (+, -, *, /):")
    if let op = readLine() {
        var result: Double?
        
        switch op {
        case "+":
            result = add(num1, num2)
        case "-":
            result = subtract(num1, num2)
        case "*":
            result = multiply(num1, num2)
        case "/":
            if let res = divide(num1, num2) {
                result = res
            } else {
                print("Error: division by zero is not allowed.")
            }
        default:
            print("Error: unknown operation.")
        }
        
        if let res = result {
            print("Result: \(res)")
        }
    }
    
    print("\nDo you want to perform another calculation? (y/n):")
    if let again = readLine(), again.lowercased() != "y" {
        isCalcRunning = false
        print("Exiting calculator. Goodbye!")
    }
}



