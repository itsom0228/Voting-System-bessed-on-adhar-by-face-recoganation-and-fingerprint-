package com.ec.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ec.entity.Election_comission;
import com.ec.service.Ecservice;

@Controller
public class EcController {
	
	@Autowired
	private Ecservice service;
    @RequestMapping("/")
    public String home() {
        return "index";
    }
    @RequestMapping("/login")
    public String Login(@RequestParam String username,@RequestParam String password) {
    	boolean a= service.login(username,password);
    	 if(a) {
    		 return "dashbord";
    	 }else {
    		 return "index";
    	 }
    }
    @RequestMapping("/registerpage")
    public String Register_jsp() {
    	return "Register";
    }
    
    @RequestMapping("/register")
    public String Register(@ModelAttribute Election_comission ec)
    {
     	boolean a=service.register(ec);
     	if(a) {
     		return "index";
     	}else {
     		return "error";
     	}
    }
}