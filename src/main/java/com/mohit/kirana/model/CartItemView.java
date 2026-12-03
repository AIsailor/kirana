package com.mohit.kirana.model;

public class CartItemView {
	private Product product;
	private int quantity;
	private double lineTotal;

	public CartItemView(Product product, int quantity) {
		this.product = product;
		this.quantity = quantity;
		this.lineTotal = product.getPrice() * quantity;
	}

	public Product getProduct() {
		return product;
	}

	public int getQuantity() {
		return quantity;
	}

	public double getLineTotal() {
		return lineTotal;
	}
}
