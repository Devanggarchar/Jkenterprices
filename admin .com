<!DOCTYPE html>
<html lang="hi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JK Enterprise - Admin Panel</title>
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
            max-width: 1000px;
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
            font-size: 2em;
            margin-bottom: 10px;
        }
        
        .header p {
            font-size: 0.95em;
            opacity: 0.9;
        }
        
        .content {
            padding: 40px;
        }
        
        .section {
            margin-bottom: 40px;
        }
        
        .section h2 {
            color: #333;
            margin-bottom: 25px;
            font-size: 1.5em;
            border-bottom: 3px solid #667eea;
            padding-bottom: 10px;
        }
        
        .price-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }
        
        .price-item {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            border-left: 5px solid #667eea;
        }
        
        .price-item label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 600;
            font-size: 0.95em;
        }
        
        .price-item input {
            width: 100%;
            padding: 10px;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 1em;
            transition: border-color 0.3s;
        }
        
        .price-item input:focus {
            outline: none;
            border-color: #667eea;
        }
        
        .currency {
            color: #667eea;
            font-weight: 600;
            font-size: 1.1em;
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
            margin-top: 20px;
        }
        
        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .success-message {
            background: #28a745;
            color: white;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: none;
        }
        
        .error-message {
            background: #dc3545;
            color: white;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: none;
        }
        
        .button-group {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        
        .btn-secondary {
            background: #6c757d;
        }
        
        .btn-danger {
            background: #dc3545;
        }
        
        .info-box {
            background: #e7f3ff;
            border-left: 5px solid #2196F3;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 5px;
            color: #333;
        }
        
        .info-box strong {
            color: #2196F3;
        }
        
        .tab-buttons {
            display: flex;
            gap: 10px;
            margin-bottom: 30px;
        }
        
        .tab-btn {
            padding: 10px 20px;
            border: 2px solid #ddd;
            background: white;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .tab-btn.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-color: #667eea;
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            padding: 10px 20px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: 600;
        }
        
        .back-link:hover {
            background: #5a6268;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        
        th {
            background: #f8f9fa;
            font-weight: 600;
            color: #333;
        }
        
        tr:hover {
            background: #f8f9fa;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>⚙️ JK Enterprise - Admin Panel</h1>
            <p>Manage Prices, Orders & Business Settings</p>
        </div>
        
        <div class="content">
            <a href="index.html" class="back-link">← Back to Store</a>
            
            <div class="success-message" id="successMsg"></div>
            <div class="error-message" id="errorMsg"></div>
            
            <!-- Tab Navigation -->
            <div class="tab-buttons">
                <button class="tab-btn active" onclick="switchTab('prices')">💰 Prices</button>
                <button class="tab-btn" onclick="switchTab('orders')">📦 Orders</button>
                <button class="tab-btn" onclick="switchTab('settings')">⚙️ Settings</button>
            </div>
            
            <!-- Tab 1: Prices -->
            <div class="tab-content active" id="prices">
                <h2>💰 Update Material Prices</h2>
                
                <div class="info-box">
                    <strong>ℹ️ Note:</strong> Update prices daily based on market rates. Changes will reflect immediately on the website.
                </div>
                
                <div class="price-grid">
                    <div class="price-item">
                        <label>🔧 Iron Rod (per kg)</label>
                        <div style="display: flex; align-items: center;">
                            <span class="currency">₹</span>
                            <input type="number" id="ironRodKg" placeholder="90" step="1" min="0">
                        </div>
                    </div>
                    
                    <div class="price-item">
                        <label>🛢️ Iron Pipe (per kg)</label>
                        <div style="display: flex; align-items: center;">
                            <span class="currency">₹</span>
                            <input type="number" id="ironPipeKg" placeholder="85" step="1" min="0">
                        </div>
                    </div>
                    
                    <div class="price-item">
                        <label>🛢️ Cement Bag Weight (kg)</label>
                        <input type="number" id="cementWeight" placeholder="50" step="1" min="10" max="100">
                    </div>
                    
                    <div class="price-item">
                        <label>🛢️ Cement (per bag)</label>
                        <div style="display: flex; align-items: center;">
                            <span class="currency">₹</span>
                            <input type="number" id="cementBag" placeholder="350" step="1" min="0">
                        </div>
                    </div>
                    
                    <div class="price-item">
                        <label>🧱 Concrete Block (per piece)</label>
                        <div style="display: flex; align-items: center;">
                            <span class="currency">₹</span>
                            <input type="number" id="blockPiece" placeholder="10" step="0.5" min="0">
                        </div>
                    </div>
                    
                    <div class="price-item">
                        <label>🏜️ Sand (per cubic meter)</label>
                        <div style="display: flex; align-items: center;">
                            <span class="currency">₹</span>
                            <input type="number" id="sandPerCubicMeter" placeholder="500" step="10" min="0">
                        </div>
                    </div>
                </div>
                
                <div class="button-group">
                    <button onclick="savePrices()">💾 Save Prices</button>
                    <button class="btn-secondary" onclick="loadCurrentPrices()">🔄 Reload Current</button>
                </div>
            </div>
            
            <!-- Tab 2: Orders -->
            <div class="tab-content" id="orders">
                <h2>📦 Orders Received</h2>
                
                <div class="info-box">
                    <strong>ℹ️ Note:</strong> Orders are automatically sent to WhatsApp. This section shows order logs and history.
                </div>
                
                <p style="color: #666; margin: 20px 0;">
                    ✅ Orders received on WhatsApp (8760013333) will appear here automatically.
                </p>
                
                <table>
                    <thead>
                        <tr>
                            <th>Date</th>
                            <th>Builder Name</th>
                            <th>Total Amount</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody id="ordersTable">
                        <tr>
                            <td colspan="4" style="text-align: center; color: #999;">No orders yet. Orders will appear here.</td>
                        </tr>
                    </tbody>
                </table>
            </div>
            
            <!-- Tab 3: Settings -->
            <div class="tab-content" id="settings">
                <h2>⚙️ Business Settings</h2>
                
                <div style="background: #f8f9fa; padding: 20px; border-radius: 10px; margin-bottom: 20px;">
                    <h3 style="color: #333; margin-bottom: 15px;">📞 Contact Information</h3>
                    
                    <div class="price-item">
                        <label>WhatsApp Number (for orders):</label>
                        <input type="tel" id="whatsappNumber" value="918760013333" disabled style="background: #f0f0f0;">
                        <small style="color: #999; display: block; margin-top: 5px;">Contact developer to change</small>
                    </div>
                </div>
                
                <div style="background: #f8f9fa; padding: 20px; border-radius: 10px; margin-bottom: 20px;">
                    <h3 style="color: #333; margin-bottom: 15px;">🎯 Material Formula (per 1000 sq ft)</h3>
                    
                    <h4 style="color: #667eea; margin-top: 20px; margin-bottom: 10px;">Residential:</h4>
                    <div class="price-grid" style="grid-template-columns: repeat(2, 1fr);">
                        <div class="price-item">
                            <label>Iron (kg):</label>
                            <input type="number" id="residentialIron" value="3000" min="0">
                        </div>
                        <div class="price-item">
                            <label>Cement (bags):</label>
                            <input type="number" id="residentialCement" value="100" min="0">
                        </div>
                        <div class="price-item">
                            <label>Blocks (pieces):</label>
                            <input type="number" id="residentialBlocks" value="3000" min="0">
                        </div>
                        <div class="price-item">
                            <label>Sand (cu.m):</label>
                            <input type="number" id="residentialSand" value="50" min="0">
                        </div>
                    </div>
                    
                    <h4 style="color: #667eea; margin-top: 20px; margin-bottom: 10px;">Commercial:</h4>
                    <div class="price-grid" style="grid-template-columns: repeat(2, 1fr);">
                        <div class="price-item">
                            <label>Iron (kg):</label>
                            <input type="number" id="commercialIron" value="5000" min="0">
                        </div>
                        <div class="price-item">
                            <label>Cement (bags):</label>
                            <input type="number" id="commercialCement" value="150" min="0">
                        </div>
                        <div class="price-item">
                            <label>Blocks (pieces):</label>
                            <input type="number" id="commercialBlocks" value="5000" min="0">
                        </div>
                        <div class="price-item">
                            <label>Sand (cu.m):</label>
                            <input type="number" id="commercialSand" value="80" min="0">
                        </div>
                    </div>
                    
                    <button onclick="saveFormulas()" style="margin-top: 20px;">💾 Save Formulas</button>
                </div>
                
                <div style="background: #f8f9fa; padding: 20px; border-radius: 10px;">
                    <h3 style="color: #333; margin-bottom: 15px;">🔐 Data Management</h3>
                    <button class="btn-danger" onclick="if(confirm('Are you sure? This will delete all saved data.')) { localStorage.clear(); alert('Data cleared!'); location.reload(); }">🗑️ Clear All Data</button>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        function switchTab(tabName) {
            // Hide all tabs
            document.querySelectorAll('.tab-content').forEach(tab => {
                tab.classList.remove('active');
            });
            
            // Remove active from all buttons
            document.querySelectorAll('.tab-btn').forEach(btn => {
                btn.classList.remove('active');
            });
            
            // Show selected tab
            document.getElementById(tabName).classList.add('active');
            
            // Add active to clicked button
            event.target.classList.add('active');
            
            if (tabName === 'orders') {
                loadOrders();
            }
        }
        
        function showMessage(type, message) {
            const msgId = type === 'success' ? 'successMsg' : 'errorMsg';
            const msgElement = document.getElementById(msgId);
            msgElement.textContent = message;
            msgElement.style.display = 'block';
            
            setTimeout(() => {
                msgElement.style.display = 'none';
            }, 3000);
        }
        
        function loadCurrentPrices() {
            const saved = localStorage.getItem('jkPrices');
            if (saved) {
                const prices = JSON.parse(saved);
                document.getElementById('ironRodKg').value = prices.ironRodKg;
                document.getElementById('ironPipeKg').value = prices.ironPipeKg;
                document.getElementById('cementWeight').value = prices.cementWeight;
                document.getElementById('cementBag').value = prices.cementBag;
                document.getElementById('blockPiece').value = prices.blockPiece;
                document.getElementById('sandPerCubicMeter').value = prices.sandPerCubicMeter;
            } else {
                // Load defaults
                document.getElementById('ironRodKg').value = 90;
                document.getElementById('ironPipeKg').value = 85;
                document.getElementById('cementWeight').value = 50;
                document.getElementById('cementBag').value = 350;
                document.getElementById('blockPiece').value = 10;
                document.getElementById('sandPerCubicMeter').value = 500;
            }
        }
        
        function savePrices() {
            const prices = {
                ironRodKg: parseFloat(document.getElementById('ironRodKg').value) || 90,
                ironPipeKg: parseFloat(document.getElementById('ironPipeKg').value) || 85,
                cementWeight: parseFloat(document.getElementById('cementWeight').value) || 50,
                cementBag: parseFloat(document.getElementById('cementBag').value) || 350,
                blockPiece: parseFloat(document.getElementById('blockPiece').value) || 10,
                sandPerCubicMeter: parseFloat(document.getElementById('sandPerCubicMeter').value) || 500
            };
            
            localStorage.setItem('jkPrices', JSON.stringify(prices));
            showMessage('success', '✅ Prices updated successfully!');
        }
        
        function saveFormulas() {
            const formulas = {
                residential: {
                    ironKg: parseFloat(document.getElementById('residentialIron').value) || 3000,
                    cementBags: parseFloat(document.getElementById('residentialCement').value) || 100,
                    blockPieces: parseFloat(document.getElementById('residentialBlocks').value) || 3000,
                    sandCubicMeter: parseFloat(document.getElementById('residentialSand').value) || 50
                },
                commercial: {
                    ironKg: parseFloat(document.getElementById('commercialIron').value) || 5000,
                    cementBags: parseFloat(document.getElementById('commercialCement').value) || 150,
                    blockPieces: parseFloat(document.getElementById('commercialBlocks').value) || 5000,
                    sandCubicMeter: parseFloat(document.getElementById('commercialSand').value) || 80
                }
            };
            
            localStorage.setItem('jkFormulas', JSON.stringify(formulas));
            showMessage('success', '✅ Formulas updated successfully!');
        }
        
        function loadOrders() {
            const orders = JSON.parse(localStorage.getItem('jkOrders')) || [];
            const tbody = document.getElementById('ordersTable');
            
            if (orders.length === 0) {
                tbody.innerHTML = '<tr><td colspan="4" style="text-align: center; color: #999;">No orders yet.</td></tr>';
                return;
            }
            
            tbody.innerHTML = orders.map(order => `
                <tr>
                    <td>${order.date}</td>
                    <td>${order.builderName}</td>
                    <td>₹${order.total.toLocaleString('en-IN')}</td>
                    <td><span style="background: #28a745; color: white; padding: 5px 10px; border-radius: 3px;">Sent</span></td>
                </tr>
            `).join('');
        }
        
        // Load prices on page load
        window.addEventListener('load', function() {
            loadCurrentPrices();
        });
    </script>
</body>
</html>
