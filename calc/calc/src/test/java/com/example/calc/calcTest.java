// File: src/test/java/com/example/calc/calcTest.java
    package com.example.calc;

    import org.junit.jupiter.api.Test;

    import static org.junit.jupiter.api.Assertions.*;

    class calcTest {

        private final calc calc = new calc();

        @Test
        void add() {
            assertEquals(7.0, calc.add(3.0, 4.0), 1e-9);
        }

        @Test
        void subtract() {
            assertEquals(-1.0, calc.subtract(3.0, 4.0), 1e-9);
        }

        @Test
        void multiply() {
            assertEquals(12.0, calc.multiply(3.0, 4.0), 1e-9);
        }

        @Test
        void divide() {
            assertEquals(3.0, calc.divide(12.0, 4.0), 1e-9);
        }
    }