obj Calculator {
    def add(a: int, b: int) {
        return a + b;
    }
    def subtract(a: int, b: int) {
        return a - b;
    }
    def multiply(a: int, b: int) {
        return a * b;
    }
    def divide(a: int, b: int) {
        if (b != 0) {
            return a / b;
        } else {
            print("Error: Division by zero");
            return 0.0;
        }
    }
}

with entry {
    calc = Calculator();
    print("Add: " + str(calc.add(5, 3)));
    print("Subtract: " + str(calc.subtract(10, 4)));
    print("Multiply: " + str(calc.multiply(2, 6)));
    print("Divide: " + str(calc.divide(8, 2)));
}