<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.FlavourLab.model.Restaurant" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FlavourLab | Restaurant Listings</title>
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
            padding: 8px 0;
            position: relative;
        }
        
        .nav-links a:hover {
            color: #ff6b6b;
        }
        
        .nav-links a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: 0;
            left: 0;
            background-color: #ff6b6b;
            transition: width 0.3s;
        }
        
        .nav-links a:hover::after {
            width: 100%;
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
            background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?ixlib=rb-4.0.3&auto=format&fit=crop&w=1200&q=80');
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
        
        .search-box {
            display: flex;
            max-width: 600px;
            margin: 0 auto;
        }
        
        .search-box input {
            flex: 1;
            padding: 15px 20px;
            border: none;
            border-radius: 50px 0 0 50px;
            font-size: 16px;
        }
        
        .search-box button {
            background-color: #ff6b6b;
            color: white;
            border: none;
            border-radius: 0 50px 50px 0;
            padding: 0 30px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: background-color 0.3s;
        }
        
        .search-box button:hover {
            background-color: #ff5252;
        }
        
        /* Filters Section */
        .filters-section {
            background-color: #fff;
            padding: 20px 0;
            margin-bottom: 30px;
            border-bottom: 1px solid #eee;
        }
        
        .filters-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .filter-options {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        .filter-btn {
            background-color: white;
            border: 1px solid #ddd;
            border-radius: 30px;
            padding: 8px 20px;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.3s;
            text-decoration: none;
            color: #333;
            display: inline-block;
        }
        
        .filter-btn:hover, .filter-btn.active {
            background-color: #ff6b6b;
            color: white;
            border-color: #ff6b6b;
        }
        
        .sort-options select {
            padding: 10px 15px;
            border-radius: 5px;
            border: 1px solid #ddd;
            font-size: 14px;
        }
        
        /* Restaurant Grid Section */
        .restaurants-section {
            padding: 20px 0 50px;
        }
        
        .restaurant-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }
        
        .restaurant-card {
            background-color: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .restaurant-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }
        
        .card-image-section {
            height: 180px;
            width: 100%;
            overflow: hidden;
            position: relative;
        }
        
        .card-image-section img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }
        
        .restaurant-card:hover .card-image-section img {
            transform: scale(1.05);
        }
        
        .card-content-section {
            padding: 20px;
        }
        
        .card-header-section {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 10px;
        }
        
        .restaurant-name {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }
        
        .rating {
            display: flex;
            align-items: center;
            background-color: #28a745;
            color: white;
            padding: 3px 8px;
            border-radius: 4px;
            font-size: 14px;
            font-weight: 500;
        }
        
        .rating i {
            margin-right: 4px;
            font-size: 12px;
        }
        
        .cuisine {
            color: #666;
            font-size: 14px;
            margin-bottom: 10px;
        }
        
        .location {
            display: flex;
            align-items: center;
            color: #777;
            font-size: 14px;
            margin-bottom: 15px;
        }
        
        .location i {
            margin-right: 8px;
            color: #ff6b6b;
        }
        
        .description {
            color: #555;
            font-size: 14px;
            margin-bottom: 15px;
            line-height: 1.5;
        }
        
        .eta-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }
        
        .eta-time {
            display: flex;
            align-items: center;
            color: #555;
            font-weight: 500;
        }
        
        .eta-time i {
            margin-right: 8px;
            color: #ff6b6b;
        }
        
        .favorite-btn {
            background: none;
            border: none;
            color: #ddd;
            font-size: 20px;
            cursor: pointer;
            transition: color 0.3s;
        }
        
        .favorite-btn:hover {
            color: #ff6b6b;
        }
        
        /* Restaurant Status Badges */
        .restaurant-badge {
            position: absolute;
            top: 15px;
            left: 15px;
            background-color: #ff6b6b;
            color: white;
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
            z-index: 2;
        }
        
        /* Search Results Message */
        .search-results-info {
            text-align: center;
            padding: 20px;
            color: #666;
            font-size: 16px;
        }
        
        .search-results-info .highlight {
            color: #ff6b6b;
            font-weight: 600;
        }
        
        /* No Results Message */
        .no-results {
            text-align: center;
            padding: 40px 20px;
            color: #666;
            font-size: 18px;
        }
        
        .no-results i {
            font-size: 48px;
            color: #ddd;
            margin-bottom: 15px;
        }
        
        /* Hidden class for search filtering */
        .hidden {
            display: none !important;
        }
        
        /* Pagination Section */
        .pagination-section {
            display: flex;
            justify-content: center;
            margin-top: 40px;
        }
        
        .pagination {
            display: flex;
            list-style: none;
            gap: 5px;
        }
        
        .pagination a {
            color: #333;
            padding: 8px 16px;
            text-decoration: none;
            border: 1px solid #ddd;
            border-radius: 4px;
            transition: background-color 0.3s;
        }
        
        .pagination a.active {
            background-color: #ff6b6b;
            color: white;
            border-color: #ff6b6b;
        }
        
        .pagination a:hover:not(.active) {
            background-color: #f1f1f1;
        }
        
        /* Footer */
        footer {
            background-color: #333;
            color: white;
            padding: 40px 0 20px;
            margin-top: 30px;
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
        
        .copyright-section {
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid #444;
            color: #bbb;
            font-size: 14px;
        }
        
        /* Restaurant Status Indicators */
        .status-open {
            color: #28a745;
            font-weight: 500;
        }
        
        .status-closed {
            color: #dc3545;
            font-weight: 500;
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
            
            .filters-content {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .restaurant-grid {
                grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            }
            
            .search-box {
                width: 90%;
            }
        }
        
        @media (max-width: 480px) {
            .restaurant-grid {
                grid-template-columns: 1fr;
            }
            
            .search-box {
                flex-direction: column;
                width: 100%;
            }
            
            .search-box input, .search-box button {
                border-radius: 30px;
                width: 100%;
                margin-bottom: 10px;
            }
            
            .search-box button {
                border-radius: 30px;
            }
        }
    </style>
</head>
<body>
    <!-- Header & Navigation -->
    <header>
        <section class="container">
            <nav class="navbar">
                <a href="#" class="logo">
                    <i class="fas fa-utensils logo-icon"></i>
                    <section class="logo-text">Flavour<span>Lab</span></section>
                </a>
                
                <ul class="nav-links">
                    <li><a href="restaurant"><i class="fas fa-home"></i> Home</a></li>
                    <li><a href="login.html"><i class="fas fa-sign-in-alt"></i> Login</a></li>
                    <li><a href="cart.jsp"><i class="fas fa-shopping-cart"></i> Cart <span class="cart-count">3</span></a></li>
                    <li><a href="#"><i class="fas fa-user-circle"></i> Profile</a></li>
                </ul>
            </nav>
        </section>
    </header>

    <!-- Hero Section -->
    <section class="hero-section">
        <section class="container">
            <h1>Discover Amazing Restaurants</h1>
            <p>Order from 20+ top-rated restaurants in your area with fast delivery right to your doorstep</p>
            <section class="search-box">
                <input type="text" id="searchInput" placeholder="Search for restaurants or cuisines...">
                <button id="searchButton"><i class="fas fa-search"></i> Search</button>
            </section>
        </section>
    </section>

    <!-- Main Content -->
    <main class="container">
        <!-- Search Results Info -->
        <section id="searchResultsInfo" class="search-results-info hidden">
            Showing results for: <span class="highlight" id="searchTermDisplay"></span>
            <button id="clearSearch" style="margin-left: 15px; background: none; border: 1px solid #ff6b6b; color: #ff6b6b; padding: 5px 15px; border-radius: 20px; cursor: pointer; font-size: 14px;">
                Clear Search
            </button>
        </section>

        <!-- Filters Section -->
        <section class="filters-section">
            <section class="filters-content">
                <section class="filter-options">
                    <a href="#" class="filter-btn active">All Restaurants</a>
                    <a href="#" class="filter-btn">Fast Delivery</a>
                    <a href="#" class="filter-btn">Top Rated</a>
                    <a href="#" class="filter-btn">Offers</a>
                    <a href="#" class="filter-btn">Vegetarian</a>
                    <a href="#" class="filter-btn">Non-Veg</a>
                </section>
                
                <section class="sort-options">
                    <select id="sortSelect">
                        <option value="recommended">Sort by: Recommended</option>
                        <option value="rating">Sort by: Rating</option>
                        <option value="delivery">Sort by: Delivery Time</option>
                        <option value="name">Sort by: Name</option>
                    </select>
                </section>
            </section>
        </section>

        <!-- Restaurant Grid Section -->
        <section class="restaurants-section">
            <!-- No Results Message -->
            <section id="noResultsMessage" class="no-results hidden">
                <i class="fas fa-search"></i>
                <h3>No restaurants found</h3>
                <p>Try searching with different keywords</p>
            </section>
            
            <section class="restaurant-grid" id="restaurantGrid">
                <%
                    List<Restaurant> allRestaurants = (List<Restaurant>) request.getAttribute("allRestaurants");
                    
                    if (allRestaurants != null && !allRestaurants.isEmpty()) {
                        for (Restaurant restaurant : allRestaurants) {
                %>
                <div class="restaurant-card" data-searchable="<%=restaurant.getName().toLowerCase()%> <%=restaurant.getDescription()!=null?restaurant.getDescription().toLowerCase():""%> <%=restaurant.getAddress()!=null?restaurant.getAddress().toLowerCase():""%>">
                    <a href="menu?restaurantId=<%=restaurant.getRestaurantId()%>" style="text-decoration: none; color: inherit; display: block;">
                        <section class="card-image-section">
                            <section class="restaurant-badge">OPEN</section>
                            <img src="<%=restaurant.getImageUrl()%>" alt="<%=restaurant.getName()%>">
                        </section>
                        <section class="card-content-section">
                            <section class="card-header-section">
                                <section>
                                    <h3 class="restaurant-name"><%=restaurant.getName()%></h3>
                                    <section class="cuisine"></section>
                                </section>
                                <section class="rating">
                                    <i class="fas fa-star"></i> 4.5
                                </section>
                            </section>
                            
                            <section class="location">
                                <i class="fas fa-map-marker-alt"></i><%=restaurant.getAddress() %>
                            </section>
                            
                            <p class="description"><%=restaurant.getDescription() %></p>
                            
                            <section class="eta-section">
                                <section class="eta-time">
                                    <i class="fas fa-clock"></i> <%=restaurant.getEstimatedDeliveryTime() %>
                                </section>
                                <button class="favorite-btn">
                                    <i class="far fa-heart"></i>
                                </button>
                            </section>
                        </section>
                    </a>
                </div>
                <%
                        }
                    } else {
                %>
                <p style="text-align:center; font-size:18px; grid-column: 1 / -1;">
                    No restaurants available.
                </p>
                <%
                    }
                %>
            </section>
        </section>
        
        <!-- Pagination Section -->
        <section class="pagination-section">
            <nav aria-label="Restaurant pagination">
                <ul class="pagination">
                    <li><a href="#" class="active">1</a></li>
                    <li><a href="#">2</a></li>
                    <li><a href="#">3</a></li>
                    <li><a href="#">4</a></li>
                    <li><a href="#">5</a></li>
                    <li><a href="#">Next</a></li>
                </ul>
            </nav>
        </section>
    </main>

    <!-- Footer -->
    <footer>
        <section class="container">
            <section class="footer-content">
                <section class="footer-section">
                    <h3>FlavourLab</h3>
                    <p>Delivering happiness to your doorstep since 2023. Order from the best restaurants in town.</p>
                    <section class="social-icons">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                    </section>
                </section>
                
                <section class="footer-section">
                    <h3>Quick Links</h3>
                    <ul>
                        <li><a href="#">Home</a></li>
                        <li><a href="#">Restaurants</a></li>
                        <li><a href="#">Offers</a></li>
                        <li><a href="#">Track Order</a></li>
                    </ul>
                </section>
                
                <section class="footer-section">
                    <h3>Support</h3>
                    <ul>
                        <li><a href="#">Help Center</a></li>
                        <li><a href="#">Contact Us</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms & Conditions</a></li>
                    </ul>
                </section>
                
                <section class="footer-section">
                    <h3>Contact Info</h3>
                    <ul>
                        <li><i class="fas fa-map-marker-alt"></i> 123 Food Street, City</li>
                        <li><i class="fas fa-phone"></i> +1 234 567 8900</li>
                        <li><i class="fas fa-envelope"></i> support@flavourlab.com</li>
                    </ul>
                </section>
            </section>
            
            <section class="copyright-section">
                <p>&copy; 2026 FlavourLab. All rights reserved.</p>
            </section>
        </section>
    </footer>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const searchInput = document.getElementById('searchInput');
            const searchButton = document.getElementById('searchButton');
            const clearSearchButton = document.getElementById('clearSearch');
            const searchResultsInfo = document.getElementById('searchResultsInfo');
            const searchTermDisplay = document.getElementById('searchTermDisplay');
            const noResultsMessage = document.getElementById('noResultsMessage');
            const restaurantGrid = document.getElementById('restaurantGrid');
            const restaurantCards = document.querySelectorAll('.restaurant-card');
            const sortSelect = document.getElementById('sortSelect');
            
            // Function to perform search
            function performSearch(searchTerm) {
                const term = searchTerm.toLowerCase().trim();
                let hasResults = false;
                
                // Show search results info if search term exists
                if (term) {
                    searchResultsInfo.classList.remove('hidden');
                    searchTermDisplay.textContent = term;
                    noResultsMessage.classList.add('hidden');
                } else {
                    searchResultsInfo.classList.add('hidden');
                }
                
                // Search through restaurant cards
                restaurantCards.forEach(card => {
                    const searchableText = card.getAttribute('data-searchable');
                    
                    if (searchableText && searchableText.includes(term)) {
                        card.classList.remove('hidden');
                        hasResults = true;
                    } else {
                        card.classList.add('hidden');
                    }
                });
                
                // Show no results message if no matches found
                if (term && !hasResults) {
                    noResultsMessage.classList.remove('hidden');
                } else {
                    noResultsMessage.classList.add('hidden');
                }
                
                // Reorder results to show matches first
                if (term && hasResults) {
                    reorderResults(term);
                }
            }
            
            // Function to reorder results (matching restaurants first)
            function reorderResults(searchTerm) {
                const term = searchTerm.toLowerCase().trim();
                const cards = Array.from(restaurantCards);
                
                // Sort cards based on match relevance
                cards.sort((a, b) => {
                    const aText = a.getAttribute('data-searchable');
                    const bText = b.getAttribute('data-searchable');
                    
                    // Check if name contains the search term (highest priority)
                    const aName = a.querySelector('.restaurant-name').textContent.toLowerCase();
                    const bName = b.querySelector('.restaurant-name').textContent.toLowerCase();
                    
                    const aNameMatch = aName.includes(term);
                    const bNameMatch = bName.includes(term);
                    
                    if (aNameMatch && !bNameMatch) return -1;
                    if (!aNameMatch && bNameMatch) return 1;
                    
                    // If both have name matches or neither, check full searchable text
                    const aIndex = aText.indexOf(term);
                    const bIndex = bText.indexOf(term);
                    
                    if (aIndex !== bIndex) {
                        return aIndex - bIndex;
                    }
                    
                    // If same position, sort by rating
                    const aRating = parseFloat(a.querySelector('.rating').textContent.trim());
                    const bRating = parseFloat(b.querySelector('.rating').textContent.trim());
                    
                    return bRating - aRating;
                });
                
                // Reappend cards in sorted order
                const restaurantGrid = document.getElementById('restaurantGrid');
                cards.forEach(card => {
                    restaurantGrid.appendChild(card);
                });
            }
            
            // Function to clear search
            function clearSearch() {
                searchInput.value = '';
                searchResultsInfo.classList.add('hidden');
                noResultsMessage.classList.add('hidden');
                
                // Show all restaurant cards
                restaurantCards.forEach(card => {
                    card.classList.remove('hidden');
                });
            }
            
            // Event listeners
            searchButton.addEventListener('click', function() {
                performSearch(searchInput.value);
            });
            
            searchInput.addEventListener('keyup', function(event) {
                if (event.key === 'Enter') {
                    performSearch(searchInput.value);
                } else if (searchInput.value.trim() === '') {
                    clearSearch();
                }
            });
            
            clearSearchButton.addEventListener('click', clearSearch);
            
            // Sort functionality
            sortSelect.addEventListener('change', function() {
                const sortBy = this.value;
                const cards = Array.from(restaurantCards);
                
                // Filter out hidden cards for sorting
                const visibleCards = cards.filter(card => !card.classList.contains('hidden'));
                
                visibleCards.sort((a, b) => {
                    switch(sortBy) {
                        case 'rating':
                            const aRating = parseFloat(a.querySelector('.rating').textContent.trim());
                            const bRating = parseFloat(b.querySelector('.rating').textContent.trim());
                            return bRating - aRating;
                            
                        case 'delivery':
                            const aTime = a.querySelector('.eta-time').textContent.trim();
                            const bTime = b.querySelector('.eta-time').textContent.trim();
                            const aMinutes = extractMinutes(aTime);
                            const bMinutes = extractMinutes(bTime);
                            return aMinutes - bMinutes;
                            
                        case 'name':
                            const aName = a.querySelector('.restaurant-name').textContent.trim();
                            const bName = b.querySelector('.restaurant-name').textContent.trim();
                            return aName.localeCompare(bName);
                            
                        default:
                            return 0;
                    }
                });
                
                // Helper function to extract minutes from delivery time string
                function extractMinutes(timeString) {
                    const match = timeString.match(/(\d+)/);
                    return match ? parseInt(match[1]) : 999;
                }
                
                // Reappend only visible cards in sorted order
                visibleCards.forEach(card => {
                    restaurantGrid.appendChild(card);
                });
            });
            
            // Add data-searchable attribute to all restaurant cards if not already present
            restaurantCards.forEach(card => {
                if (!card.hasAttribute('data-searchable')) {
                    const name = card.querySelector('.restaurant-name').textContent.toLowerCase();
                    const description = card.querySelector('.description').textContent.toLowerCase();
                    const location = card.querySelector('.location').textContent.toLowerCase();
                    card.setAttribute('data-searchable', `${name} ${description} ${location}`);
                }
            });
            
            // Debounce function for search input
            let debounceTimer;
            searchInput.addEventListener('input', function() {
                clearTimeout(debounceTimer);
                debounceTimer = setTimeout(() => {
                    if (searchInput.value.trim() !== '') {
                        performSearch(searchInput.value);
                    }
                }, 300);
            });
        });
    </script>
</body>
</html>