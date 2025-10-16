// File: src/main/java/com/example/calc/Calculator.java
package com.example.calc;

public class calc {
    public double add(double a, double b) {
        return a + b;
    }

    public double subtract(double a, double b) {
        return a - b;
    }

    public double multiply(double a, double b) {
        return a * b;
    }

    public double divide(double a, double b) {
        if (b == 0) {
            System.out.println("Warning: division by zero");
            return Double.NaN;
        }
        return a / b;
    }
}