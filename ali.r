<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Coffee Ali.r - Order Online</title>
  <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&family=Pacifico&display=swap" rel="stylesheet">
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { font-family:'Roboto', sans-serif; background:#f8f5f0; color:#333; }

    header { background:#6f4e37; color:white; text-align:center; padding:25px 0; font-family:'Pacifico', cursive; font-size:2.5rem; letter-spacing:2px; box-shadow:0 4px 8px rgba(0,0,0,0.2); }
    
    nav { display:flex; justify-content:center; gap:30px; background:#8b5e3c; padding:15px 0; font-weight:bold; }
    nav a { color:white; text-decoration:none; transition:0.3s; }
    nav a:hover { color:#f8c471; }

    .hero { display:flex; flex-direction:column; justify-content:center; align-items:center; height:80vh; background:url('https://images.unsplash.com/photo-1509042239860-f550ce710b93?fit=crop&w=1600&q=80'); background-size:cover; background-position:center; text-align:center; color:white; position:relative; }
    .hero::after { content:""; position:absolute; top:0; left:0; width:100%; height:100%; background: rgba(0,0,0,0.4); }
    .hero-content { position:relative; z-index:1; }
    .hero h1 { font-size:3rem; margin-bottom:15px; text-shadow:2px 2px 8px #000; }
    .hero p { font-size:1.3rem; margin-bottom:25px; text-shadow:1px 1px 6px #000; }

    .menu { padding:50px 20px; text-align:center; }
    .menu h2 { font-size:2.5rem; margin-bottom:40px; color:#6f4e37; }
    .coffee-items { display:grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap:25px; max-width:1200px; margin:0 auto; }
    .coffee-item { background:white; border-radius:15px; overflow:hidden; box-shadow:0 6px 20px rgba(0,0,0,0.15); transition:0.4s; cursor:pointer; }
    .coffee-item:hover { transform:translateY(-10px); box-shadow:0 10px 25px rgba(0,0,0,0.25); }
    .coffee-item img { width:100%; height:200px; object-fit:cover; }
    .coffee-item-content { padding:20px; }
    .coffee-item-content h3 { color:#6f4e37; margin-bottom:10px; font-size:1.3rem; }
    .coffee-item-content p { color:#555; font-size:0.95rem; line-height:1.4; }
    .coffee-item-content input { width:50px; padding:5px; margin-right:10px; }
    .coffee-item-content button { padding:8px 15px; background:#c49b76; border:none; color:white; border-radius:5px; cursor:pointer; transition:0.3s; }
    .coffee-item-content button:hover { background:#a67c52; }

    /* Cart */
    #cart { background:#f0e6dc; padding:30px 20px; max-width:800px; margin:40px auto; border-radius:10px; box-shadow:0 4px 15px rgba(0,0,0,0.1); }
    #cart h2 { text-align:center; margin-bottom:20px; color:#6f4e37; }
    #cart ul { list-style:none; margin-bottom:20px; }
    #cart li { padding:10px; display:flex; justify-content:space-between; border-bottom:1px solid #ddd; }
    #cart li:last-child { border:none; }
    #cart button { display:block; margin:0 auto; padding:10px 25px; background:#6f4e37; color:white; border:none; border-radius:5px; cursor:pointer; transition:0.3s; }
    #cart button:hover { background:#4b3223; }

    footer { background:#6f4e37; color:white; text-align:center; padding:25px 0; font-size:0.9rem; margin-top:40px; }

    @media(max-width:768px) { .hero h1{font-size:2.2rem;} .hero p{font-size:1.1rem;} nav{flex-direction:column; gap:15px;} }
  </style>
</head>
<body>

<header>Coffee Ali.r</header>

<nav>
  <a href="#home">Home</a>
  <a href="#menu">Menu</a>
  <a href="#cart">Cart</a>
</nav>

<section class="hero" id="home">
  <div class="hero-content">
    <h1>Welcome to Coffee Ali.r</h1>
    <p>Order your favorite coffee online!</p>
  </div>
</section>

<section class="menu" id="menu">
  <h2>Our Coffee Menu</h2>
  <div class="coffee-items">
    <div class="coffee-item">
      <img src="https://images.unsplash.com/photo-1511920170033-f8396924c348?fit=crop&w=400&q=80" alt="Espresso">
      <div class="coffee-item-content">
        <h3>Espresso</h3>
        <p>Strong and bold, the perfect pick-me-up.</p>
        <input type="number" min="1" value="1" class="qty">
        <button onclick="addToCart('Espresso', 250)">Add to Cart</button>
      </div>
    </div>
    <div class="coffee-item">
      <img src="https://images.unsplash.com/photo-1509042239860-f550ce710b93?fit=crop&w=400&q=80" alt="Cappuccino">
      <div class="coffee-item-content">
        <h3>Cappuccino</h3>
        <p>Creamy and rich, a classic favorite.</p>
        <input type="number" min="1" value="1" class="qty">
        <button onclick="addToCart('Cappuccino', 300)">Add to Cart</button>
      </div>
    </div>
    <div class="coffee-item">
      <img src="https://images.unsplash.com/photo-1529042410759-befb1204b468?fit=crop&w=400&q=80" alt="Latte">
      <div class="coffee-item-content">
        <h3>Latte</h3>
        <p>Soft and milky, perfect to relax your day.</p>
        <input type="number" min="1" value="1" class="qty">
        <button onclick="addToCart('Latte', 350)">Add to Cart</button>
      </div>
    </div>
  </div>
</section>

<section id="cart">
  <h2>Your Cart</h2>
  <ul id="cart-items"></ul>
  <p style="text-align:center; font-weight:bold;">Total: Rs <span id="total">0</span></p>
  <button onclick="checkout()">Checkout</button>
</section>

<footer>&copy; 2026 Coffee Ali.r | awanaliraza379@gmail.com. | +92 320 5812190</footer>

<script>
  let cart = [];
  function addToCart(name, price) {
    const qty = event.target.previousElementSibling.value;
    const existing = cart.find(item => item.name === name);
    if(existing) {
      existing.qty = parseInt(existing.qty) + parseInt(qty);
    } else {
      cart.push({name, price, qty: parseInt(qty)});
    }
    renderCart();
  }

  function renderCart() {
    const cartItems = document.getElementById('cart-items');
    const totalEl = document.getElementById('total');
    cartItems.innerHTML = '';
    let total = 0;
    cart.forEach(item => {
      total += item.price * item.qty;
      const li = document.createElement('li');
      li.textContent = `${item.name} x ${item.qty}`;
      const span = document.createElement('span');
      span.textContent = `Rs ${item.price * item.qty}`;
      li.appendChild(span);
      cartItems.appendChild(li);
    });
    totalEl.textContent = total;
  }

  function checkout() {
    if(cart.length === 0) {
      alert('Your cart is empty!');
      return;
    }
    alert('Thank you for your order! Total: Rs ' + document.getElementById('total').textContent);
    cart = [];
    renderCart();
  }
</script>

