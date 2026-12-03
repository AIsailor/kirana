package com.mohit.kirana.controller;

import com.mohit.kirana.model.Cart;
import com.mohit.kirana.model.CartItemView;
import com.mohit.kirana.model.Product;
import com.mohit.kirana.repository.ProductRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Controller
public class CartController {

	private final ProductRepository productRepo;

	public CartController(ProductRepository productRepo) {
		this.productRepo = productRepo;
	}

	private Cart getCart(HttpSession session) {
		Cart cart = (Cart) session.getAttribute("cart");
		if (cart == null) {
			cart = new Cart();
			session.setAttribute("cart", cart);
		}
		return cart;
	}

	@PostMapping("/cart/add")
	public String addToCart(@RequestParam Long productId, @RequestParam int qty, @RequestParam String category,
			HttpSession session, RedirectAttributes redirect) {

		if (qty < 1) {
			qty = 1;
		}

		Product product = productRepo.findById(productId).orElse(null);
		if (product != null) {
			getCart(session).add(productId, qty);
			redirect.addFlashAttribute("message", qty + " x " + product.getName() + " added to cart");
		}
		return "redirect:/products/" + category;
	}

	@GetMapping("/cart")
	public String viewCart(HttpSession session, Model model) {
		Cart cart = getCart(session);

		List<CartItemView> rows = new ArrayList<>();
		double grandTotal = 0;

		for (Map.Entry<Long, Integer> entry : cart.getItems().entrySet()) {
			Product product = productRepo.findById(entry.getKey()).orElse(null);
			if (product != null) {
				CartItemView row = new CartItemView(product, entry.getValue());
				rows.add(row);
				grandTotal += row.getLineTotal();
			}
		}

		model.addAttribute("rows", rows);
		model.addAttribute("grandTotal", grandTotal);
		return "cart";
	}

	@PostMapping("/cart/update")
	public String updateQty(@RequestParam Long productId, @RequestParam int delta, HttpSession session) {
		getCart(session).changeQty(productId, delta);
		return "redirect:/cart";
	}

	@PostMapping("/cart/remove")
	public String remove(@RequestParam Long productId, HttpSession session) {
		getCart(session).remove(productId);
		return "redirect:/cart";
	}
}