package com.mohit.kirana.controller;

import com.mohit.kirana.model.Cart;
import com.mohit.kirana.repository.ProductRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.util.List;

@Controller
public class ProductController {

    private static final List<String> CATEGORIES =
            List.of("DAIRY", "VEGETABLES", "MEAT", "GROCERY");

    private final ProductRepository productRepo;

    public ProductController(ProductRepository productRepo) {
        this.productRepo = productRepo;
    }

    @GetMapping("/products/{category}")
    public String products(@PathVariable String category,
                           HttpSession session,
                           Model model) {

        String cat = category.toUpperCase();
        if (!CATEGORIES.contains(cat)) {
            return "redirect:/home";
        }

        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        model.addAttribute("products", productRepo.findByCategory(cat));
        model.addAttribute("category", cat);
        model.addAttribute("cartItems", cart.getItems());
        return "products";
    }
}