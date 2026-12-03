package com.mohit.kirana.model;

import java.io.Serializable;
import java.util.LinkedHashMap;
import java.util.Map;

public class Cart implements Serializable {

    private static final long serialVersionUID = 1L;

    // productId -> quantity
    private Map<Long, Integer> items = new LinkedHashMap<>();

    public void add(Long productId, int qty) {
        items.merge(productId, qty, Integer::sum);
    }

    public void remove(Long productId) {
        items.remove(productId);
    }

    public void clear() {
        items.clear();
    }

    public int getTotalCount() {
        return items.values().stream().mapToInt(Integer::intValue).sum();
    }

    public Map<Long, Integer> getItems() {
        return items;
    }
    
    public void changeQty(Long productId, int delta) {
        Integer current = items.get(productId);
        if (current == null) return;
        int updated = current + delta;
        if (updated < 1) updated = 1;   // minimum 1, use Remove to delete
        items.put(productId, updated);
    }
}
