package demo;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class GreetingTest {
    @Test
    void greets() {
        assertEquals("Hello, Jenkins!", Greeting.greet("Jenkins"));
    }

    @Test
    void buildsRunOnJdk17() {
        assertEquals(17, Runtime.version().feature());
    }
}
