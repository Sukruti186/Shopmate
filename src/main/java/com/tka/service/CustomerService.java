package com.tka.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.dao.CustomerDao;
import com.tka.model.Customer;

@Service
public class CustomerService {

	@Autowired
	CustomerDao customerdao;
	 
	public boolean addCustomer(Customer customer) {
		Customer addCustomer=customerdao.save(customer);
		
		//
		System.out.println("Service>add() success"+addCustomer);
		return true;
	}

	public Customer verifyLoginCred(String username, String password) {
		Customer customer=customerdao.findByUsernameAndPassword(username,password);
		System.out.println("Username: " + username);
		System.out.println("Password: " + password);
		System.out.println("Customer from DB: " + customer);
		if(customer!=null) {
			System.out.println("Login Success...");
			return customer;
		}
		System.out.println("Invalid credentials...");
		return null;
	}

	public Customer getCustomerById(int id) {
		return customerdao.findById(id).orElse(null);
	}

	public void updateCustomer(Customer customer) {
		customerdao.save(customer);
		
	}

	public void deleteCustomer(int id) {
		customerdao.deleteById(id);
		
	}

}
