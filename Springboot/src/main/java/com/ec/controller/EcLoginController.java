package com.ec.controller;

import javax.print.attribute.SetOfIntegerSyntax;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.ec.entity.Election_comission;
import com.ec.service.EcService;

@RestController
@RequestMapping("/electioncommission")    
public class EcLoginController {

    @Autowired
    private EcService sc;

    @GetMapping("/login/{username}")
    public Election_comission login(@PathVariable String username) {
        return sc.Login(username);
    }
//    @PostMapping("/register")
//    public String Register(@ModelAttribute Election_comission Ec) {
//        return sc.register(Ec);
//    }
        @PostMapping("/register")
        public String register(@RequestBody Election_comission ec) {

            System.out.println("EMAIL = " + ec.getEmail());
            System.out.println("username "+ ec.getUsername());
            // 🔥 CHECK THIS

            sc.register(ec);
            return "login";
        }
}