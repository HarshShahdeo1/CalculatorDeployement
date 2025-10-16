// File: src/main/java/com/example/calc/Main.java
package com.example.calc;

public class main {
    public static void main(String[] args) {
        calc calc = new calc();

        double a = 12;
        double b = 4;

        System.out.println("add: " + a + " + " + b + " = " + calc.add(a, b));
        System.out.println("subtract: " + a + " - " + b + " = " + calc.subtract(a, b));
        System.out.println("multiply: " + a + " * " + b + " = " + calc.multiply(a, b));
        System.out.println("divide: " + a + " / " + b + " = " + calc.divide(a, b));

        // example division by zero
        System.out.println("divide by zero: " + a + " / 0 = " + calc.divide(a, 0));
    }
}