<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Kirana - Home</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<jsp:include page="chatbot.jsp" />
<body>

    <!-- Top navbar -->
    <div class="navbar">
        <div class="brand">🛒 Kirana Store</div>
        <div class="nav-right">
        <a class="cart-link" href="${pageContext.request.contextPath}/order/history">📦 My Orders</a>
            <a class="cart-link" href="${pageContext.request.contextPath}/cart">
                🧺 Cart (${sessionScope.cart.totalCount})
            </a>
            <a class="logout-btn" href="${pageContext.request.contextPath}/logout">Logout</a>
        </div>
    </div>

    <!-- Welcome -->
    <div class="welcome">
        <h2>Welcome, ${sessionScope.user.name}!</h2>
        <p>What would you like to buy today?</p>
    </div>

    <!-- Four category blocks -->
    <div class="category-grid">

        <a class="category-card dairy" href="${pageContext.request.contextPath}/products/DAIRY">
            <div class="icon">🥛</div>
            <h3>Dairy</h3>
            <p>Milk, paneer, curd and more</p>
        </a>

        <a class="category-card vegetables" href="${pageContext.request.contextPath}/products/VEGETABLES">
            <div class="icon">🥦</div>
            <h3>Vegetables</h3>
            <p>Fresh and farm picked</p>
        </a>

        <a class="category-card meat" href="${pageContext.request.contextPath}/products/MEAT">
            <div class="icon">🍗</div>
            <h3>Meat</h3>
            <p>Chicken, mutton, fish and eggs</p>
        </a>

        <a class="category-card grocery" href="${pageContext.request.contextPath}/products/GROCERY">
            <div class="icon">🛍️</div>
            <h3>Grocery</h3>
            <p>Rice, flour, oil, dal and more</p>
        </a>

    </div>

</body>
</html>