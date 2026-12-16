package com.example.demo;

/** Minimal module demonstrating how a child opts into Checkstyle + PMD linting. */
public class DemoApplication {
    private final String greeting;

    /** Builds the application for the supplied recipient. */
    public DemoApplication(final String recipient) {
        this.greeting = "Hello, " + recipient + "!";
    }

    /** Returns the prepared greeting. */
    public String getGreeting() {
        return this.greeting;
    }
}
