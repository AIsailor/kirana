<%@ page contentType="text/html;charset=UTF-8"%>
<style>
#chat-fab {
	position: fixed;
	bottom: 22px;
	right: 22px;
	width: 60px;
	height: 60px;
	border-radius: 50%;
	background: #2e7d32;
	color: #fff;
	font-size: 28px;
	border: none;
	cursor: pointer;
	box-shadow: 0 4px 14px rgba(0, 0, 0, 0.3);
	z-index: 1000;
}

#chat-fab:hover {
	background: #1b5e20;
}

#chat-box {
	display: none;
	position: fixed;
	bottom: 95px;
	right: 22px;
	width: 330px;
	height: 440px;
	background: #fff;
	border-radius: 14px;
	box-shadow: 0 8px 28px rgba(0, 0, 0, 0.3);
	flex-direction: column;
	overflow: hidden;
	z-index: 1000;
	font-family: Arial, sans-serif;
}

#chat-head {
	background: #2e7d32;
	color: #fff;
	padding: 12px 15px;
	font-weight: bold;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

#chat-close {
	cursor: pointer;
	font-size: 18px;
}

#chat-msgs {
	flex: 1;
	padding: 12px;
	overflow-y: auto;
	background: #f4f6f8;
}

.msg {
	max-width: 82%;
	padding: 9px 12px;
	border-radius: 12px;
	margin-bottom: 8px;
	font-size: 14px;
	white-space: pre-wrap;
	word-wrap: break-word;
}

.msg.bot {
	background: #fff;
	border: 1px solid #e0e0e0;
}

.msg.user {
	background: #2e7d32;
	color: #fff;
	margin-left: auto;
}

#chat-chips {
	padding: 6px 10px;
	display: flex;
	flex-wrap: wrap;
	gap: 6px;
	background: #fff;
	border-top: 1px solid #eee;
}

.chip {
	background: #e8f5e9;
	color: #2e7d32;
	border: none;
	border-radius: 14px;
	padding: 5px 10px;
	font-size: 12px;
	cursor: pointer;
}

.chip:hover {
	background: #c8e6c9;
}

#chat-form {
	display: flex;
	border-top: 1px solid #ddd;
}

#chat-input {
	flex: 1;
	border: none;
	padding: 12px;
	font-size: 14px;
	outline: none;
}

#chat-send {
	border: none;
	background: #2e7d32;
	color: #fff;
	padding: 0 16px;
	cursor: pointer;
	font-size: 16px;
}
</style>

<button id="chat-fab" onclick="toggleChat()">💬</button>

<div id="chat-box">
	<div id="chat-head">
		<span>🛒 Kirana Assistant</span> <span id="chat-close"
			onclick="toggleChat()">✖</span>
	</div>
	<div id="chat-msgs"></div>
	<div id="chat-chips">
		<button class="chip" onclick="quick('show dairy')">Dairy</button>
		<button class="chip" onclick="quick('show vegetables')">Vegetables</button>
		<button class="chip" onclick="quick('my cart')">My cart</button>
		<button class="chip" onclick="quick('my last order')">Last
			order</button>
		<button class="chip" onclick="quick('help')">Help</button>
	</div>
	<div id="chat-form">
		<input id="chat-input" type="text" placeholder="Type a message..."
			autocomplete="off">
		<button id="chat-send" onclick="sendMsg()">➤</button>
	</div>
</div>

<script>
    var chatUrl = '${pageContext.request.contextPath}/chat/message';
    var chatOpened = false;

    function toggleChat() {
        var box = document.getElementById('chat-box');
        var show = box.style.display !== 'flex';
        box.style.display = show ? 'flex' : 'none';
        if (show && !chatOpened) {
            chatOpened = true;
            addMsg('Hi! 👋 I can show products, add items to your cart and check your orders. Type "help" to see how.', 'bot');
        }
        if (show) { document.getElementById('chat-input').focus(); }
    }

    function addMsg(text, who) {
        var div = document.createElement('div');
        div.className = 'msg ' + who;
        div.textContent = text;
        var box = document.getElementById('chat-msgs');
        box.appendChild(div);
        box.scrollTop = box.scrollHeight;
    }

    function quick(text) {
        document.getElementById('chat-input').value = text;
        sendMsg();
    }

    function sendMsg() {
        var input = document.getElementById('chat-input');
        var text = input.value.trim();
        if (text === '') return;
        addMsg(text, 'user');
        input.value = '';

        fetch(chatUrl, {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'message=' + encodeURIComponent(text)
        })
        .then(function (r) { return r.text(); })
        .then(function (reply) { addMsg(reply, 'bot'); })
        .catch(function () { addMsg('Sorry, something went wrong. Please try again.', 'bot'); });
    }

    document.getElementById('chat-input').addEventListener('keydown', function (e) {
        if (e.key === 'Enter') { sendMsg(); }
    });
</script>