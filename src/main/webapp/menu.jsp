<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.List,com.FlavourLab.model.MenuItem"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FlavourLab | Our Menu</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }
        
        body {
            background-color: #f8f9fa;
            color: #333;
            line-height: 1.6;
        }
        
        /* Header & Navigation */
        header {
            background-color: #fff;
            box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        .container {
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
        }
        
        .logo {
            display: flex;
            align-items: center;
            text-decoration: none;
        }
        
        .logo-icon {
            color: #ff6b6b;
            font-size: 28px;
            margin-right: 8px;
        }
        
        .logo-text {
            font-size: 24px;
            font-weight: 700;
            color: #333;
        }
        
        .logo-text span {
            color: #ff6b6b;
        }
        
        .nav-links {
            display: flex;
            list-style: none;
        }
        
        .nav-links li {
            margin-left: 30px;
        }
        
        .nav-links a {
            text-decoration: none;
            color: #555;
            font-weight: 500;
            font-size: 16px;
            display: flex;
            align-items: center;
            transition: color 0.3s;
        }
        
        .nav-links a:hover {
            color: #ff6b6b;
        }
        
        .nav-links i {
            margin-right: 8px;
            font-size: 18px;
        }
        
        .cart-count {
            background-color: #ff6b6b;
            color: white;
            border-radius: 50%;
            width: 20px;
            height: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            margin-left: 5px;
        }
        
        /* Hero Section */
        .hero-section {
            background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), url('https://images.unsplash.com/photo-1414235077428-338989a2e8c0?ixlib=rb-4.0.3&auto=format&fit=crop&w=1200&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 60px 0;
            text-align: center;
            margin-bottom: 40px;
        }
        
        .hero-section h1 {
            font-size: 42px;
            margin-bottom: 15px;
        }
        
        .hero-section p {
            font-size: 18px;
            max-width: 700px;
            margin: 0 auto 25px;
            opacity: 0.9;
        }
        
        /* Menu Categories */
        .menu-categories {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 40px;
            flex-wrap: wrap;
        }
        
        .category-btn {
            background-color: white;
            border: 1px solid #ddd;
            border-radius: 30px;
            padding: 10px 25px;
            cursor: pointer;
            font-size: 16px;
            transition: all 0.3s;
            font-weight: 500;
            text-decoration: none;
            color: #333;
            display: inline-block;
        }
        
        .category-btn:hover, .category-btn.active {
            background-color: #ff6b6b;
            color: white;
            border-color: #ff6b6b;
        }
        
        /* Menu Grid */
        .menu-section {
            padding: 20px 0 50px;
        }
        
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 30px;
        }
        
        .menu-item {
            background-color: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .menu-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }
        
        .item-image {
            height: 200px;
            width: 100%;
            overflow: hidden;
        }
        
        .item-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }
        
        .menu-item:hover .item-image img {
            transform: scale(1.05);
        }
        
        .item-content {
            padding: 25px;
        }
        
        .item-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 10px;
        }
        
        .item-name {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }
        
        .item-rating {
            display: flex;
            align-items: center;
            background-color: #28a745;
            color: white;
            padding: 3px 10px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
        }
        
        .item-rating i {
            margin-right: 5px;
            font-size: 12px;
        }
        
        .item-price {
            color: #ff6b6b;
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 15px;
        }
        
        .item-description {
            color: #666;
            font-size: 15px;
            line-height: 1.6;
            margin-bottom: 20px;
        }
        
        .item-footer {
            display: flex;
            justify-content: flex-end;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }
        
        .add-to-cart-btn {
            background-color: #ff6b6b;
            color: white;
            border: none;
            border-radius: 25px;
            padding: 12px 30px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: background-color 0.3s;
            text-decoration: none;
        }
        
        .add-to-cart-btn:hover {
            background-color: #ff5252;
        }
        
        .add-to-cart-btn i {
            font-size: 14px;
        }
        
        /* Special Badge */
        .special-badge {
            position: absolute;
            top: 15px;
            left: 15px;
            background-color: #ff6b6b;
            color: white;
            padding: 5px 12px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
            z-index: 2;
        }
        
        .item-image {
            position: relative;
        }
        
        /* Vegetarian/Vegan Badge */
        .veg-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            border: 2px solid #28a745;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .veg-badge.veg .dot {
            width: 10px;
            height: 10px;
            background-color: #28a745;
            border-radius: 50%;
        }
        
        .veg-badge.non-veg {
            border-color: #dc3545;
        }
        
        .veg-badge.non-veg .dot {
            width: 10px;
            height: 10px;
            background-color: #dc3545;
            border-radius: 50%;
        }
        
        /* Footer */
        footer {
            background-color: #333;
            color: white;
            padding: 40px 0 20px;
            margin-top: 50px;
        }
        
        .footer-content {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            margin-bottom: 30px;
        }
        
        .footer-section {
            flex: 1;
            min-width: 250px;
            margin-bottom: 20px;
        }
        
        .footer-section h3 {
            font-size: 18px;
            margin-bottom: 20px;
            color: #fff;
        }
        
        .footer-section ul {
            list-style: none;
        }
        
        .footer-section ul li {
            margin-bottom: 10px;
        }
        
        .footer-section ul li a {
            color: #bbb;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .footer-section ul li a:hover {
            color: #ff6b6b;
        }
        
        .social-icons {
            display: flex;
            gap: 15px;
            margin-top: 15px;
        }
        
        .social-icons a {
            color: white;
            background-color: #444;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            transition: background-color 0.3s;
        }
        
        .social-icons a:hover {
            background-color: #ff6b6b;
        }
        
        .copyright {
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid #444;
            color: #bbb;
            font-size: 14px;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                padding: 15px 0;
            }
            
            .nav-links {
                margin-top: 15px;
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .nav-links li {
                margin: 5px 15px;
            }
            
            .hero-section h1 {
                font-size: 32px;
            }
            
            .hero-section p {
                font-size: 16px;
                padding: 0 15px;
            }
            
            .menu-grid {
                grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            }
            
            .menu-categories {
                gap: 10px;
            }
            
            .category-btn {
                padding: 8px 20px;
                font-size: 14px;
            }
        }
        
        @media (max-width: 480px) {
            .menu-grid {
                grid-template-columns: 1fr;
            }
            
            .item-footer {
                justify-content: center;
            }
            
            .add-to-cart-btn {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <!-- Header & Navigation -->
    <header>
        <div class="container">
            <nav class="navbar">
                <a href="#" class="logo">
                    <i class="fas fa-utensils logo-icon"></i>
                    <div class="logo-text">Flavour<span>Lab</span></div>
                </a>
                
                <ul class="nav-links">
                    <li><a href="restaurant.jsp"><i class="fas fa-home"></i> Home</a></li>
                  
                    <li><a href="menu.jsp" class="active"><i class="fas fa-utensils"></i> Menu</a></li>
                    <li><a href="cart.jsp"><i class="fas fa-shopping-cart"></i> Cart <span class="cart-count">3</span></a></li>
                   
                </ul>
            </nav>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <h1>Our Delicious Menu</h1>
            <p>Discover our carefully crafted dishes made with fresh ingredients and passion</p>
        </div>
    </section>

    <!-- Menu Categories -->
    <div class="container">
        <div class="menu-categories">
            <a href="#all" class="category-btn active">All Items</a>
            <a href="#appetizers" class="category-btn">Appetizers</a>
            <a href="#main" class="category-btn">Main Course</a>
            <a href="#desserts" class="category-btn">Desserts</a>
            <a href="#drinks" class="category-btn">Drinks</a>
            <a href="#vegetarian" class="category-btn">Vegetarian</a>
        </div>
    </div>

    <!-- Menu Section -->
    <section class="menu-section">
        <div class="container">
            <div class="menu-grid">
            
            
            
            <%
                
            List<MenuItem> allMenusByRestaurant = (List<MenuItem>)request.getAttribute("allMenusByRestaurant");
                
                for(MenuItem menuItem :allMenusByRestaurant) {
            		
                	
                	
            		%>
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
                <!-- Menu Item 1 -->
                <article class="menu-item">
                    <div class="item-image">
                        <div class="special-badge">Bestseller</div>
                        <div class="veg-badge non-veg"><div class="dot"></div></div>
                        <img src="<%=menuItem.getImageUrl() %>" alt="<%=menuItem.getName() %>">
                    </div>
                    <div class="item-content">
                        <div class="item-header">
                            <div>
                                <h3 class="item-name"><%=menuItem.getName() %></h3>
                                <div class="item-rating">
                                    <i class="fas fa-star"></i> 4.8
                                </div>
                            </div>
                        </div>
                        <div class="item-price">$<%=menuItem.getPrice() %></div>
                        <p class="item-description"><%=menuItem.getDescription() %></p>
                        <div class="item-footer">
                        
                        <form action="cart">
                        <input type="hidden" name="itemId" value="<%=menuItem.getItemId() %>">
                        <input type="hidden" name="restaurantId" value="<%=menuItem.getRestaurantId()%>">
                        <input type="hidden" name="quantity" value="1">
                        <input type="hidden" name="action" value="add">
                        <input type="submit" value="Add to Cart">
                        </form>
                        
                        
                        
                        
                        
                        
                        
                        
                        
                        
                        
                            
                        </div>
                    </div>
                </article>
                
                
                
                
                
                
                
                
                
                
                
               <% 
               }
                
                %>

               
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>FlavourLab</h3>
                    <p>Delivering happiness to your doorstep since 2023. Order from the best restaurants in town.</p>
                    <div class="social-icons">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                    </div>
                </div>
                
                <div class="footer-section">
                    <h3>Quick Links</h3>
                    <ul>
                        <li><a href="restaurant">Home</a></li>
                        <li><a href="restaurant">Restaurants</a></li>
                        <li><a href="menu">Menu</a></li>
                        <li><a href="offers.html">Offers</a></li>
                    </ul>
                </div>
                
                <div class="footer-section">
                    <h3>Support</h3>
                    <ul>
                        <li><a href="help.html">Help Center</a></li>
                        <li><a href="contact.html">Contact Us</a></li>
                        <li><a href="privacy.html">Privacy Policy</a></li>
                        <li><a href="terms.html">Terms & Conditions</a></li>
                    </ul>
                </div>
                
                <div class="footer-section">
                    <h3>Contact Info</h3>
                    <ul>
                        <li><i class="fas fa-map-marker-alt"></i> 123 Food Street, City</li>
                        <li><i class="fas fa-phone"></i> +1 234 567 8900</li>
                        <li><i class="fas fa-envelope"></i> support@flavourlab.com</li>
                    </ul>
                </div>
            </div>
            
            <div class="copyright">
                <p>&copy; 2026 FlavourLab. All rights reserved.</p>
            </div>
        </div>
    </footer>
</body>
</html> 