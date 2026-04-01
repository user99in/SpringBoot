package com.example.demo.controller;

import com.example.demo.dao.ProductDAO;
import com.example.demo.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class ProductController {

    @Autowired
    private ProductDAO productDAO;

    // Show all products
    @GetMapping("/products")
    public String listProducts(Model model) {
        List<Product> products = productDAO.getAllProducts();
        model.addAttribute("products", products);
        return "products";  // loads /WEB-INF/views/products.jsp
    }

    // Show single product detail
    @GetMapping("/product/{id}")
    public String productDetail(@PathVariable int id, Model model) {
        Product product = productDAO.getProductById(id);
        model.addAttribute("product", product);
        return "product-detail";
    }

    // Search products
    @GetMapping("/search")
    public String search(@RequestParam String keyword, Model model) {
        List<Product> products = productDAO.searchProducts(keyword);
        model.addAttribute("products", products);
        model.addAttribute("keyword", keyword);
        return "products";
    }
}
