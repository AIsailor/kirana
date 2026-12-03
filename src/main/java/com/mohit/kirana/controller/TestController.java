package com.mohit.kirana.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class TestController {

    @GetMapping("/test")
    public String test() {
        return "test";   // maps to /WEB-INF/jsp/test.jsp
    }
}
