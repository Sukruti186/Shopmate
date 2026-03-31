package com.tka.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.tka.model.Product;
import com.tka.service.ProductService;
import org.springframework.ui.Model;

@Controller
public class ProductController {
	
	@Autowired
	ProductService productservice;
	
	@GetMapping("/products")
	public String getAllProducts(Model model) {
		List<Product>products=productservice.getAllProducts();
		model.addAttribute("products",products);
		return "products";
	}
	
	@GetMapping("/shop")
	public String getShopPage(Model model) {
		List<Product>products=productservice.getAllProducts();
		model.addAttribute("products",products);
		return "shop";
	}
	
	@GetMapping("/add-to-cart/{pid}")
	public String addtoCart(@PathVariable int pid, Model model) {
	    Product p = productservice.addToCart(pid);

	    if (p != null) {
	        model.addAttribute("msg", p.getPname() + " added successfully!!");
	    } else {
	        model.addAttribute("msg", "Product not found!");
	    }

	    return "redirect:/shop";
	}
	@GetMapping("/cart")
	public String getCartPage(Model model) {
		List<Product>cartProducts=productservice.getCartProduct();
		model.addAttribute("cartProducts",cartProducts);
		System.err.println("cart size : "+cartProducts.size());
		double totalAmount=productservice.getCartProductTotalAmount();
		model.addAttribute("totalAmount", totalAmount);
		return "cart";
	}
	
	@GetMapping("/remove-cart/{pid}")
	public String removeFromCart(@PathVariable int pid, Model model) {
	    Product p = productservice.removeFromCart(pid);

	    if (p != null) {
	        model.addAttribute("msg", p.getPname() + " removed from cart successfully !!");
	    } else {
	        model.addAttribute("msg", "Product not found!");
	    }

	    return "redirect:/cart";
	}
	
	@GetMapping("/shop-now/{pid}")
	public String shopNow(@PathVariable int pid,Model model) {
		Product p =productservice.addToCartShop(pid);
		model.addAttribute("msg",p.getPname()+" added to shop successfully!!");
		
		List<Product>cartProducts=productservice.getCartProduct();
		model.addAttribute("cartProducts",cartProducts);
		return "cart";
	}
	
	@GetMapping("/pay")
	public String payNow(Model model) {

	    List<Product> billProducts = productservice.getCartProduct();
	    model.addAttribute("billProducts", billProducts); // ✅ FIX

	    double totalAmount = productservice.getCartProductTotalAmount();
	    model.addAttribute("totalAmount", totalAmount);

	    return "shop";
	}
	
	@GetMapping("/bill")
	public String getBill(Model model) {
	    List<Product> billProducts = productservice.getCartProduct();
	    model.addAttribute("billProducts", billProducts); // ✅ FIX

	    double totalAmount = productservice.getCartProductTotalAmount();
	    model.addAttribute("totalAmount", totalAmount);

	    return "bill";
	}
	
	
	
	
	
}
