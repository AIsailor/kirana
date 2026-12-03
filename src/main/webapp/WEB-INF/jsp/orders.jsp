<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<title>Kirana - My Orders</title>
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

.nav-link {
	color: #fff;
	background: rgba(255, 255, 255, 0.2);
}

.logout-btn {
	color: #2e7d32;
	background: #fff;
	font-weight: bold;
}

.container {
	max-width: 800px;
	margin: 0 auto;
}

h2 {
	color: #2e7d32;
}

.order {
	background: #fff;
	border-radius: 12px;
	padding: 20px;
	margin-bottom: 18px;
	box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
}

.order-head {
	display: flex;
	justify-content: space-between;
	align-items: center;
	border-bottom: 2px solid #e8f5e9;
	padding-bottom: 10px;
	margin-bottom: 10px;
}

.order-id {
	font-size: 18px;
	font-weight: bold;
	color: #2e7d32;
}

.date {
	color: #777;
	font-size: 14px;
}

.badge {
	background: #e8f5e9;
	color: #2e7d32;
	padding: 4px 12px;
	border-radius: 20px;
	font-size: 13px;
	font-weight: bold;
}

.line {
	display: flex;
	justify-content: space-between;
	padding: 6px 0;
	border-bottom: 1px solid #f0f0f0;
}

.foot {
	display: flex;
	justify-content: space-between;
	margin-top: 12px;
	align-items: center;
}

.method {
	color: #555;
}

.total {
	font-size: 20px;
	font-weight: bold;
	color: #2e7d32;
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
			<a class="nav-link" href="${pageContext.request.contextPath}/home">🏠
				Home</a> <a class="nav-link"
				href="${pageContext.request.contextPath}/cart">🧺 Cart
				(${sessionScope.cart.totalCount})</a> <a class="logout-btn"
				href="${pageContext.request.contextPath}/logout">Logout</a>
		</div>
	</div>

	<div class="container">
		<h2>My Orders</h2>

		<c:choose>
			<c:when test="${empty orders}">
				<div class="empty">
					<h3>You have no orders yet</h3>
					<a href="${pageContext.request.contextPath}/home">← Start
						shopping</a>
				</div>
			</c:when>

			<c:otherwise>
				<c:forEach var="o" items="${orders}">
					<div class="order">
						<div class="order-head">
							<div>
								<div class="order-id">Order #${o.id}</div>
								<div class="date">${o.formattedDate}</div>
							</div>
							<span class="badge">${o.status}</span>
						</div>

						<c:forEach var="item" items="${o.items}">
							<div class="line">
								<span>${item.productName} × ${item.quantity}</span> <span>₹${item.price * item.quantity}</span>
							</div>
						</c:forEach>

						<div class="foot">
							<span class="method">Paid by: ${o.paymentMethod}</span> <span
								class="total">₹${o.totalAmount}</span>
						</div>
					</div>
				</c:forEach>
			</c:otherwise>
		</c:choose>
	</div>

</body>
</html>