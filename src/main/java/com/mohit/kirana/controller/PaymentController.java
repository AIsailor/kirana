package com.mohit.kirana.controller;

import com.mohit.kirana.model.Cart;
import com.mohit.kirana.model.CartItemView;
import com.mohit.kirana.model.Order;
import com.mohit.kirana.model.OrderItem;
import com.mohit.kirana.model.Product;
import com.mohit.kirana.model.User;
import com.mohit.kirana.repository.OrderRepository;
import com.mohit.kirana.repository.ProductRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Controller
public class PaymentController {

    private final ProductRepository productRepo;
    private final OrderRepository orderRepo;

    public PaymentController(ProductRepository productRepo, OrderRepository orderRepo) {
        this.productRepo = productRepo;
        this.orderRepo = orderRepo;
    }

    @GetMapping("/payment")
    public String paymentPage(HttpSession session, Model model) {
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null || cart.getItems().isEmpty()) {
            return "redirect:/cart";
        }

        List<CartItemView> rows = new ArrayList<>();
        double grandTotal = 0;

        for (Map.Entry<Long, Integer> e : cart.getItems().entrySet()) {
            Product p = productRepo.findById(e.getKey()).orElse(null);
            if (p != null) {
                CartItemView row = new CartItemView(p, e.getValue());
                rows.add(row);
                grandTotal += row.getLineTotal();
            }
        }

        model.addAttribute("rows", rows);
        model.addAttribute("grandTotal", grandTotal);
        return "payment";
    }

    @PostMapping("/payment/confirm")
    public String confirm(@RequestParam String method, HttpSession session) {
        Cart cart = (Cart) session.getAttribute("cart");
        User user = (User) session.getAttribute("user");

        if (cart == null || cart.getItems().isEmpty()) {
            return "redirect:/cart";
        }

        Order order = new Order();
        order.setUser(user);
        order.setOrderDate(LocalDateTime.now());
        order.setStatus("BOOKED");
        order.setPaymentMethod(method);

        double total = 0;
        for (Map.Entry<Long, Integer> e : cart.getItems().entrySet()) {
            Product p = productRepo.findById(e.getKey()).orElse(null);
            if (p != null) {
                order.addItem(new OrderItem(p.getName(), p.getPrice(), e.getValue()));
                total += p.getPrice() * e.getValue();
            }
        }
        order.setTotalAmount(total);

        Order saved = orderRepo.save(order);

        cart.clear();   // empty the cart after booking
        return "redirect:/order/success/" + saved.getId();
    }

    @GetMapping("/order/success/{id}")
    public String success(@PathVariable Long id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        Order order = orderRepo.findById(id).orElse(null);

        // only the owner can see this order
        if (order == null || user == null || !order.getUser().getId().equals(user.getId())) {
            return "redirect:/home";
        }

        model.addAttribute("order", order);
        return "success";
    }
    
    @GetMapping("/order/history")
    public String history(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        model.addAttribute("orders", orderRepo.findByUserOrderByOrderDateDesc(user));
        return "orders";
    }
}
