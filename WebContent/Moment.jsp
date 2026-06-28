<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Moment.js Utilities - Lumina Furniture</title>
    
    <!-- Importing Moment.js via CDN -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.29.4/moment.min.js"></script>
    
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            padding: 40px 20px; 
            line-height: 1.6; 
            background-color: #f8f9fa; 
        }
        .card { 
            background: white; 
            padding: 30px; 
            border-radius: 15px; 
            box-shadow: 0 4px 20px rgba(0,0,0,0.08); 
            max-width: 500px; 
            margin: auto; 
            border: 1px solid #eef2f3;
        }
        .card h2 {
            margin-top: 0;
            color: #1a1a1a;
            border-bottom: 2px solid #b45309;
            display: inline-block;
            padding-bottom: 5px;
            margin-bottom: 25px;
        }
        .feature { 
            margin-bottom: 20px; 
            padding-bottom: 15px; 
            border-bottom: 1px solid #f1f1f1; 
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .feature:last-child { border-bottom: none; }
        .label { font-weight: 600; color: #4b5563; font-size: 0.95rem; }
        .value { color: #b45309; font-family: 'Courier New', Courier, monospace; font-size: 1.1em; font-weight: bold; }
        .status { padding: 6px 12px; border-radius: 20px; font-size: 0.75rem; color: white; font-weight: bold; text-transform: uppercase; }
        .open { background: #10b981; }
        .closed { background: #ef4444; }
    </style>
</head>
<body>

    <div class="card">
        <h2 style="text-align:center">Store Operations</h2>
        
        <div class="feature">
            <span class="label">Current Time:</span>
            <span id="live-clock" class="value"></span>
        </div>

        <div class="feature">
            <span class="label">Showroom Status:</span>
            <span id="store-status"></span>
        </div>

        <div class="feature">
            <span class="label">Est. Delivery:</span>
            <span id="delivery-est" class="value"></span>
        </div>

        <div class="feature">
            <span class="label">Invoice Date:</span>
            <span id="custom-date" class="value"></span>
        </div>
    </div>

    <script>
        /**
         * Moment.js Logic for JSP Integration
         */
        function updateStoreUtilities() {
            // 1. Live Clock with AM/PM
            document.getElementById('live-clock').innerText = moment().format('hh:mm:ss A');

            // 2. Business Hours Logic (9:00 AM to 9:00 PM)
            const hour = moment().hour();
            const statusEl = document.getElementById('store-status');
            
            if (hour >= 9 && hour < 21) {
                statusEl.innerHTML = '<span class="status open">Open Now</span>';
            } else {
                statusEl.innerHTML = '<span class="status closed">Closed</span>';
            }

            // 3. Dynamic Delivery Estimation (Standard 7-day lead time)
            document.getElementById('delivery-est').innerText = moment().add(7, 'days').format('ddd, MMM Do');

            // 4. Localized Format for India
            document.getElementById('custom-date').innerText = moment().format('DD-MM-YYYY');
        }

        // Initialize and set interval for real-time updates
        setInterval(updateStoreUtilities, 1000);
        updateStoreUtilities();
    </script>
</body>
</html>
