
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Kirana - Payment</title>
    <style>
        * { box-sizing: border-box; }
        body { font-family: Arial, sans-serif; margin: 0; padding: 20px; background: #f4f6f8; }
        .navbar { display: flex; justify-content: space-between; align-items: center;
                  background: #2e7d32; color: #fff; padding: 14px 24px; border-radius: 10px; margin-bottom: 20px; }
        .brand { font-size: 22px; font-weight: bold; }
        .logout-btn { color: #2e7d32; background: #fff; font-weight: bold; text-decoration: none;
                      padding: 8px 14px; border-radius: 6px; }

        .container { max-width: 700px; margin: 0 auto; }
        h2 { color: #2e7d32; }
        .card { background: #fff; padding: 20px; border-radius: 10px;
                box-shadow: 0 3px 10px rgba(0,0,0,0.1); margin-bottom: 20px; }
        .line { display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px solid #eee; }
        .total { display: flex; justify-content: space-between; font-size: 22px; font-weight: bold;
                 color: #2e7d32; margin-top: 12px; }

        .method { display: block; padding: 12px; border: 1px solid #ddd; border-radius: 8px;
                  margin-bottom: 10px; cursor: pointer; }
        .method:hover { background: #f1f8e9; }
        .method input { margin-right: 10px; }

        .pay-btn { width: 100%; padding: 14px; background: #2e7d32; color: #fff; border: none;
                   border-radius: 8px; font-size: 18px; font-weight: bold; cursor: pointer; }
        .pay-btn:hover { background: #1b5e20; }
        .back { display: inline-block; margin-top: 12px; color: #2e7d32; font-weight: bold; text-decoration: none; }
    </style>
</head>

<jsp:include page="chatbot.jsp" />
<body>

    <div class="navbar">
        <div class="brand">🛒 Kirana Store</div>
        <a class="logout-btn" href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>

    <div class="container">
        <h2>Payment</h2>

        <div class="card">
            <h3>Order Summary</h3>
            <c:forEach var="row" items="${rows}">
                <div class="line">
                    <span>${row.product.name} × ${row.quantity}</span>
                    <span>₹${row.lineTotal}</span>
                </div>
            </c:forEach>
            <div class="total">
                <span>Amount to Pay</span>
                <span>₹${grandTotal}</span>
            </div>
        </div>

        <form action="${pageContext.request.contextPath}/payment/confirm" method="post">
            <div class="card">
                <h3>Choose Payment Method</h3>
                <label class="method"><input type="radio" name="method" value="Cash on Delivery" checked> 💵 Cash on Delivery</label>
                <label class="method"><input type="radio" name="method" value="UPI"> 📱 UPI</label>
                <label class="method"><input type="radio" name="method" value="Card"> 💳 Credit / Debit Card</label>
            </div>

            <button type="submit" class="pay-btn">Pay Now ₹${grandTotal}</button>
        </form>

        <a class="back" href="${pageContext.request.contextPath}/cart">← Back to cart</a>
    </div>

</body>
</html>