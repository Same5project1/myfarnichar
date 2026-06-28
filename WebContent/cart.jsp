<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Fetch user session data for personalized experience
    String userName = (String) session.getAttribute("userName");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart - Raj Darshan Farnichar</title>
    <link rel="stylesheet" href="css/style.css">
  
    <!-- Modern Styling with Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Icons and Utilities -->
    <script src="https://unpkg.com/lucide@latest"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.29.4/moment.min.js"></script>
    <style>
        :root {
            --primary: #4e342e;
            --secondary: #8d6e63;
            --accent: #f39c12;
            --bg: #fdfaf9;
        }
        body {
            background-color: var(--bg);
            font-family: 'Inter', sans-serif;
        }
        .btn-primary { background-color: var(--primary); transition: all 0.3s; }
        .btn-primary:hover { background-color: var(--secondary); }
        .glass-card { background: rgba(255, 255, 255, 0.9); backdrop-filter: blur(10px); }
    </style>
</head>
<body class="min-h-screen">

    <!-- Navbar -->
    <nav class="bg-white shadow-sm sticky top-0 z-50">
        <div class="max-w-7xl mx-auto px-4 py-4 flex justify-between items-center">
            <div class="flex items-center gap-2">
                <div class="bg-[#4e342e] p-2 rounded-lg text-white">
                    <i data-lucide="armchair"></i>
                </div>
                <div>
                    <h1 class="text-xl font-bold text-[#4e342e]">Raj Darshan</h1>
                    <p class="text-[10px] text-gray-500 uppercase tracking-widest">Farnichar • Mumbai</p>
                </div>
            </div>
            <div class="flex items-center gap-6 text-sm font-medium">
                <a href="index.jsp" class="hover:text-[#8d6e63]">Home</a>
                <a href="album.jsp" class="hover:text-[#8d6e63]">Album</a>
                <div class="border-l pl-6 flex items-center gap-4">
                    <% if (userName != null) { %>
                        <span class="text-[#f39c12]">Welcome, <%= userName %></span>
                        <a href="logout.jsp" class="text-red-500 hover:underline">Logout</a>
                    <% } else { %>
                        <a href="login.jsp" class="hover:text-[#8d6e63]">Login</a>
                    <% } %>
                </div>
            </div>
        </div>
    </nav>

    <main class="max-w-7xl mx-auto px-4 py-10">
        <div class="flex flex-col lg:flex-row gap-10">
            
            <!-- Items Section -->
            <div class="lg:w-2/3">
                <div class="flex justify-between items-end mb-8">
                    <h2 class="text-3xl font-bold text-gray-800">Your Cart</h2>
                    <span id="current-time" class="text-xs text-gray-400 font-mono"></span>
                </div>

                <div id="cart-items-container" class="space-y-4">
                    <!-- JS injection of cart items -->
                </div>

                <div id="empty-cart-view" class="hidden py-20 text-center bg-white rounded-3xl border border-dashed border-gray-200">
                    <div class="inline-block p-4 bg-gray-50 rounded-full mb-4 text-gray-300">
                        <i data-lucide="shopping-bag" class="w-12 h-12"></i>
                    </div>
                    <h3 class="text-xl font-semibold text-gray-600">Your cart is currently empty</h3>
                    <a href="album.jsp" class="mt-4 inline-block text-[#8d6e63] font-bold hover:underline">Explore Furniture Gallery &rarr;</a>
                </div>
            </div>

            <!-- Checkout Section -->
            <div class="lg:w-1/3" id="order-sidebar">
                <div class="sticky top-28 space-y-6">
                    <div class="glass-card p-6 rounded-2xl shadow-xl border border-gray-100">
                        <h3 class="text-lg font-bold mb-4 border-b pb-2">Order Summary</h3>
                        <div class="space-y-3 text-sm text-gray-600">
                            <div class="flex justify-between">
                                <span>Subtotal</span>
                                <span id="subtotal">₹0</span>
                            </div>
                            <div class="flex justify-between">
                                <span>GST (18%)</span>
                                <span id="gst">₹0</span>
                            </div>
                            <div class="flex justify-between text-green-600 font-medium">
                                <span>Delivery</span>
                                <span>FREE</span>
                            </div>
                            <div class="flex justify-between text-xl font-bold text-gray-900 pt-3 border-t">
                                <span>Total</span>
                                <span id="grand-total">₹0</span>
                            </div>
                        </div>
                    </div>

                    <div class="glass-card p-6 rounded-2xl shadow-xl border border-gray-100">
                        <h3 class="text-lg font-bold mb-4">Delivery Details</h3>
                        <form action="PlaceOrderServlet" method="POST" class="space-y-4">
                            <input type="hidden" name="cart_json" id="cart-json-input">
                            <input type="hidden" name="total_amount" id="total-amount-input">
                            
                            <div>
                                <label class="text-[10px] font-bold text-gray-400 uppercase">Receiver Name</label>
                                <input type="text" name="customer_name" required value="<%= userName != null ? userName : "" %>" class="w-full mt-1 px-4 py-2 bg-gray-50 border rounded-lg focus:ring-2 focus:ring-[#8d6e63] outline-none">
                            </div>
                            <div>
                                <label class="text-[10px] font-bold text-gray-400 uppercase">Full Address</label>
                                <textarea name="address" required rows="3" class="w-full mt-1 px-4 py-2 bg-gray-50 border rounded-lg focus:ring-2 focus:ring-[#8d6e63] outline-none"></textarea>
                            </div>
                            <div>
                                <label class="text-[10px] font-bold text-gray-400 uppercase">Contact Number</label>
                                <input type="tel" name="phone" required pattern="[0-9]{10}" class="w-full mt-1 px-4 py-2 bg-gray-50 border rounded-lg focus:ring-2 focus:ring-[#8d6e63] outline-none">
                            </div>

                            <% if (userName != null) { %>
                                <button type="submit" class="btn-primary w-full text-white py-4 rounded-xl font-bold text-lg shadow-lg hover:shadow-[#4e342e]/30 transition-all">
                                    Confirm Order
                                </button>
                            <% } else { %>
                                <a href="login.jsp" class="block text-center bg-gray-100 text-gray-500 py-4 rounded-xl font-bold">Login to Order</a>
                            <% } %>
                        </form>
                    </div>
                </div>
            </div>

        </div>
    </main>

    <script>
        lucide.createIcons();

        // Time Widget
        setInterval(() => {
            document.getElementById('current-time').textContent = moment().format('dddd, h:mm:ss a');
        }, 1000);

        function updateUI() {
            const cart = JSON.parse(localStorage.getItem('cart')) || [];
            const container = document.getElementById('cart-items-container');
            const emptyView = document.getElementById('empty-cart-view');
            const sidebar = document.getElementById('order-sidebar');
            
            if (cart.length === 0) {
                container.innerHTML = '';
                emptyView.classList.remove('hidden');
                sidebar.classList.add('hidden');
                return;
            }

            emptyView.classList.add('hidden');
            sidebar.classList.remove('hidden');

            let subtotal = 0;
            container.innerHTML = cart.map((item, index) => {
                const qty = item.qty || 1;
                const price = item.price || 0;
                subtotal += (price * qty);

                return `
                    <div class="bg-white p-4 rounded-2xl flex items-center justify-between shadow-sm border border-gray-100">
                        <div class="flex items-center gap-4">
                            <div class="bg-amber-50 p-3 rounded-lg text-[#8d6e63]">
                                <i data-lucide="package"></i>
                            </div>
                            <div>
                                <h4 class="font-bold text-gray-800">${item.name}</h4>
                                <p class="text-sm text-gray-500">₹${price.toLocaleString()}</p>
                            </div>
                        </div>
                        <div class="flex items-center gap-6">
                            <div class="flex items-center border rounded-lg overflow-hidden">
                                <button onclick="changeQty(${index}, -1)" class="px-3 py-1 bg-gray-50 hover:bg-gray-100">-</button>
                                <span class="px-4 py-1 bg-white font-bold">${qty}</span>
                                <button onclick="changeQty(${index}, 1)" class="px-3 py-1 bg-gray-50 hover:bg-gray-100">+</button>
                            </div>
                            <button onclick="removeItem(${index})" class="text-red-400 hover:text-red-600">
                                <i data-lucide="trash-2" class="w-5 h-5"></i>
                            </button>
                        </div>
                    </div>
                `;
            }).join('');

            const gst = Math.round(subtotal * 0.18);
            const total = subtotal + gst;

            document.getElementById('subtotal').textContent = '₹' + subtotal.toLocaleString();
            document.getElementById('gst').textContent = '₹' + gst.toLocaleString();
            document.getElementById('grand-total').textContent = '₹' + total.toLocaleString();
            
            // Sync with form
            document.getElementById('cart-json-input').value = JSON.stringify(cart);
            document.getElementById('total-amount-input').value = total;

            lucide.createIcons();
        }

        function changeQty(index, delta) {
            let cart = JSON.parse(localStorage.getItem('cart'));
            cart[index].qty = Math.max(1, (cart[index].qty || 1) + delta);
            localStorage.setItem('cart', JSON.stringify(cart));
            updateUI();
        }

        function removeItem(index) {
            let cart = JSON.parse(localStorage.getItem('cart'));
            cart.splice(index, 1);
            localStorage.setItem('cart', JSON.stringify(cart));
            updateUI();
        }

        window.onload = updateUI;
    </script>
</body>
</html>