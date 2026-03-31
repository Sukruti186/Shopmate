package com.tka.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Customer;
import com.tka.service.CustomerService;

@Controller
public class CustomerController {

	@Autowired
	CustomerService customerservice;

	@PostMapping("/verify-login")
	public String verifyLoginCred(String username, String password) {
		Customer customer = customerservice.verifyLoginCred(username, password);
		if (customer != null) {
			return "redirect:/home";
		}
		return "redirect:/login";
	}

	@PostMapping("/registerCustomer")
	public String addCustomer(@ModelAttribute Customer customer) {

		System.err.println("customer:" + customer);
//		 boolean isAdded=customerservice.addCustomer(customer);
		if (customerservice.addCustomer(customer)) {
			return "redirect:/login";

		}

		return "register";
	}

	@GetMapping("/profile")
	public String getProfilePage(Model model) {

		int id = 1; // example customer id

		Customer customer = customerservice.getCustomerById(id);

		model.addAttribute("customer", customer);

		return "profile";
	}
	
	// Update Profile
    @PostMapping("/profile")
    public String updateProfile(Customer customer) {

        customerservice.updateCustomer(customer);

        return "redirect:/profile";
    }


    // Delete Account
    @PostMapping("/deleteCustomer")
    public String deleteCustomer(@RequestParam int id) {

        customerservice.deleteCustomer(id);

        return "redirect:/login";
    }
    
}
