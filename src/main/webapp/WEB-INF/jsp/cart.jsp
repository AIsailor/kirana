<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<title>Kirana - Cart</title>
<style>
* {
	box-sizing: border-box;
}

body {
	font-family: Arial, sans-serif;
	margin: 0;
	padding: 20px;
	background: #f4f6f8;
}

.navbar {
	display: flex;
	justify-content: space-between;
	align-items: center;
	background: #2e7d32;
	color: #fff;
	padding: 14px 24px;
	border-radius: 10px;
	margin-bottom: 20px;
}

.brand {
	font-size: 22px;
	font-weight: bold;
}

.nav-right {
	display: flex;
	align-items: center;
	gap: 12px;
}

.nav-right a {
	text-decoration: none;
	padding: 8px 14px;
	border-radius: 6px;
}

.cart-link {
	color: #fff;
	background: rgba(255, 255, 255, 0.2);
}

.logout-btn {
	color: #2e7d32;
	background: #fff;
	font-weight: bold;
}

.container {
	max-width: 900px;
	margin: 0 auto;
}

h2 {
	color: #2e7d32;
}

table {
	width: 100%;
	border-collapse: collapse;
	background: #fff;
	border-radius: 10px;
	overflow: hidden;
	box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
}

th {
	background: #e8f5e9;
	color: #2e7d32;
	text-align: left;
	padding: 12px;
}

td {
	padding: 12px;
	border-top: 1px solid #eee;
	vertical-align: middle;
}

.qty-form {
	display: inline;
}

.qty-btn {
	width: 30px;
	height: 30px;
	border: none;
	border-radius: 50%;
	background: #e0e0e0;
	font-size: 18px;
	cursor: pointer;
}

.qty-btn:hover {
	background: #bdbdbd;
}

.qty {
	display: inline-block;
	min-width: 30px;
	text-align: center;
	font-weight: bold;
}

.remove-btn {
	background: #fdecea;
	color: #c62828;
	border: none;
	padding: 7px 12px;
	border-radius: 6px;
	cursor: pointer;
}

.remove-btn:hover {
	background: #f8c9c4;
}

.summary {
	background: #fff;
	margin-top: 20px;
	padding: 20px;
	border-radius: 10px;
	box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.total {
	font-size: 24px;
	font-weight: bold;
	color: #2e7d32;
}

.actions {
	display: flex;
	gap: 12px;
	align-items: center;
}

.continue {
	text-decoration: none;
	color: #2e7d32;
	font-weight: bold;
}

.order-btn {
	text-decoration: none;
	background: #2e7d32;
	color: #fff;
	padding: 12px 24px;
	border-radius: 8px;
	font-size: 16px;
	font-weight: bold;
}

.order-btn:hover {
	background: #1b5e20;
}

.empty {
	background: #fff;
	padding: 40px;
	text-align: center;
	border-radius: 10px;
	box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
}

.empty a {
	color: #2e7d32;
	font-weight: bold;
	text-decoration: none;
}
</style>
</head>
<jsp:include page="chatbot.jsp" />
<body>

	<div class="navbar">
		<div class="brand">🛒 Kirana Store</div>
		<div class="nav-right">
		<a class="cart-link" href="${pageContext.request.contextPath}/order/history">📦 My Orders</a>
			<a class="cart-link" href="${pageContext.request.contextPath}/cart">🧺
				Cart (${sessionScope.cart.totalCount})</a> <a class="logout-btn"
				href="${pageContext.request.contextPath}/logout">Logout</a>
		</div>
	</div>

	<div class="container">
		<h2>Your Cart</h2>

		<c:choose>
			<c:when test="${empty rows}">
				<div class="empty">
					<h3>Your cart is empty</h3>
					<a href="${pageContext.request.contextPath}/home">← Start
						shopping</a>
				</div>
			</c:when>

			<c:otherwise>
				<table>
					<tr>
						<th>Product</th>
						<th>Price</th>
						<th>Quantity</th>
						<th>Total</th>
						<th></th>
					</tr>

					<c:forEach var="row" items="${rows}">
						<tr>
							<td><strong>${row.product.name}</strong><br> <small>${row.product.unit}
									· ${row.product.category}</small></td>
							<td>₹${row.product.price}</td>
							<td>
								<form class="qty-form"
									action="${pageContext.request.contextPath}/cart/update"
									method="post">
									<input type="hidden" name="productId" value="${row.product.id}">
									<input type="hidden" name="delta" value="-1">
									<button type="submit" class="qty-btn">−</button>
								</form> <span class="qty">${row.quantity}</span>
								<form class="qty-form"
									action="${pageContext.request.contextPath}/cart/update"
									method="post">
									<input type="hidden" name="productId" value="${row.product.id}">
									<input type="hidden" name="delta" value="1">
									<button type="submit" class="qty-btn">+</button>
								</form>
							</td>
							<td><strong>₹${row.lineTotal}</strong></td>
							<td>
								<form action="${pageContext.request.contextPath}/cart/remove"
									method="post">
									<input type="hidden" name="productId" value="${row.product.id}">
									<button type="submit" class="remove-btn">Remove</button>
								</form>
							</td>
						</tr>
					</c:forEach>
				</table>

				<div class="summary">
					<div class="total">Grand Total: ₹${grandTotal}</div>
					<div class="actions">
						<a class="continue" href="${pageContext.request.contextPath}/home">←
							Continue shopping</a> <a class="order-btn"
							href="${pageContext.request.contextPath}/payment">Place Order</a>
					</div>
				</div>
			</c:otherwise>
		</c:choose>
	</div>

</body>
</html>