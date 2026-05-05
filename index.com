<!DOCTYPE html>
<html lang="hi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JK Enterprise - Building Materials</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            overflow: hidden;
        }
        
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px 20px;
            text-align: center;
        }
        
        .header h1 {
            font-size: 2.5em;
            margin-bottom: 10px;
        }
        
        .header p {
            font-size: 1.1em;
            opacity: 0.9;
        }
        
        .main-content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            padding: 40px;
        }
        
        .section {
            background: #f8f9fa;
            padding: 25px;
            border-radius: 10px;
            border-left: 5px solid #667eea;
        }
        
        .section h2 {
            color: #333;
            margin-bottom: 20px;
            font-size: 1.5em;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 600;
        }
        
        input, select, textarea {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 1em;
            transition: border-color 0.3s;
        }
        
        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 5px rgba(102, 126, 234, 0.3);
        }
        
        button {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 8px;
            font-size: 1em;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s;
            width: 100%;
        }
        
        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .calculator-result {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-top: 20px;
            border: 2px solid #667eea;
        }
        
        .calculator-result h3 {
            color: #667eea;
            margin-bottom: 15px;
        }
        
        .result-item {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #eee;
            color: #333;
        }
        
        .result-item:last-child {
            border-bottom: none;
        }
        
        .result-item .label {
            font-weight: 600;
        }
        
        .result-item .value {
            color: #667eea;
            font-weight: 600;
        }
        
        .total-price {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px;
            border-radius: 8px;
            margin-top: 15px;
            text-align: center;
            font-size: 1.3em;
            font-weight: 600;
        }
        
        .group-badge {
            background: #ffc107;
            color: #333;
            padding: 8px 12px;
            border-radius: 5px;
            font-size: 0.9em;
            margin-top: 10px;
            font-weight: 600;
        }
        
        .group-discount {
            background: #28a745;
            color: white;
            padding: 10px;
            border-radius: 5px;
            margin-top: 10px;
            text-align: center;
            font-weight: 600;
        }
        
        .quote-section {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-top: 20px;
            border: 2px solid #28a745;
        }
        
        .quote-section h3 {
            color: #28a745;
            margin-bottom: 15px;
        }
        
        .quote-item {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            color: #333;
        }
        
        @media (max-width: 768px) {
            .main-content {
                grid-template-columns: 1fr;
            }
            
            .header h1 {
                font-size: 1.8em;
            }
        }
        
        .admin-link {
            position: fixed;
            bottom: 20px;
            right: 20px;
            background: #ff6b6b;
            color: white;
            padding: 12px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🏗️ JK Enterprise</h1>
            <p>Building Materials - Quality Construction Solutions</p>
        </div>
        
        <div class="main-content">
            <!-- Left Section: Calculator -->
            <div>
                <div class="section">
                    <h2>📐 Material Calculator</h2>
                    
                    <div class="form-group">
                        <label>Project Type:</label>
                        <select id="projectType" onchange="calculateMaterials()">
                            <option value="residential">Residential</option>
                            <option value="commercial">Commercial</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label>Plot Area (sq ft):</label>
                        <input type="number" id="plotArea" placeholder="Enter plot area" onchange="calculateMaterials()" min="100">
                    </div>
                    
                    <div id="calculatorResult"></div>
                </div>
                
                <div class="section" style="margin-top: 20px;">
                    <h2>👥 Group Ordering</h2>
                    <p style="color: #666; margin-bottom: 15px;">Join a group with other builders to get bigger discounts!</p>
                    
                    <div class="form-group">
                        <label>Group Code (Optional):</label>
                        <input type="text" id="groupCode" placeholder="Enter group code or leave empty">
                    </div>
                    
                    <div class="form-group">
                        <label>Create New Group?</label>
                        <input type="text" id="groupName" placeholder="Group name (for new group)" onchange="updateQuote()">
                    </div>
                    
                    <div id="groupInfo"></div>
                </div>
            </div>
            
            <!-- Right Section: Order Form -->
            <div>
                <div class="section">
                    <h2>📋 Your Order</h2>
                    
                    <div id="quoteDisplay"></div>
                    
                    <div style="margin-top: 30px; border-top: 2px solid #ddd; padding-top: 20px;">
                        <h3 style="margin-bottom: 15px;">📞 Your Details</h3>
                        
                        <div class="form-group">
                            <label>Builder Name:</label>
                            <input type="text" id="builderName" placeholder="Enter your name">
                        </div>
                        
                        <div class="form-group">
                            <label>Phone Number:</label>
                            <input type="tel" id="phone" placeholder="Enter phone number">
                        </div>
                        
                        <div class="form-group">
                            <label>Email (Optional):</label>
                            <input type="email" id="email" placeholder="Enter email">
                        </div>
                        
                        <div class="form-group">
                            <label>Address:</label>
                            <textarea id="address" placeholder="Enter complete address" rows="3"></textarea>
                        </div>
                        
                        <button onclick="placeOrder()">🚀 Place Order on WhatsApp</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <a href="admin.html" class="admin-link">⚙️ Admin Panel</a>
    
    <script>
        // Default prices (will load from localStorage if admin updated)
        const defaultPrices = {
            ironRodKg: 90,      // ₹ per kg
            ironPipeKg: 85,     // ₹ per kg
            cementBag: 350,     // ₹ per 50kg bag
            cementWeight: 50,   // kg per bag
            blockPiece: 10,     // ₹ per piece
            sandPerCubicMeter: 500  // ₹ per cubic meter
        };
        
        // Material calculation per 1000 sq ft
        const materialFormula = {
            residential: {
                ironKg: 3000,           // kg
                cementBags: 100,        // bags
                blockPieces: 3000,      // pieces
                sandCubicMeter: 50      // cubic meter
            },
            commercial: {
                ironKg: 5000,           // kg
                cementBags: 150,        // bags
                blockPieces: 5000,      // pieces
                sandCubicMeter: 80      // cubic meter
            }
        };
        
        // Group discount structure
        const groupDiscounts = {
            1: 0,      // Single order
            2: 5,      // 2-3 builders
            3: 5,
            4: 10,     // 4-5 builders
            5: 10,
            6: 15,     // 6-7 builders
            7: 15,
            8: 20      // 8+ builders
        };
        
        // Load prices from localStorage
        function loadPrices() {
            const saved = localStorage.getItem('jkPrices');
            if (saved) {
                return JSON.parse(saved);
            }
            return defaultPrices;
        }
        
        let prices = loadPrices();
        
        function calculateMaterials() {
            const plotArea = parseFloat(document.getElementById('plotArea').value) || 0;
            const projectType = document.getElementById('projectType').value;
            
            if (plotArea < 100) {
                document.getElementById('calculatorResult').innerHTML = '<p style="color: #ff6b6b;">Please enter a valid plot area (minimum 100 sq ft)</p>';
                return;
            }
            
            const formula = materialFormula[projectType];
            const multiplier = plotArea / 1000;
            
            const materials = {
                iron: Math.ceil(formula.ironKg * multiplier),
                cement: Math.ceil(formula.cementBags * multiplier),
                blocks: Math.ceil(formula.blockPieces * multiplier),
                sand: Math.ceil(formula.sandCubicMeter * multiplier)
            };
            
            // Calculate costs
            const costs = {
                iron: materials.iron * prices.ironRodKg,
                cement: materials.cement * prices.cementBag,
                blocks: materials.blocks * prices.blockPiece,
                sand: materials.sand * prices.sandPerCubicMeter
            };
            
            let html = `
                <div class="calculator-result">
                    <h3>✅ Materials Needed for ${plotArea} sq ft (${projectType.toUpperCase()})</h3>
                    <div class="result-item">
                        <span class="label">🔧 Iron Rod:</span>
                        <span class="value">${materials.iron} kg - ₹${costs.iron.toLocaleString('en-IN')}</span>
                    </div>
                    <div class="result-item">
                        <span class="label">🛢️ Cement:</span>
                        <span class="value">${materials.cement} bags (${materials.cement * prices.cementWeight}kg) - ₹${costs.cement.toLocaleString('en-IN')}</span>
                    </div>
                    <div class="result-item">
                        <span class="label">🧱 Blocks:</span>
                        <span class="value">${materials.blocks} pieces - ₹${costs.blocks.toLocaleString('en-IN')}</span>
                    </div>
                    <div class="result-item">
                        <span class="label">🏜️ Sand:</span>
                        <span class="value">${materials.sand} cubic meter - ₹${costs.sand.toLocaleString('en-IN')}</span>
                    </div>
                    <div class="total-price">
                        Subtotal: ₹${(costs.iron + costs.cement + costs.blocks + costs.sand).toLocaleString('en-IN')}
                    </div>
                </div>
            `;
            
            document.getElementById('calculatorResult').innerHTML = html;
            updateQuote();
        }
        
        function updateQuote() {
            const plotArea = parseFloat(document.getElementById('plotArea').value) || 0;
            const projectType = document.getElementById('projectType').value;
            const groupName = document.getElementById('groupName').value;
            const groupCode = document.getElementById('groupCode').value;
            
            if (plotArea < 100) {
                document.getElementById('quoteDisplay').innerHTML = '<p style="color: #ff6b6b;">Enter plot area to see quote</p>';
                return;
            }
            
            const formula = materialFormula[projectType];
            const multiplier = plotArea / 1000;
            
            const materials = {
                iron: Math.ceil(formula.ironKg * multiplier),
                cement: Math.ceil(formula.cementBags * multiplier),
                blocks: Math.ceil(formula.blockPieces * multiplier),
                sand: Math.ceil(formula.sandCubicMeter * multiplier)
            };
            
            const costs = {
                iron: materials.iron * prices.ironRodKg,
                cement: materials.cement * prices.cementBag,
                blocks: materials.blocks * prices.blockPiece,
                sand: materials.sand * prices.sandPerCubicMeter
            };
            
            let subtotal = costs.iron + costs.cement + costs.blocks + costs.sand;
            let discount = 0;
            let discountPercent = 0;
            
            // Apply group discount
            if (groupCode || groupName) {
                discountPercent = groupDiscounts[2] || 5; // Default 5% for groups
            }
            
            discount = Math.ceil(subtotal * discountPercent / 100);
            let total = subtotal - discount;
            
            let html = `
                <div class="quote-section">
                    <h3>📄 Order Quote</h3>
                    <div class="quote-item">
                        <span>Iron Rod (${materials.iron} kg):</span>
                        <span>₹${costs.iron.toLocaleString('en-IN')}</span>
                    </div>
                    <div class="quote-item">
                        <span>Cement (${materials.cement} bags):</span>
                        <span>₹${costs.cement.toLocaleString('en-IN')}</span>
                    </div>
                    <div class="quote-item">
                        <span>Blocks (${materials.blocks} pieces):</span>
                        <span>₹${costs.blocks.toLocaleString('en-IN')}</span>
                    </div>
                    <div class="quote-item">
                        <span>Sand (${materials.sand} cu.m):</span>
                        <span>₹${costs.sand.toLocaleString('en-IN')}</span>
                    </div>
                    <div style="border-top: 2px solid #ddd; margin-top: 10px; padding-top: 10px;">
                        <div class="quote-item">
                            <span style="font-weight: 600;">Subtotal:</span>
                            <span style="font-weight: 600;">₹${subtotal.toLocaleString('en-IN')}</span>
                        </div>
            `;
            
            if (discount > 0) {
                html += `
                    <div class="quote-item">
                        <span style="color: #28a745; font-weight: 600;">Discount (${discountPercent}%):</span>
                        <span style="color: #28a745; font-weight: 600;">-₹${discount.toLocaleString('en-IN')}</span>
                    </div>
                `;
            }
            
            html += `
                        <div style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 12px; border-radius: 5px; margin-top: 10px; text-align: center; font-size: 1.2em; font-weight: 600;">
                            Total: ₹${total.toLocaleString('en-IN')}
                        </div>
                    </div>
                </div>
            `;
            
            if (groupCode || groupName) {
                html += `<div class="group-discount">✅ Group Discount Applied: ${discountPercent}%</div>`;
            }
            
            document.getElementById('quoteDisplay').innerHTML = html;
        }
        
        function placeOrder() {
            const builderName = document.getElementById('builderName').value;
            const phone = document.getElementById('phone').value;
            const email = document.getElementById('email').value;
            const address = document.getElementById('address').value;
            const plotArea = document.getElementById('plotArea').value;
            const projectType = document.getElementById('projectType').value;
            const groupCode = document.getElementById('groupCode').value;
            const groupName = document.getElementById('groupName').value;
            
            if (!builderName || !phone || !address || !plotArea) {
                alert('Please fill all required fields!');
                return;
            }
            
            const formula = materialFormula[projectType];
            const multiplier = plotArea / 1000;
            
            const materials = {
                iron: Math.ceil(formula.ironKg * multiplier),
                cement: Math.ceil(formula.cementBags * multiplier),
                blocks: Math.ceil(formula.blockPieces * multiplier),
                sand: Math.ceil(formula.sandCubicMeter * multiplier)
            };
            
            const costs = {
                iron: materials.iron * prices.ironRodKg,
                cement: materials.cement * prices.cementBag,
                blocks: materials.blocks * prices.blockPiece,
                sand: materials.sand * prices.sandPerCubicMeter
            };
            
            let subtotal = costs.iron + costs.cement + costs.blocks + costs.sand;
            let discount = 0;
            let discountPercent = 0;
            
            if (groupCode || groupName) {
                discountPercent = groupDiscounts[2] || 5;
            }
            
            discount = Math.ceil(subtotal * discountPercent / 100);
            let total = subtotal - discount;
            
            // Generate bill
            let billMessage = `
*JK ENTERPRISE - ORDER BILL*

📋 *ORDER DETAILS*
Builder: ${builderName}
Email: ${email || 'N/A'}
Phone: ${phone}
Address: ${address}

🏗️ *PROJECT DETAILS*
Project Type: ${projectType.toUpperCase()}
Plot Area: ${plotArea} sq ft

📦 *MATERIALS REQUIRED*
🔧 Iron Rod: ${materials.iron} kg @ ₹${prices.ironRodKg}/kg = ₹${costs.iron.toLocaleString('en-IN')}
🛢️ Cement: ${materials.cement} bags (${materials.cement * prices.cementWeight}kg) @ ₹${prices.cementBag}/bag = ₹${costs.cement.toLocaleString('en-IN')}
🧱 Blocks: ${materials.blocks} pieces @ ₹${prices.blockPiece}/piece = ₹${costs.blocks.toLocaleString('en-IN')}
🏜️ Sand: ${materials.sand} cubic meter @ ₹${prices.sandPerCubicMeter}/cu.m = ₹${costs.sand.toLocaleString('en-IN')}

💰 *PRICING*
Subtotal: ₹${subtotal.toLocaleString('en-IN')}
${discount > 0 ? `Discount (${discountPercent}%): -₹${discount.toLocaleString('en-IN')}` : ''}
*Total: ₹${total.toLocaleString('en-IN')}*

${groupCode ? `Group Code: ${groupCode}` : ''}
${groupName ? `Group: ${groupName}` : ''}

✅ Thank you for choosing JK Enterprise!
📞 For any queries, contact us directly.
`;
            
            // Send via WhatsApp
            const whatsappNumber = '918760013333';
            const encodedMessage = encodeURIComponent(billMessage);
            const whatsappUrl = `https://wa.me/${whatsappNumber}?text=${encodedMessage}`;
            
            window.open(whatsappUrl, '_blank');
            
            // Show bill in alert
            alert('Order sent successfully! Your bill:\n\n' + billMessage);
        }
        
        // Initialize on load
        window.addEventListener('load', function() {
            prices = loadPrices();
        });
    </script>
</body>
</html>
