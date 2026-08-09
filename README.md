# 8086 Number System Converter

A menu-driven **8086 Assembly Language** program for converting numbers between **Decimal, Binary, and Hexadecimal** number systems.

This project was developed using **EMU8086** and demonstrates basic 8086 assembly programming concepts such as registers, procedures, stack operations, arithmetic operations, bit shifting, ASCII conversion, and DOS interrupts.

---

## 📌 Features

* Decimal → Binary conversion
* Decimal → Hexadecimal conversion
* Binary → Decimal conversion
* Hexadecimal → Decimal conversion
* Interactive menu-driven interface
* Decimal input validation
* Binary input validation
* Hexadecimal input validation
* Handles zero input correctly
* Uses reusable procedures for different operations

---

## 🖥️ Menu

```text
NUMBER SYSTEM CONVERSION !!!

1. Decimal to Binary
2. Decimal to Hexadecimal
3. Binary to Decimal
4. Hexadecimal to Decimal
5. Exit

Choose Option:
```

---

## 🔢 Supported Input

| Conversion            | Input                        |
| --------------------- | ---------------------------- |
| Decimal → Binary      | 0–255                        |
| Decimal → Hexadecimal | 0–255                        |
| Binary → Decimal      | Maximum 8 bits               |
| Hexadecimal → Decimal | Exactly 2 hexadecimal digits |

---

## 💻 Technologies Used

* **8086 Assembly Language**
* **EMU8086**
* **DOS Interrupt 21H**

---

## 🧠 Concepts Used

This project demonstrates several important 8086 Assembly concepts:

* Registers (`AX`, `BX`, `CX`, `DX`)
* Memory variables
* Procedures and subroutines
* `CALL` and `RET`
* Arithmetic operations
* Division using `DIV`
* Multiplication using `MUL`
* Bit shifting using `SHL`
* Stack operations using `PUSH` and `POP`
* ASCII to numeric conversion
* Numeric to ASCII conversion
* Keyboard input
* Screen output
* DOS interrupts using `INT 21H`
* Input validation
* Conditional jumps
* Loops

---

## 🔄 Conversion Logic

### Decimal → Binary

The decimal number is repeatedly divided by `2`.

The remainders are stored on the stack and then printed in reverse order.

Example:

```text
25 ÷ 2 = 12 remainder 1
12 ÷ 2 = 6  remainder 0
6  ÷ 2 = 3  remainder 0
3  ÷ 2 = 1  remainder 1
1  ÷ 2 = 0  remainder 1

Result = 11001
```

---

### Decimal → Hexadecimal

The decimal number is repeatedly divided by `16`.

The remainders are converted into hexadecimal digits.

Example:

```text
255 ÷ 16 = 15 remainder 15
15  ÷ 16 = 0  remainder 15

15 = F

Result = FF
```

---

### Binary → Decimal

The program processes each binary digit from left to right.

For every bit:

```text
Current Value = Current Value × 2 + Bit
```

Example:

```text
101101

0 × 2 + 1 = 1
1 × 2 + 0 = 2
2 × 2 + 1 = 5
5 × 2 + 1 = 11
11 × 2 + 0 = 22
22 × 2 + 1 = 45

Result = 45
```

The multiplication by `2` is implemented using:

```asm
SHL BX,1
```

---

### Hexadecimal → Decimal

Each hexadecimal digit is processed using:

```text
Current Value = Current Value × 16 + Digit
```

Example:

```text
2A

0 × 16 + 2  = 2
2 × 16 + 10 = 42

Result = 42
```

The multiplication by `16` is implemented using:

```asm
SHL BX,4
```

---

## 📂 Project Structure

```text
8086-number-system-converter/
│
├── NumberSystemConverter.asm
└── README.md
```

---

## ▶️ How to Run

### Using EMU8086

1. Install and open **EMU8086**.
2. Open `NumberSystemConverter.asm`.
3. Compile the program.
4. Run the program.
5. Select a conversion option from the menu.
6. Enter the required number.
7. View the conversion result.

---

## 🧪 Example Outputs

### Decimal → Binary

```text
Enter Decimal Number (0-255): 25
Result = 11001
```

### Decimal → Hexadecimal

```text
Enter Decimal Number (0-255): 255
Result = FF
```

### Binary → Decimal

```text
Enter Binary Number (maximum 8 bits): 101101
Result = 45
```

### Hexadecimal → Decimal

```text
Enter Hex Number (2 digits): 2A
Result = 42
```

---

## ⚠️ Input Rules

### Decimal

Only values from:

```text
0 – 255
```

are accepted.

### Binary

Only `0` and `1` are accepted, with a maximum of **8 bits**.

Example:

```text
10110101
```

### Hexadecimal

Exactly **2 hexadecimal digits** should be entered.

Valid examples:

```text
00
05
2A
FF
a5
```

Both uppercase and lowercase hexadecimal letters are supported.

---

## 📚 Educational Purpose

This project was created for learning and practicing **8086 Assembly Language programming** and understanding how number-system conversions can be implemented at the low level.

It is suitable for academic/laboratory practice involving:

* Computer Organization
* Microprocessor and Microcontroller
* Assembly Language
* 8086 Programming

---

## 👨‍💻 Author

**Shuvo Biswas**

Computer Science & Engineering Student

---

## 📄 License

This project is intended for **educational and academic purposes**.
