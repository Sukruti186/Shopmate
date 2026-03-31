package com.tka.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.tka.dao.ProductDao;
import com.tka.model.Product;

@Service
public class ProductService {

	
	ProductDao productdao;
	List<Product> cartProducts=new ArrayList<>();
	
	 public ProductService(ProductDao productdao) {
	        this.productdao = productdao;
	    }
	
	public List<Product> getAllProducts() {
		return productdao.findAll();
	}
	
	public Product getProductById(int pid) {
		return productdao.findById(pid).orElse(null);
	}

	public Product addToCart(int pid) {
	    Product p = productdao.findById(pid).orElse(null);

	    if (p != null) {
	        cartProducts.add(p);
	    } else {
	        System.err.println("Invalid product ID: " + pid);
	    }

	    return p;
	}
	

	public List<Product> getCartProduct() {
		return cartProducts;
	}
	
	public Product addToCartShop(int pid) {
		Product p=productdao.findById(pid).orElse(null);
		cartProducts.clear();
		cartProducts.add(p);
		return p;
	}
	
	public Product removeFromCart(int pid) {
	    Product prod = productdao.findById(pid).orElse(null);

	    if (prod != null) {
	        cartProducts.removeIf(p -> p.getPid() == pid);
	    }

	    return prod;
	}
	
	public double getCartProductTotalAmount() {
		double totalAmount=0;
		for(Product product : cartProducts) {
		    if (product != null) {
		        totalAmount += product.getPrice();
		    }
		}
		return totalAmount;
	}

	

	
	
}
