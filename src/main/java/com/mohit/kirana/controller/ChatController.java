package com.mohit.kirana.controller;

import com.mohit.kirana.model.Cart;
import com.mohit.kirana.model.Order;
import com.mohit.kirana.model.Product;
import com.mohit.kirana.model.User;
import com.mohit.kirana.repository.OrderRepository;
import com.mohit.kirana.repository.ProductRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@RestController
public class ChatController {

    private final ProductRepository productRepo;
    private final OrderRepository orderRepo;

    public ChatController(ProductRepository productRepo, OrderRepository orderRepo) {
        this.productRepo = productRepo;
        this.orderRepo = orderRepo;
    }

    @PostMapping(value = "/chat/message", produces = "text/plain;charset=UTF-8")
    public String chat(@RequestParam String message, HttpSession session) {

        String msg = message.toLowerCase().trim();
        User user = (User) session.getAttribute("user");

        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        List<Product> all = productRepo.findAll();
        Product product = findProduct(msg, all);

        // 1. Add to cart
        if (has(msg, "add") || has(msg, "buy") || has(msg, "order")
                && product != null && !msg.contains("my order")) {
            if (product == null) {
                return "Which item? Try: add 2 milk";
            }
            int qty = findQty(msg);
            cart.add(product.getId(), qty);
            return "✅ Added " + qty + " x " + product.getName()
                    + " to your cart. You now have " + cart.getTotalCount()
                    + " item(s). Say 'my cart' to see it.";
        }

        // 2. Remove from cart
        if (has(msg, "remove") || has(msg, "delete")) {
            if (product == null) {
                return "Which item should I remove? Try: remove onion";
            }
            cart.remove(product.getId());
            return "🗑️ Removed " + product.getName() + " from your cart.";
        }

        // 3. Show cart
        if (msg.contains("cart") || msg.contains("basket")) {
            return cartSummary(cart);
        }

        // 4. Checkout
        if (msg.contains("checkout") || msg.contains("pay") || msg.contains("place order")) {
            if (cart.getItems().isEmpty()) {
                return "Your cart is empty. Add some items first!";
            }
            return "Open your Cart and click 'Place Order' to pay. 🧾";
        }

        // 5. Order history
        if (msg.contains("order") || msg.contains("history") || msg.contains("track")) {
            List<Order> orders = orderRepo.findByUserOrderByOrderDateDesc(user);
            if (orders.isEmpty()) {
                return "You have no orders yet.";
            }
            Order o = orders.get(0);
            return "📦 Your latest order #" + o.getId() + "\n"
                    + "Date: " + o.getFormattedDate() + "\n"
                    + "Status: " + o.getStatus() + "\n"
                    + "Total: ₹" + o.getTotalAmount() + "\n"
                    + "(You have " + orders.size() + " order(s) in total. See 'My Orders' for all.)";
        }

        // 6. Category listing
        String category = findCategory(msg);
        if (category != null) {
            StringBuilder sb = new StringBuilder("Here's our " + category.toLowerCase() + " section:\n");
            for (Product p : all) {
                if (p.getCategory().equals(category)) {
                    sb.append("• ").append(p.getName()).append(" (").append(p.getUnit())
                      .append(") - ₹").append(p.getPrice()).append("\n");
                }
            }
            sb.append("\nSay 'add 2 ").append(firstName(all, category)).append("' to buy.");
            return sb.toString();
        }

        // 7. Price of a product
        if (product != null) {
            return product.getName() + " (" + product.getUnit() + ") costs ₹" + product.getPrice()
                    + ". Say 'add 2 " + product.getName().toLowerCase() + "' to buy it.";
        }

        // 8. Greetings, thanks, help
        if (has(msg, "hi") || has(msg, "hello") || has(msg, "hey") || msg.contains("namaste")) {
            return "Hello " + user.getName() + "! 👋 How can I help you today? Type 'help' to see what I can do.";
        }
        if (msg.contains("thank")) {
            return "You're welcome! Happy shopping 🛒";
        }
        if (msg.contains("help") || msg.contains("what can you do")) {
            return "I can help you with:\n"
                    + "• show dairy / vegetables / meat / grocery\n"
                    + "• price of milk\n"
                    + "• add 2 tomato\n"
                    + "• remove onion\n"
                    + "• my cart\n"
                    + "• my last order";
        }

        return "Sorry, I didn't get that 🤔 Type 'help' to see what I can do.";
    }

    // ---------- helpers ----------

    private boolean has(String msg, String word) {
        return Pattern.compile("\\b" + Pattern.quote(word) + "\\b").matcher(msg).find();
    }

    private int findQty(String msg) {
        Matcher m = Pattern.compile("\\b(\\d{1,2})\\b").matcher(msg);
        if (m.find()) {
            int q = Integer.parseInt(m.group(1));
            return q < 1 ? 1 : q;
        }
        return 1;
    }

    private Product findProduct(String msg, List<Product> all) {
        for (Product p : all) {
            String name = p.getName().toLowerCase();
            String singular = name.endsWith("s") ? name.substring(0, name.length() - 1) : name;
            if (msg.contains(name) || msg.contains(singular)) {
                return p;
            }
        }
        return null;
    }

    private String findCategory(String msg) {
        if (msg.contains("dairy")) return "DAIRY";
        if (msg.contains("vegetable") || msg.contains("veggie") || msg.contains("sabzi")) return "VEGETABLES";
        if (msg.contains("meat") || msg.contains("non veg") || msg.contains("non-veg")) return "MEAT";
        if (msg.contains("grocery") || msg.contains("groceries")) return "GROCERY";
        return null;
    }

    private String firstName(List<Product> all, String category) {
        for (Product p : all) {
            if (p.getCategory().equals(category)) {
                return p.getName().toLowerCase();
            }
        }
        return "milk";
    }

    private String cartSummary(Cart cart) {
        if (cart.getItems().isEmpty()) {
            return "Your cart is empty 🧺 Try: add 2 milk";
        }
        StringBuilder sb = new StringBuilder("🧺 Your cart:\n");
        double total = 0;
        for (Map.Entry<Long, Integer> e : cart.getItems().entrySet()) {
            Product p = productRepo.findById(e.getKey()).orElse(null);
            if (p != null) {
                double line = p.getPrice() * e.getValue();
                total += line;
                sb.append("• ").append(p.getName()).append(" x ").append(e.getValue())
                  .append(" = ₹").append(line).append("\n");
            }
        }
        sb.append("\nTotal: ₹").append(total);
        return sb.toString();
    }
}