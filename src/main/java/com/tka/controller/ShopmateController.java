package com.tka.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

 @Controller
public class ShopmateController {
	 
	@GetMapping("/")
	public String getIndexPage() {
		return  "index";
	}
	@GetMapping("/login")
	public String getLoginPage() {
		return  "login";
	}
	
	@GetMapping("/register")
	public String getRegisterPage() {
		return  "register";
	}
	
	@GetMapping("/home")
	public String getHomePage() {
		return  "home";
	}	

	
	@GetMapping("/logout")
	public String getLogOutPage() {
		return  "index";
	}
}

