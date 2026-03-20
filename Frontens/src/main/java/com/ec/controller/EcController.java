package com.ec.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class EcController {

    @RequestMapping("/")
    public String home() {
        return "index";
    }
}