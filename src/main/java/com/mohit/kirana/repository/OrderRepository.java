package com.mohit.kirana.repository;

import com.mohit.kirana.model.Order;
import com.mohit.kirana.model.User;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface OrderRepository extends JpaRepository<Order, Long> {
	List<Order> findByUserOrderByOrderDateDesc(User user);
}
