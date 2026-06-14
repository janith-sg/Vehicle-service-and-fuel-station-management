<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Available Fuel Types</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #0D47A1;
            --primary-light: #2962FF;
            --primary-dark: #0D3B82;
            --accent: #29B6F6;
            --white: #FFFFFF;
            --light-blue: #E3F2FD;
            --text-dark: #263238;
            --text-medium: #546E7A;
            --border-radius: 12px;
            --shadow: 0 10px 30px rgba(13, 71, 161, 0.1);
            --transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body, html {
            height: 100%;
            font-family: 'Poppins', sans-serif;
            background-color: var(--light-blue);
            color: var(--text-dark);
        }
        
        /* Modern gradient background */
        .bg-gradient {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, #0D47A1 0%, #1976D2 50%, #0D47A1 100%);
            opacity: 0.95;
            z-index: -1;
        }
        
        /* Background pattern */
        .bg-pattern {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23ffffff' fill-opacity='0.05'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
            opacity: 0.5;
            z-index: -1;
        }
        
        .main-content {
            position: relative;
            z-index: 1;
            padding: 3rem 1.5rem;
            max-width: 1400px;
            margin: 0 auto;
        }
        
        /* Header section */
        .header {
            text-align: center;
            margin-bottom: 3rem;
            position: relative;
        }
        
        .header h1 {
            color: var(--black);
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            position: relative;
            display: inline-block;
        }
        
        .header h1::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: var(--accent);
            border-radius: 2px;
        }
        
        .header p {
            color: var(--black);
            max-width: 600px;
            margin: 0 auto;
            font-size: 1.1rem;
        }
        
        /* Fuel cards container */
        .card-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            margin-top: 1rem;
        }
        
        /* Fuel card styling */
        .fuel-card {
            background: var(--white);
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: var(--shadow);
            transition: var(--transition);
            position: relative;
        }
        
        .fuel-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(13, 71, 161, 0.15);
        }
        
        .fuel-card:hover .fuel-header {
            transform: translateY(-5px);
        }
        
        .fuel-header {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: var(--white);
            padding: 1.5rem;
            text-align: center;
            transition: var(--transition);
            position: relative;
        }
        
        .fuel-header::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, transparent, var(--accent), transparent);
        }
        
        .fuel-name {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 0.25rem;
            letter-spacing: 0.5px;
        }
        
        .fuel-details {
            padding: 1.5rem;
        }
        
        .fuel-info {
            display: flex;
            justify-content: space-between;
            padding: 0.75rem 0;
            border-bottom: 1px solid rgba(13, 71, 161, 0.1);
        }
        
        .fuel-info:last-child {
            border-bottom: none;
        }
        
        .info-label {
            color: var(--text-medium);
            font-weight: 500;
            font-size: 0.95rem;
        }
        
        .info-value {
            color: var(--text-dark);
            font-weight: 600;
            font-size: 0.95rem;
        }
        
        .price-value {
            color: var(--primary);
            font-weight: 700;
            font-size: 1.1rem;
        }
        
        .status-value {
            display: inline-block;
            padding: 0.25rem 0.75rem;
            border-radius: 100px;
            background-color: rgba(46, 213, 115, 0.15);
            color: #2ED573;
            font-weight: 600;
            font-size: 0.85rem;
        }
        
        .fuel-description {
            padding: 0.75rem 0;
            line-height: 1.6;
            color: var(--text-medium);
            font-size: 0.9rem;
        }
        
        .fuel-icon {
            position: absolute;
            top: 1rem;
            right: 1rem;
            width: 32px;
            height: 32px;
            opacity: 0.3;
        }
        
        /* Fuel type indicators */
        .fuel-indicator {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
        }
        
        .octane-92 {
            background: linear-gradient(90deg, #2962FF, #29B6F6);
        }
        
        .octane-95 {
            background: linear-gradient(90deg, #11998e, #38ef7d);
        }
        
        .super-petrol {
            background: linear-gradient(90deg, #FF416C, #FF4B2B);
        }
        
        /* Responsive adjustments */
        @media (max-width: 768px) {
            .header h1 {
                font-size: 2rem;
            }
            
            .card-container {
                grid-template-columns: 1fr;
            }
        }
        
        @media (min-width: 769px) and (max-width: 1024px) {
            .card-container {
                grid-template-columns: repeat(2, 1fr);
            }
        }
    </style>
</head>
<body>
    <div class="bg-gradient"></div>
    <div class="bg-pattern"></div>
    
    <div class="main-content">
        <div class="header">
            <h1>Available Fuel Types</h1>
            <p>Select from our range of high-quality fuels designed to optimize your vehicle's performance</p>
        </div>
        
        <div class="card-container">
            <!-- Lanka Petrol 92 Octane -->
            <div class="fuel-card">
                <div class="fuel-indicator octane-92"></div>
                <div class="fuel-header">
                    <div class="fuel-name">Lanka Petrol 92 Octane</div>
                </div>
                <div class="fuel-details">
                    <div class="fuel-info">
                        <span class="info-label">Price per Liter</span>
                        <span class="info-value price-value">Rs. 2000</span>
                    </div>
                    <div class="fuel-info">
                        <span class="info-label">Status</span>
                        <span class="status-value">Available</span>
                    </div>
                    <div class="fuel-info">
                        <span class="info-label">Supplier</span>
                        <span class="info-value">Ceypetco</span>
                    </div>
                    <div class="fuel-description">
                        Ideal for regular vehicles requiring 92 Octane fuel, providing stable combustion for reliable engine performance.
                    </div>
                </div>
            </div>
            
            
            
            
            
            
        </div>
    </div>
</body>
</html>