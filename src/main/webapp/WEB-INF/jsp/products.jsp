<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Kirana - ${category}</title>
    <style>
        * { box-sizing: border-box; }
        body { font-family: Arial, sans-serif; margin: 0; padding: 20px; background: #f4f6f8; }

        .navbar { display: flex; justify-content: space-between; align-items: center;
                  background: #2e7d32; color: #fff; padding: 14px 24px; border-radius: 10px; margin-bottom: 20px; }
        .brand { font-size: 22px; font-weight: bold; }
        .nav-right { display: flex; align-items: center; gap: 12px; }
        .nav-right a { text-decoration: none; padding: 8px 14px; border-radius: 6px; }
        .cart-link { color: #fff; background: rgba(255,255,255,0.2); }
        .logout-btn { color: #2e7d32; background: #fff; font-weight: bold; }

        .top-row { display: flex; justify-content: space-between; align-items: center;
                   max-width: 900px; margin: 0 auto 15px; }
        .top-row h2 { margin: 0; color: #2e7d32; }
        .back { text-decoration: none; color: #2e7d32; font-weight: bold; }

        .message { max-width: 900px; margin: 0 auto 15px; background: #e8f5e9; color: #2e7d32;
                   padding: 12px; border-radius: 8px; text-align: center; font-weight: bold; }

        .product-list { max-width: 900px; margin: 0 auto; display: grid;
                        grid-template-columns: repeat(auto-fill, minmax(260px, 1fr)); gap: 18px; }
        .product-card { background: #fff; border-radius: 12px; padding: 20px;
                        box-shadow: 0 3px 10px rgba(0,0,0,0.1); }
        .product-card h3 { margin: 0 0 4px; }
        .unit { color: #888; font-size: 14px; }
        .price { font-size: 20px; font-weight: bold; color: #2e7d32; margin: 10px 0; }
        .in-cart { font-size: 13px; color: #1565c0; margin-bottom: 8px; }

        .qty-box { display: flex; align-items: center; gap: 8px; margin-bottom: 12px; }
        .qty-box button { width: 34px; height: 34px; border: none; border-radius: 50%;
                          background: #e0e0e0; font-size: 20px; cursor: pointer; }
        .qty-box button:hover { background: #bdbdbd; }
        .qty-box input { width: 55px; height: 34px; text-align: center; border: 1px solid #ccc;
                         border-radius: 6px; font-size: 16px; }

        .add-btn { width: 100%; padding: 10px; background: #2e7d32; color: #fff; border: none;
                   border-radius: 6px; font-size: 15px; cursor: pointer; }
        .add-btn:hover { background: #1b5e20; }
    </style>
</head>
<jsp:include page="chatbot.jsp" />
<body>

    <div class="navbar">
        <div class="brand">🛒 Kirana Store</div>
        <div class="nav-right">
        <a class="cart-link" href="${pageContext.request.contextPath}/order/history">📦 My Orders</a>
            <a class="cart-link" href="${pageContext.request.contextPath}/cart">🧺 Cart (${sessionScope.cart.totalCount})</a>
            <a class="logout-btn" href="${pageContext.request.contextPath}/logout">Logout</a>
        </div>
    </div>

    <div class="top-row">
        <h2>${category}</h2>
        <a class="back" href="${pageContext.request.contextPath}/home">← Back to categories</a>
    </div>

    <c:if test="${not empty message}">
        <div class="message">${message}</div>
    </c:if>

    <div class="product-list">
        <c:forEach var="p" items="${products}">
            <div class="product-card">
                <h3>${p.name}</h3>
                <div class="unit">${p.unit}</div>
                <div class="price">₹${p.price}</div>

                <c:if test="${not empty cartItems[p.id]}">
                    <div class="in-cart">In cart: ${cartItems[p.id]}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/cart/add" method="post">
                    <input type="hidden" name="productId" value="${p.id}">
                    <input type="hidden" name="category" value="${category}">

                    <div class="qty-box">
                        <button type="button" onclick="changeQty(this, -1)">−</button>
                        <input type="number" name="qty" value="1" min="1" readonly>
                        <button type="button" onclick="changeQty(this, 1)">+</button>
                    </div>

                    <button type="submit" class="add-btn">Add to Cart</button>
                </form>
            </div>
        </c:forEach>
    </div>

    <script>
        function changeQty(btn, delta) {
            var input = btn.parentElement.querySelector('input[name=qty]');
            var value = parseInt(input.value) + delta;
            input.value = value < 1 ? 1 : value;
        }
    </script>

</body>
</html>