<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FlavourLab | Checkout</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* CSS Variables for Theme */
        :root {
            --primary: #FF6B35;
            --primary-light: #FF8C5A;
            --primary-dark: #E85A2A;
            --secondary: #2B2D42;
            --accent: #06D6A0;
            --warning: #FFD166;
            --dark: #1A1A2E;
            --dark-light: #252540;
            --gray: #8D99AE;
            --gray-light: #F8F9FA;
            --gray-lighter: #EDF2F4;
            --white: #FFFFFF;
            --danger: #EF476F;
            --success: #06D6A0;
            
            --gradient-primary: linear-gradient(135deg, #FF6B35 0%, #FF8C5A 100%);
            --gradient-dark: linear-gradient(135deg, #1A1A2E 0%, #2B2D42 100%);
            --gradient-success: linear-gradient(135deg, #06D6A0 0%, #05b88a 100%);
            
            --shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.08);
            --shadow-md: 0 4px 16px rgba(0, 0, 0, 0.12);
            --shadow-lg: 0 8px 32px rgba(0, 0, 0, 0.15);
            
            --radius-sm: 8px;
            --radius-md: 12px;
            --radius-lg: 16px;
            --radius-xl: 24px;
            --radius-full: 50px;
            
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        /* Reset and Base Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: var(--gray-light);
            color: var(--secondary);
            line-height: 1.6;
            min-height: 100vh;
        }

        a {
            text-decoration: none;
            color: inherit;
        }

        /* Layout Container */
        .container {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* Header Styles */
        .header {
            background: var(--white);
            padding: 1rem 2rem;
            box-shadow: var(--shadow-sm);
            position: sticky;
            top: 0;
            z-index: 100;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
        }

        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .logo-icon {
            width: 42px;
            height: 42px;
            background: var(--gradient-primary);
            border-radius: var(--radius-md);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            color: white;
        }

        .logo-text {
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--secondary);
        }

        .logo-text span {
            color: var(--primary);
        }

        /* Main Content Layout */
        .main-content {
            flex: 1;
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
            width: 100%;
        }

        .checkout-layout {
            display: grid;
            grid-template-columns: 1fr 380px;
            gap: 2rem;
            align-items: start;
        }

        /* Checkout Steps */
        .checkout-steps {
            background: var(--white);
            border-radius: var(--radius-xl);
            padding: 2rem;
            box-shadow: var(--shadow-sm);
            margin-bottom: 2rem;
        }

        .step-indicators {
            display: flex;
            justify-content: space-between;
            position: relative;
            margin-bottom: 2rem;
        }

        .step-indicators::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 0;
            right: 0;
            height: 2px;
            background: var(--gray-lighter);
            transform: translateY(-50%);
            z-index: 1;
        }

        .step {
            position: relative;
            z-index: 2;
            text-align: center;
            flex: 1;
        }

        .step-circle {
            width: 40px;
            height: 40px;
            background: var(--white);
            border: 2px solid var(--gray-lighter);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 0.5rem;
            font-weight: 600;
            color: var(--gray);
            transition: var(--transition);
        }

        .step.active .step-circle {
            background: var(--primary);
            border-color: var(--primary);
            color: var(--white);
        }

        .step.completed .step-circle {
            background: var(--success);
            border-color: var(--success);
            color: var(--white);
        }

        .step-label {
            font-size: 0.85rem;
            color: var(--gray);
            font-weight: 500;
        }

        .step.active .step-label {
            color: var(--secondary);
            font-weight: 600;
        }

        /* Form Sections */
        .form-section {
            background: var(--white);
            border-radius: var(--radius-xl);
            padding: 2rem;
            margin-bottom: 1.5rem;
            box-shadow: var(--shadow-sm);
            border: 1px solid rgba(0, 0, 0, 0.05);
        }

        .section-header {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .section-icon {
            width: 48px;
            height: 48px;
            background: var(--gradient-primary);
            border-radius: var(--radius-md);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--white);
            font-size: 1.2rem;
        }

        .section-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--secondary);
        }

        .section-subtitle {
            font-size: 0.9rem;
            color: var(--gray);
            margin-top: 0.25rem;
        }

        /* Form Styles */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.25rem;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        .form-label {
            font-size: 0.9rem;
            font-weight: 500;
            color: var(--secondary);
            display: flex;
            align-items: center;
            gap: 0.25rem;
        }

        .required {
            color: var(--danger);
            font-size: 1.2rem;
            line-height: 1;
        }

        .input-with-icon {
            position: relative;
        }

        .form-input {
            width: 100%;
            padding: 1rem 1rem 1rem 3rem;
            background: var(--gray-lighter);
            border: 2px solid transparent;
            border-radius: var(--radius-md);
            font-family: 'Poppins', sans-serif;
            font-size: 0.95rem;
            color: var(--secondary);
            transition: var(--transition);
            outline: none;
        }

        .form-input:focus {
            border-color: var(--primary);
            background: var(--white);
            box-shadow: 0 0 0 4px rgba(255, 107, 53, 0.1);
        }

        .input-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
            font-size: 1rem;
            pointer-events: none;
        }

        .form-input:focus + .input-icon {
            color: var(--primary);
        }

        /* Payment Methods */
        .payment-options {
            display: flex;
            flex-direction: column;
            gap: 0.75rem;
        }

        .payment-option {
            display: flex;
            align-items: center;
            gap: 1rem;
            padding: 1.25rem;
            background: var(--gray-lighter);
            border: 2px solid transparent;
            border-radius: var(--radius-lg);
            cursor: pointer;
            transition: var(--transition);
        }

        .payment-option:hover {
            background: var(--white);
            border-color: var(--primary-light);
            transform: translateY(-2px);
        }

        .payment-option.selected {
            background: var(--white);
            border-color: var(--primary);
            box-shadow: var(--shadow-sm);
        }

        .payment-icon-wrapper {
            width: 56px;
            height: 40px;
            background: var(--white);
            border-radius: var(--radius-md);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: var(--white);
            flex-shrink: 0;
        }

        .payment-icon-wrapper.card { background: linear-gradient(135deg, #1a1f71 0%, #2d47a0 100%); }
        .payment-icon-wrapper.upi { background: linear-gradient(135deg, #5f259f 0%, #8b45c6 100%); }
        .payment-icon-wrapper.wallet { background: linear-gradient(135deg, #00b9f1 0%, #0095c8 100%); }
        .payment-icon-wrapper.netbanking { background: linear-gradient(135deg, #FF6B35 0%, #FF8C5A 100%); }
        .payment-icon-wrapper.cod { background: linear-gradient(135deg, #06D6A0 0%, #05b88a 100%); }

        .payment-info {
            flex: 1;
        }

        .payment-name {
            font-weight: 600;
            color: var(--secondary);
            margin-bottom: 0.25rem;
        }

        .payment-desc {
            font-size: 0.85rem;
            color: var(--gray);
        }

        .payment-badge {
            padding: 0.35rem 0.75rem;
            background: rgba(6, 214, 160, 0.15);
            color: var(--success);
            font-size: 0.75rem;
            font-weight: 600;
            border-radius: var(--radius-full);
        }

        /* Order Summary */
        .order-summary {
            background: var(--white);
            border-radius: var(--radius-xl);
            padding: 2rem;
            box-shadow: var(--shadow-sm);
            border: 1px solid rgba(0, 0, 0, 0.05);
            position: sticky;
            top: 2rem;
        }

        .summary-header {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--secondary);
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid var(--gray-lighter);
        }

        .summary-items {
            margin-bottom: 1.5rem;
        }

        .summary-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0.75rem 0;
            border-bottom: 1px solid var(--gray-lighter);
        }

        .summary-item:last-child {
            border-bottom: none;
        }

        .item-name {
            font-weight: 500;
            color: var(--secondary);
        }

        .item-quantity {
            color: var(--gray);
            font-size: 0.9rem;
        }

        .item-price {
            font-weight: 600;
            color: var(--secondary);
        }

        .summary-total {
            margin-top: 1.5rem;
            padding-top: 1.5rem;
            border-top: 2px solid var(--gray-lighter);
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 0.75rem;
            font-weight: 500;
        }

        .total-row:last-child {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--primary);
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 2px solid var(--gray-lighter);
        }

        /* Checkout Button */
        .checkout-btn {
            width: 100%;
            padding: 1.25rem;
            background: var(--gradient-primary);
            color: var(--white);
            border: none;
            border-radius: var(--radius-lg);
            font-family: 'Poppins', sans-serif;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
            transition: var(--transition);
            margin-top: 1.5rem;
        }

        .checkout-btn:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-lg);
        }

        .checkout-btn:active {
            transform: translateY(0);
        }

        .security-badge {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            margin-top: 1rem;
            font-size: 0.85rem;
            color: var(--gray);
        }

        .security-badge i {
            color: var(--success);
        }

        /* Footer */
        .footer {
            background: var(--secondary);
            color: var(--white);
            padding: 3rem 2rem 2rem;
            margin-top: auto;
        }

        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
        }

        .footer-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 2rem;
            margin-bottom: 2rem;
        }

        .footer-logo {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin-bottom: 1rem;
        }

        .footer-logo-icon {
            width: 36px;
            height: 36px;
            background: var(--gradient-primary);
            border-radius: var(--radius-md);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1rem;
        }

        .footer-links h4 {
            font-size: 1.1rem;
            margin-bottom: 1rem;
            color: var(--white);
        }

        .footer-links ul {
            list-style: none;
        }

        .footer-links li {
            margin-bottom: 0.5rem;
        }

        .footer-links a {
            color: var(--gray);
            transition: var(--transition);
        }

        .footer-links a:hover {
            color: var(--primary);
        }

        .footer-bottom {
            text-align: center;
            padding-top: 2rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: var(--gray);
            font-size: 0.9rem;
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .checkout-layout {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }
            
            .order-summary {
                position: static;
            }
        }

        @media (max-width: 768px) {
            .header-content {
                padding: 0 1rem;
            }
            
            .main-content {
                padding: 0 1rem;
                margin: 1rem auto;
            }
            
            .form-section,
            .checkout-steps,
            .order-summary {
                padding: 1.5rem;
            }
            
            .step-indicators {
                flex-direction: column;
                gap: 1.5rem;
            }
            
            .step-indicators::before {
                display: none;
            }
            
            .step {
                display: flex;
                align-items: center;
                gap: 1rem;
                text-align: left;
            }
            
            .step-circle {
                margin: 0;
                flex-shrink: 0;
            }
        }

        @media (max-width: 480px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
            
            .payment-option {
                padding: 1rem;
            }
            
            .payment-icon-wrapper {
                width: 48px;
                height: 36px;
                font-size: 1.2rem;
            }
        }

        /* Animation */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .form-section,
        .checkout-steps,
        .order-summary {
            animation: fadeIn 0.4s ease-out;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <header class="header">
            <div class="header-content">
                <a href="index.jsp" class="logo">
                    <div class="logo-icon"></div>
                    <div class="logo-text">Flavour<span>Lab</span></div>
                </a>
                
                <div class="nav-actions">
                    <a href="Cart.jsp" class="nav-btn">
                        <i class="fas fa-arrow-left"></i>
                        <span>Back to Cart</span>
                    </a>
                </div>
            </div>
        </header>

        <!-- Main Content -->
        <main class="main-content">
            <div class="checkout-layout">
                <!-- Left Column: Checkout Form -->
                <div class="checkout-form">
                    <!-- Checkout Steps -->
                    <div class="checkout-steps">
                        <div class="step-indicators">
                            <div class="step completed">
                                <div class="step-circle"><i class="fas fa-check"></i></div>
                                <div class="step-label">Cart Review</div>
                            </div>
                            <div class="step active">
                                <div class="step-circle">2</div>
                                <div class="step-label">Checkout Details</div>
                            </div>
                            <div class="step">
                                <div class="step-circle">3</div>
                                <div class="step-label">Order Confirmation</div>
                            </div>
                        </div>
                        
                        <h2 style="font-size: 1.5rem; font-weight: 700; color: var(--secondary);">
                            Complete Your <span style="color: var(--primary);">Order</span>
                        </h2>
                        <p style="color: var(--gray); margin-top: 0.5rem;">
                            Please fill in your details to proceed with checkout
                        </p>
                    </div>

                    <!-- Contact Information -->
                    <div class="form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-user"></i>
                            </div>
                            <div>
                                <h3 class="section-title">Contact Information</h3>
                                <p class="section-subtitle">We'll use this to send order updates</p>
                            </div>
                        </div>

                        <form class="form-grid">
                            <div class="form-group">
                                <label class="form-label">
                                    Full Name <span class="required">*</span>
                                </label>
                                <div class="input-with-icon">
                                    <input type="text" class="form-input" placeholder="Enter your full name" required>
                                    <i class="fas fa-user input-icon"></i>
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    Email Address <span class="required">*</span>
                                </label>
                                <div class="input-with-icon">
                                    <input type="email" class="form-input" placeholder="Enter email address" required>
                                    <i class="fas fa-envelope input-icon"></i>
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    Phone Number <span class="required">*</span>
                                </label>
                                <div class="input-with-icon">
                                    <input type="tel" class="form-input" placeholder="Enter phone number" required>
                                    <i class="fas fa-phone input-icon"></i>
                                </div>
                            </div>
                        </form>
                    </div>

                    <!-- Delivery Address -->
                    <div class="form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-map-marker-alt"></i>
                            </div>
                            <div>
                                <h3 class="section-title">Delivery Address</h3>
                                <p class="section-subtitle">Where should we deliver your order?</p>
                            </div>
                        </div>

                        <form class="form-grid">
                            <div class="form-group">
                                <label class="form-label">
                                    House / Flat No. <span class="required">*</span>
                                </label>
                                <input type="text" class="form-input" placeholder="Enter house/flat number" required>
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    Street / Area <span class="required">*</span>
                                </label>
                                <input type="text" class="form-input" placeholder="Enter street/area" required>
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    City <span class="required">*</span>
                                </label>
                                <input type="text" class="form-input" placeholder="Enter city" required>
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    State <span class="required">*</span>
                                </label>
                                <input type="text" class="form-input" placeholder="Enter state" required>
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    PIN Code <span class="required">*</span>
                                </label>
                                <input type="text" class="form-input" placeholder="Enter PIN code" required>
                            </div>

                            <div class="form-group">
                                <label class="form-label">Landmark (Optional)</label>
                                <input type="text" class="form-input" placeholder="Near landmark">
                            </div>

                            <div class="form-group full-width">
                                <label class="form-label">Delivery Instructions (Optional)</label>
                                <textarea class="form-input" rows="3" placeholder="Add special instructions for delivery"></textarea>
                            </div>
                        </form>
                    </div>

                    <!-- Payment Method -->
                    <div class="form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-credit-card"></i>
                            </div>
                            <div>
                                <h3 class="section-title">Payment Method</h3>
                                <p class="section-subtitle">Select your preferred payment option</p>
                            </div>
                        </div>

                        <div class="payment-options">
                            <!-- UPI -->
                            <div class="payment-option selected" onclick="selectPayment(this, 'upi')">
                                <div class="payment-icon-wrapper upi">
                                    <i class="fas fa-mobile-alt"></i>
                                </div>
                                <div class="payment-info">
                                    <div class="payment-name">UPI</div>
                                    <div class="payment-desc">Google Pay, PhonePe, Paytm & more</div>
                                </div>
                                <div class="payment-badge">Popular</div>
                            </div>

                            <!-- Credit/Debit Card -->
                            <div class="payment-option" onclick="selectPayment(this, 'card')">
                                <div class="payment-icon-wrapper card">
                                    <i class="fas fa-credit-card"></i>
                                </div>
                                <div class="payment-info">
                                    <div class="payment-name">Credit / Debit Card</div>
                                    <div class="payment-desc">Visa, Mastercard, Rupay & more</div>
                                </div>
                            </div>

                            <!-- Digital Wallet -->
                            <div class="payment-option" onclick="selectPayment(this, 'wallet')">
                                <div class="payment-icon-wrapper wallet">
                                    <i class="fas fa-wallet"></i>
                                </div>
                                <div class="payment-info">
                                    <div class="payment-name">Digital Wallet</div>
                                    <div class="payment-desc">Paytm, Amazon Pay, Mobikwik</div>
                                </div>
                            </div>

                            <!-- Net Banking -->
                            <div class="payment-option" onclick="selectPayment(this, 'netbanking')">
                                <div class="payment-icon-wrapper netbanking">
                                    <i class="fas fa-university"></i>
                                </div>
                                <div class="payment-info">
                                    <div class="payment-name">Net Banking</div>
                                    <div class="payment-desc">All major banks supported</div>
                                </div>
                            </div>

                            <!-- Cash on Delivery -->
                            <div class="payment-option" onclick="selectPayment(this, 'cod')">
                                <div class="payment-icon-wrapper cod">
                                    <i class="fas fa-money-bill-wave"></i>
                                </div>
                                <div class="payment-info">
                                    <div class="payment-name">Cash on Delivery</div>
                                    <div class="payment-desc">Pay when your order arrives</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Right Column: Order Summary -->
                <div class="order-summary">
                    <h3 class="summary-header">Order Summary</h3>
                    
                    <div class="summary-items">
                        <div class="summary-item">
                            <div>
                                <div class="item-name">Spicy Chicken Pizza</div>
                                <div class="item-quantity">Quantity: 2</div>
                            </div>
                            <div class="item-price">₹599</div>
                        </div>
                        
                        <div class="summary-item">
                            <div>
                                <div class="item-name">Garlic Breadsticks</div>
                                <div class="item-quantity">Quantity: 1</div>
                            </div>
                            <div class="item-price">₹199</div>
                        </div>
                        
                        <div class="summary-item">
                            <div>
                                <div class="item-name">Chocolate Brownie</div>
                                <div class="item-quantity">Quantity: 2</div>
                            </div>
                            <div class="item-price">₹298</div>
                        </div>
                    </div>

                    <div class="summary-total">
                        <div class="total-row">
                            <span>Subtotal</span>
                            <span>₹1,096</span>
                        </div>
                        <div class="total-row">
                            <span>Delivery Fee</span>
                            <span>₹49</span>
                        </div>
                        <div class="total-row">
                            <span>Taxes & Charges</span>
                            <span>₹137</span>
                        </div>
                        <div class="total-row">
                            <span>Discount</span>
                            <span style="color: var(--success);">-₹150</span>
                        </div>
                        <div class="total-row">
                            <span>Total Amount</span>
                            <span>₹1,132</span>
                        </div>
                    </div>

                    <button class="checkout-btn" onclick="proceedToCheckout()">
                       
                    <a href="OrderConfirmation.html" class="checkout-btn"></a>
                     <i class="fas fa-lock"></i>
                        Place Order
                        <i class="fas fa-arrow-right"></i>
                    </button>

                    <div class="security-badge">
                        <i class="fas fa-shield-alt"></i>
                        <span>Secure & Encrypted Payment</span>
                    </div>
                </div>
            </div>
        </main>

        <!-- Footer -->
        <footer class="footer">
            <div class="footer-content">
                <div class="footer-grid">
                    <div class="footer-links">
                        <div class="footer-logo">
                            <div class="footer-logo-icon">🍽️</div>
                            <div class="logo-text">Flavour<span>Lab</span></div>
                        </div>
                        <p style="color: var(--gray); margin-top: 1rem;">
                            Delivering delicious moments straight to your doorstep.
                        </p>
                    </div>
                    
                    <div class="footer-links">
                        <h4>Quick Links</h4>
                        <ul>
                            <li><a href="index.jsp">Home</a></li>
                            <li><a href="#">Menu</a></li>
                            <li><a href="#">About Us</a></li>
                            <li><a href="#">Contact</a></li>
                        </ul>
                    </div>
                    
                    <div class="footer-links">
                        <h4>Support</h4>
                        <ul>
                            <li><a href="#">Help Center</a></li>
                            <li><a href="#">FAQs</a></li>
                            <li><a href="#">Terms of Service</a></li>
                            <li><a href="#">Privacy Policy</a></li>
                        </ul>
                    </div>
                    
                    <div class="footer-links">
                        <h4>Contact Us</h4>
                        <ul>
                            <li><a href="#"><i class="fas fa-phone" style="margin-right: 0.5rem;"></i> +91 9876543210</a></li>
                            <li><a href="#"><i class="fas fa-envelope" style="margin-right: 0.5rem;"></i> support@flavourlab.com</a></li>
                        </ul>
                    </div>
                </div>
                
                <div class="footer-bottom">
                    <p>&copy; 2024 FlavourLab. All rights reserved. Made with ❤️ for food lovers.</p>
                </div>
            </div>
        </footer>
    </div>

    <script>
        // Payment Selection
        function selectPayment(element, method) {
            document.querySelectorAll('.payment-option').forEach(opt => {
                opt.classList.remove('selected');
            });
            element.classList.add('selected');
            
            // Handle card details if needed
            if (method === 'card') {
                showCardDetails();
            }
        }

        function showCardDetails() {
            // Implementation for showing card details form
            console.log('Showing card details form');
        }

        // Form Validation and Submission
        function proceedToCheckout() {
            // Basic form validation
            const requiredFields = document.querySelectorAll('[required]');
            let isValid = true;
            
            requiredFields.forEach(field => {
                if (!field.value.trim()) {
                    field.style.borderColor = 'var(--danger)';
                    isValid = false;
                } else {
                    field.style.borderColor = '';
                }
            });
            
            if (isValid) {
                // Get selected payment method
                const selectedPayment = document.querySelector('.payment-option.selected .payment-name').textContent;
                
                // Show loading state
                const btn = document.querySelector('.checkout-btn');
                const originalHTML = btn.innerHTML;
                btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
                btn.disabled = true;
                
                // Simulate API call
                setTimeout(() => {
                    // Redirect to confirmation page
                    window.location.href = 'OrderConfirmation.html';
                }, 1500);
            } else {
                alert('Please fill in all required fields marked with *');
            }
        }

        // Form input interactions
        document.addEventListener('DOMContentLoaded', function() {
            // Add focus effects to form inputs
            const inputs = document.querySelectorAll('.form-input');
            inputs.forEach(input => {
                input.addEventListener('focus', function() {
                    this.parentElement.style.transform = 'translateY(-2px)';
                });
                
                input.addEventListener('blur', function() {
                    this.parentElement.style.transform = 'translateY(0)';
                });
            });
            
            // PIN code validation
            const pincodeInput = document.querySelector('input[placeholder="Enter PIN code"]');
            if (pincodeInput) {
                pincodeInput.addEventListener('input', function(e) {
                    this.value = this.value.replace(/\D/g, '').slice(0, 6);
                });
            }
            
            // Phone number formatting
            const phoneInput = document.querySelector('input[placeholder="Enter phone number"]');
            if (phoneInput) {
                phoneInput.addEventListener('input', function(e) {
                    this.value = this.value.replace(/\D/g, '').slice(0, 10);
                });
            }
        });

        // Smooth scrolling for anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function(e) {
                e.preventDefault();
                const targetId = this.getAttribute('href');
                if (targetId !== '#') {
                    const targetElement = document.querySelector(targetId);
                    if (targetElement) {
                        targetElement.scrollIntoView({
                            behavior: 'smooth',
                            block: 'start'
                        });
                    }
                }
            });
        });
    </script>
</body>
</html>