# 🧮 String Calculator (Ruby + Minitest)

A simple **String Calculator** built using **Ruby** and **Test-Driven Development (TDD)** principles.

It takes a string of numbers separated by delimiters (`,` or `\n` by default) and returns their sum.  
Supports custom delimiters and raises an error for negative numbers.

---

## 📁 Project Structure

```
.
├── string_calculator.rb
├── services/number_string_parser.rb
├── test/
│   ├── string_calculator_test.rb
│   └── number_string_parser_test.rb
└── README.md
```

---

## ⚙️ Features

- ✅ Handles default delimiters: `,` and `\n`
- ✅ Supports custom delimiters using `//<delimiter>\n`  
  Example: `//;\n1;2;3` → `6`
- ✅ Supports multi-character delimiters:  
  `//[***]\n1***2***3` → `6`
- ✅ Supports multiple delimiters:  
  `//[*][%]\n1*2%3` → `6`
- ✅ Raises `ArgumentError` for negative numbers  
  `"negative numbers not allowed -2,-4"`
- ✅ Returns `0` for empty input
- ✅ Fully covered with **Minitest**

---

## 🚀 Setup & Run

### 1️⃣ Check Ruby version
```bash
ruby -v
# Ruby 2.7+ recommended
```

### 2️⃣ Run tests
Using directly with Ruby:
```bash
ruby -Itest -e 'Dir["test/**/*.rb"].each { |f| require_relative f }'
```

Expected output:
```
Run options: --seed 38879

# Running:

...........

Finished in 0.000502s, 21912.3565 runs/s, 23904.3889 assertions/s.
11 runs, 12 assertions, 0 failures, 0 errors, 0 skips
```

---

## 💡 Try in IRB

You can load and test the calculator manually:

```bash
irb
```

Then inside IRB:

```ruby
load 'string_calculator.rb'
calc = StringCalculator.new

calc.add("1,2,3")           # => 6
calc.add("1\n2,3")          # => 6
calc.add("//;\n1;2;3")      # => 6
calc.add("//[***]\n1***2***3")  # => 6
calc.add("1,-2,3,-4")       # => ArgumentError: negative numbers not allowed -2,-4
```

---

## 🧠 Design Overview

### `NumberStringParser`
- Extracts custom delimiters if present
- Handles single, multi-character, and multiple delimiters
- Returns a safe regex for splitting number strings

### `StringCalculator`
- Uses `NumberStringParser` to parse input
- Converts parts to integers and sums them
- Raises an error for negative numbers

Follows the **Single Responsibility Principle (SRP)** for clear separation of logic and testability.

---

## 🧪 TDD Workflow

1. 🟥 Write a failing test  
2. 🟩 Implement the minimum code to make it pass  
3. 🟦 Refactor and improve structure  
4. ✅ Repeat for each feature


## 🧰 Development Notes

- **Language:** Ruby  
- **Test Framework:** Minitest  

---

## 👨‍💻 Author

**MayankS**  
📧 [mayanksaraf04@gmail.com](mailto:mayanksaraf04@gmail.com)  
_Built as part of a Ruby TDD coding challenge._

---

## 🏁 Quick Commands

```bash
# Run all tests
ruby -Itest -e 'Dir["test/**/*.rb"].each { |f| require_relative f }'

# Try in IRB
irb
load 'string_calculator.rb'
calc = StringCalculator.new
calc.add("1,2,3")
```
