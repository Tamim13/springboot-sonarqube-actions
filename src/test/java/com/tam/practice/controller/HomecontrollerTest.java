package com.tam.practice.controller;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class HomecontrollerTest {

    @Test
    void shouldReturnLiveMessage() {
        Homecontroller controller = new Homecontroller();
        assertEquals("hi this tamim - version 2 is live!", controller.HelloController());
    }
}