<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String userName = (String) session.getAttribute("userName");
%>

<header>
    <div class="header-overlay">
        <h1>Raj Darshan Farnichar</h1>
        <p>Premium Woodcraft & Interior Solutions</p>
        <div class="datetime-widget" id="datetime-display">
            <span class="time-display" id="current-time">Loading...</span>
        </div>
    </div>
</header>

<nav>
    <ul>
        <li><a href="index.jsp">🏠 Home</a></li>
        <li><a href="about.jsp">ℹ️ About</a></li>
        <li><a href="services.jsp" class="active">🛠️ Services</a></li>
        <li><a href="album.jsp">📸 Album</a></li>
        
        <% if (userName != null) { %>
            <li class="user-info">👤 <%= userName %></li>
            <li><a href="logout.jsp" class="logout-link">🚪 Logout</a></li>
        <% } else { %>
            <li><a href="login.jsp">🔐 Login</a></li>
            <li><a href="registration.html">📝 Register</a></li>
        <% } %>
        
        <li><a href="cart.html" class="cart-btn">🛒 Cart <span id="cart-count">0</span></a></li>
    </ul>
</nav>

<main>
    <section id="services-section">
        <div class="section-header">
            <h2>Our Specialized Services</h2>
            <div class="divider"></div>
        </div>

        <div class="service-grid">
            <!-- Service Card 1 -->
            <div class="service-card">
                <div class="icon-box">🍳</div>
                <h3>Modular Kitchen</h3>
                <p>Smart, space-saving designs for the modern chef.</p>
                <div class="card-actions">
                    <button class="btn-primary inquiry-btn" onclick="openInquiry('Modular Kitchen')">Inquire</button>
                    <button class="btn-secondary add-to-cart" onclick="addToCart('Modular Kitchen', 45000)">🛒 Add to Cart</button>
                </div>
            </div>

            <!-- Service Card 2 -->
            <div class="service-card">
                <div class="icon-box">🧥</div>
                <h3>Custom Wardrobes</h3>
                <p>Bespoke closets designed to organize your lifestyle.</p>
                <div class="card-actions">
                    <button class="btn-primary inquiry-btn" onclick="openInquiry('Custom Wardrobes')">Inquire</button>
                    <button class="btn-secondary add-to-cart" onclick="addToCart('Custom Wardrobes', 25000)">🛒 Add to Cart</button>
                </div>
            </div>

            <!-- Service Card 3 -->
            <div class="service-card">
                <div class="icon-box">💼</div>
                <h3>Office Interior</h3>
                <p>Ergonomic workspaces that inspire productivity.</p>
                <div class="card-actions">
                    <button class="btn-primary inquiry-btn" onclick="openInquiry('Office Interior')">Inquire</button>
                    <button class="btn-secondary add-to-cart" onclick="addToCart('Office Interior', 35000)">🛒 Add to Cart</button>
                </div>
            </div>

            <!-- Service Card 4 -->
            <div class="service-card">
                <div class="icon-box">🛋️</div>
                <h3>Luxury Sofa Sets</h3>
                <p>Premium comfort with handcrafted wooden frames.</p>
                <div class="card-actions">
                    <button class="btn-primary inquiry-btn" onclick="openInquiry('Luxury Sofa Sets')">Inquire</button>
                    <button class="btn-secondary add-to-cart" onclick="addToCart('Luxury Sofa Sets', 60000)">🛒 Add to Cart</button>
                </div>
            </div>

            <!-- Service Card 5 -->
            <div class="service-card">
                <div class="icon-box">🪵</div>
                <h3>Wooden Flooring</h3>
                <p>Durable and elegant flooring for every room.</p>
                <div class="card-actions">
                    <button class="btn-primary inquiry-btn" onclick="openInquiry('Wooden Flooring')">Inquire</button>
                    <button class="btn-secondary add-to-cart" onclick="addToCart('Wooden Flooring', 15000)">🛒 Add to Cart</button>
                </div>
            </div>
        </div>
    </section>
</main>

<!-- Modal Elements -->
<div id="modal-overlay"></div>
<div id="custom-modal">
    <div class="modal-content">
        <div class="modal-icon">✅</div>
        <h3 id="modal-title">Notification</h3>
        <p id="modal-msg"></p>
        <button class="btn-close-modal" onclick="closeModal()">Close</button>
    </div>
</div>

<!-- Toast Notification -->
<div id="toast" class="toast">Item added to cart!</div>

<footer>
    <p>&copy; 2024 Raj Darshan Farnichar. All rights reserved.</p>
</footer>

<script>
    // Real-time Clock Logic
    function updateTime() {
        const now = moment().format('MMMM Do YYYY, h:mm:ss a');
        document.getElementById('current-time').textContent = now;
    }
    setInterval(updateTime, 1000);
    updateTime();

    // Cart Logic using LocalStorage
    function updateCartBadge() {
        const cart = JSON.parse(localStorage.getItem('furniture_cart')) || [];
        document.getElementById('cart-count').textContent = cart.length;
    }

    function addToCart(name, price) {
        let cart = JSON.parse(localStorage.getItem('furniture_cart')) || [];
        cart.push({ id: Date.now(), name: name, price: price });
        localStorage.setItem('furniture_cart', JSON.stringify(cart));
        
        updateCartBadge();
        showToast(name + " added to cart!");
    }

    function showToast(message) {
        const toast = document.getElementById('toast');
        toast.textContent = message;
        toast.classList.add('show');
        setTimeout(() => toast.classList.remove('show'), 3000);
    }

    // Modal Logic
    function openInquiry(serviceName) {
        const msg = document.getElementById('modal-msg');
        msg.textContent = 'Interested in ' + serviceName + '? Our design team will contact you for more details!';
        document.getElementById('custom-modal').classList.add('show');
        document.getElementById('modal-overlay').classList.add('show');
    }

    function closeModal() {
        document.getElementById('custom-modal').classList.remove('show');
        document.getElementById('modal-overlay').classList.remove('show');
    }

    // Init
    updateCartBadge();
</script>
