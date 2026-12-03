
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Kirana - Order Booked</title>
    <style>
        * { box-sizing: border-box; }
        body { font-family: Arial, sans-serif; margin: 0; padding: 20px; background: #f4f6f8; }
        .navbar { display: flex; justify-content: space-between; align-items: center;
                  background: #2e7d32; color: #fff; padding: 14px 24px; border-radius: 10px; margin-bottom: 30px; }
        .brand { font-size: 22px; font-weight: bold; }
        .logout-btn { color: #2e7d32; background: #fff; font-weight: bold; text-decoration: none;
                      padding: 8px 14px; border-radius: 6px; }

        .box { max-width: 600px; margin: 0 auto; background: #fff; padding: 35px; border-radius: 14px;
               box-shadow: 0 5px 20px rgba(0,0,0,0.12); text-align: center; }
        .tick { font-size: 70px; }
        h2 { color: #2e7d32; margin: 10px 0; }
        .info { color: #555; margin: 4px 0; }

        .items { text-align: left; margin-top: 20px; }
        .line { display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px solid #eee; }
        .total { display: flex; justify-content: space-between; font-size: 20px; font-weight: bold;
                 color: #2e7d32; margin-top: 12px; }

        .home-btn { display: inline-block; margin-top: 25px; background: #2e7d32; color: #fff;
                    text-decoration: none; padding: 12px 28px; border-radius: 8px; font-weight: bold; }
        .home-btn:hover { background: #1b5e20; }
    </style>
</head>
<jsp:include page="chatbot.jsp" />
<body>

    <div class="navbar">
        <div class="brand">🛒 Kirana Store</div>
        <a class="logout-btn" href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>

    <div class="box">
        <div class="tick">✅</div>
        <h2>Order Booked Successfully!</h2>
        <p class="info">Thank you, ${sessionScope.user.name}.</p>
        <p class="info">Order ID: <strong>#${order.id}</strong></p>
        <p class="info">Payment: <strong>${order.paymentMethod}</strong></p>

        <div class="items">
            <c:forEach var="item" items="${order.items}">
                <div class="line">
                    <span>${item.productName} × ${item.quantity}</span>
                    <span>₹${item.price * item.quantity}</span>
                </div>
            </c:forEach>
            <div class="total">
                <span>Total Paid</span>
                <span>₹${order.totalAmount}</span>
            </div>
        </div>

        <a class="home-btn" href="${pageContext.request.contextPath}/home">Continue Shopping</a>
    </div>

</body>
</html>