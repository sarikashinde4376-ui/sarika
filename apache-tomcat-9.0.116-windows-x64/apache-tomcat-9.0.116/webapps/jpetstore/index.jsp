<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
    "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>Welcome to Paws & Claws 🐾</title>
  <style>
    /* Reset */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Georgia', 'Times New Roman', serif;
      overflow-x: hidden;
    }

    /* Fullscreen Welcome */
    .welcome-hero {
      min-height: 100vh;
      background: 
        linear-gradient(135deg, rgba(249, 228, 202, 0.95) 0%, rgba(197, 133, 81, 0.9) 100%),
        url('https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80') center/cover fixed;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      text-align: center;
      padding: 30px;
      position: relative;
    }

    /* Welcome Pets Scene */
    .pets-welcome {
      position: relative;
      max-width: 800px;
      margin-bottom: 60px;
    }

    .pets-group {
      display: flex;
      justify-content: center;
      align-items: flex-end;
      gap: 40px;
      flex-wrap: wrap;
      position: relative;
      z-index: 2;
    }

    .pet-character {
      animation: bounceWelcome 4s ease-in-out infinite;
      cursor: pointer;
      transition: transform 0.3s ease;
    }

    .pet-character:hover {
      transform: scale(1.1);
    }

    .dog-welcome {
      animation-delay: 0s;
    }

    .cat-welcome {
      animation-delay: 0.5s;
    }

    .bird-welcome {
      animation-delay: 1s;
      margin-top: 30px;
    }

    .pet-img {
      width: 180px;
      height: 180px;
      object-fit: cover;
      border-radius: 50%;
      border: 8px solid rgba(255,255,255,0.8);
      box-shadow: 0 20px 60px rgba(0,0,0,0.3);
    }

    /* Welcome Text */
    .welcome-text {
      max-width: 900px;
      z-index: 3;
      position: relative;
    }

    .welcome-text h1 {
      font-size: 3 em;
      color: #8b4513;
      margin-bottom: 20px;
      font-weight: 900;
      text-shadow: 3px 3px 10px rgba(255,255,255,0.8);
      letter-spacing: -1px;
      animation: welcomePulse 2s ease-in-out infinite;
    }

    .welcome-subtitle {
      font-size: 1.6em;
      color: #5f3d26;
      margin-bottom: 15px;
      font-weight: 400;
      font-style: italic;
      text-shadow: 2px 2px 8px rgba(255,255,255,0.7);
    }

    .welcome-varieties {
      font-size: 1.4em;
      color: #7c2d12;
      font-weight: 600;
      text-shadow: 1px 1px 5px rgba(255,255,255,0.8);
    }

    /* Floating Hearts */
    .hearts {
      position: absolute;
      width: 100%;
      height: 100%;
      pointer-events: none;
      z-index: 1;
    }

    .heart {
      position: absolute;
      color: #ff69b4;
      font-size: 20px;
      animation: floatHeart 4s linear infinite;
    }

    /* Enter Store Section */
    .enter-section {
      background: rgba(255,255,255,0.95);
      backdrop-filter: blur(15px);
      padding: 60px 40px;
      text-align: center;
      box-shadow: 0 -20px 60px rgba(0,0,0,0.1);
      margin-top: auto;
    }

    .enter-section h2 {
      color: #8b4513;
      font-size: 2em;
      margin-bottom: 25px;
      font-weight: 700;
    }

    .enter-btn {
      display: inline-block;
      background: linear-gradient(135deg, #ff8c42 0%, #ff6b35 50%, #e55a2b 100%);
      color: white;
      padding: 10px 10px;
      font-size: 1em;
      font-weight: 400;
      text-decoration: none;
      border-radius: 60px;
      box-shadow: 0 20px 50px rgba(255,140,66,0.5);
      transition: all 0.4s ease;
      text-transform: uppercase;
      letter-spacing: 2px;
      border: 4px solid rgba(255,255,255,0.6);
      position: relative;
      overflow: hidden;
    }

    .enter-btn:hover {
      transform: translateY(-10px);
      box-shadow: 0 30px 70px rgba(255,140,66,0.7);
      color: white;
    }

    /* Footer */
    .footer {
      background: #5d4037;
      color: #f5e8c7;
      text-align: center;
      padding: 25px;
      font-size: 1.1em;
    }

    /* Animations */
    @keyframes bounceWelcome {
      0%, 20%, 50%, 80%, 100% { transform: translateY(0); }
      40% { transform: translateY(-20px); }
      60% { transform: translateY(-10px); }
    }

    @keyframes welcomePulse {
      0% { transform: scale(1); }
      50% { transform: scale(1.02); }
      100% { transform: scale(1); }
    }

    @keyframes floatHeart {
      0% {
        transform: translateY(100vh) rotate(0deg);
        opacity: 1;
      }
      100% {
        transform: translateY(-100px) rotate(360deg);
        opacity: 0;
      }
    }

    /* Responsive */
    @media (max-width: 768px) {
      .welcome-hero { padding: 20px; }
      
      .pets-group {
        gap: 20px;
        flex-direction: column;
        align-items: center;
      }
      
      .pet-img {
        width: 140px;
        height: 140px;
      }
      
      .welcome-text h1 { font-size: 2.8em; }
      .welcome-subtitle { font-size: 1.3em; }
      .welcome-varieties { font-size: 1.2em; }
      
      .enter-section { padding: 40px 20px; }
      .enter-section h2 { font-size: 2.2em; }
    }
  </style>
</head>

<body>
  <div class="welcome-hero">
    <!-- Floating Hearts -->
    <div class="hearts">
      <div class="heart" style="left: 10%; animation-delay: 0s;">💕</div>
      <div class="heart" style="left: 20%; animation-delay: 1s;">💖</div>
      <div class="heart" style="left: 80%; animation-delay: 0.5s;">💗</div>
      <div class="heart" style="left: 90%; animation-delay: 2s;">💝</div>
    </div>

    <!-- Pets Welcoming User -->
    <div class="pets-welcome">
      <div class="pets-group">
        <div class="pet-character dog-welcome">
          <img src="https://plus.unsplash.com/premium_photo-1694819488591-a43907d1c5cc?q=80&w=714&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" alt="Happy Dog" class="pet-img">
        </div>
        
        <div class="pet-character cat-welcome">
          <img src="https://images.unsplash.com/photo-1529778873920-4da4926a72c2?w=300" alt="Happy Cat" class="pet-img">
        </div>
        
        <div class="pet-character bird-welcome">
          <img src="https://images.unsplash.com/photo-1539664030485-a936c7d29c6e?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Nnx8YmlyZHxlbnwwfHwwfHx8MA%3D%3D" alt="Happy Bird" class="pet-img">
        </div>
      </div>
    </div>

    <!-- Welcome Message -->
    <div class="welcome-text">
      <h1>Welcome to Paws & Claws! </h1>
      <p class="welcome-subtitle">Your loving pet family awaits...</p>
      <p class="welcome-varieties"> Dogs •  Cats •  Birds • So many wonderful varieties!</p>
    </div>
  </div>

  <!-- Enter Store -->
  <div class="enter-section">
    <h2>Ready to shop? </h2>
    <a href="actions/Catalog.action" class="enter-btn">Enter Our Store </a>
  </div>

  <!-- Footer -->
  <footer class="footer">
    <p>© 2026 Paws & Claws  | Where pets find their happy place </p>
  </footer>
</body>
</html>