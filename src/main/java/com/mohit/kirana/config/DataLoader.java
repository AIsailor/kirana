package com.mohit.kirana.config;

import java.util.List;

import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import com.mohit.kirana.model.Product;
import com.mohit.kirana.model.User;
import com.mohit.kirana.repository.ProductRepository;
import com.mohit.kirana.repository.UserRepository;

@Component
public class DataLoader implements CommandLineRunner {

    private final UserRepository userRepo;
    private final ProductRepository productRepo;
    private final PasswordEncoder encoder;

    public DataLoader(UserRepository userRepo, ProductRepository productRepo, PasswordEncoder encoder) {
        this.userRepo = userRepo;
        this.productRepo = productRepo;
        this.encoder = encoder;
    }

    @Override
    public void run(String... args) {
        if (userRepo.count() == 0) {
            userRepo.save(new User("Rahul", "rahul@gmail.com", encoder.encode("1234")));
        }

        if (productRepo.count() == 0) {
            productRepo.saveAll(List.of(
                // DAIRY
                new Product("Milk", 60, "DAIRY", "1 L"),
                new Product("Paneer", 90, "DAIRY", "200 g"),
                new Product("Curd", 45, "DAIRY", "500 g"),
                new Product("Butter", 58, "DAIRY", "100 g"),
                new Product("Cheese", 120, "DAIRY", "200 g"),

                // VEGETABLES
                new Product("Tomato", 40, "VEGETABLES", "1 kg"),
                new Product("Onion", 35, "VEGETABLES", "1 kg"),
                new Product("Potato", 30, "VEGETABLES", "1 kg"),
                new Product("Carrot", 50, "VEGETABLES", "1 kg"),
                new Product("Spinach", 20, "VEGETABLES", "1 bunch"),

                // MEAT
                new Product("Chicken", 220, "MEAT", "1 kg"),
                new Product("Mutton", 750, "MEAT", "1 kg"),
                new Product("Fish", 350, "MEAT", "1 kg"),
                new Product("Eggs", 80, "MEAT", "12 pcs"),

                // GROCERY
                new Product("Rice", 70, "GROCERY", "1 kg"),
                new Product("Wheat Flour", 55, "GROCERY", "1 kg"),
                new Product("Sugar", 45, "GROCERY", "1 kg"),
                new Product("Cooking Oil", 140, "GROCERY", "1 L"),
                new Product("Toor Dal", 150, "GROCERY", "1 kg")
            ));
        }
    }
}
