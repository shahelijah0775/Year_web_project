<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="EYWP.SignUp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" />
      <style>
:root {
  --crimson: #8B1A1A;
  --bg: #F5F0E8;
  --text: #2C2416;
  --light: #E8E0CC;
}

* { margin: 0; padding: 0; box-sizing: border-box; }

body {
  background: var(--bg);
  color: var(--text);
  font-family: 'EB Garamond', Georgia, serif;
  font-size: 18px;
  line-height: 1.75;
  padding: 60px 40px;
}

.page { max-width: 860px; margin: 0 auto; }

.page-title {
  font-family: 'Playfair Display', serif;
  font-size: 2.4rem;
  color: var(--text);
  margin-bottom: 32px;
  display: flex;
  align-items: baseline;
}

.page-title .dropcap {
  font-family: 'Playfair Display', serif;
  font-size: 5.5rem;
  color: var(--crimson);
  line-height: 0.8;
  margin-right: 4px;
  flex-shrink: 0;
}

.section { margin-bottom: 28px; }

.section-heading {
  display: flex;
  align-items: baseline;
  margin-bottom: 10px;
}

.section-heading .dropcap {
  font-family: 'Playfair Display', serif;
  font-size: 3.2rem;
  color: var(--crimson);
  line-height: 0.85;
  margin-right: 2px;
  flex-shrink: 0;
}

.section-heading .heading-text {
  font-family: 'Playfair Display', serif;
  font-size: 1.25rem;
  color: var(--text);
  font-weight: 700;
}

.subsection-heading {
  display: flex;
  align-items: baseline;
  margin-bottom: 6px;
  margin-top: 16px;
}

.subsection-heading .dropcap {
  font-family: 'Playfair Display', serif;
  font-size: 2.2rem;
  color: var(--crimson);
  line-height: 0.85;
  margin-right: 2px;
  flex-shrink: 0;
}

.subsection-heading .heading-text {
  font-family: 'EB Garamond', serif;
  font-size: 1.1rem;
  font-weight: 600;
  color: var(--text);
}

p { text-indent: 1.5em; margin-bottom: 10px; }
.intro p { text-indent: 0; }

.divider {
  border: none;
  border-top: 1px solid var(--light);
  margin: 36px 0;
}
.stable
{
  border-collapse: collapse;
  width: 100%;
  font-family: sans-serif;
  box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
}

  </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Welcome to our platform, where you can prepare for writing issues</h1>
            <p>But you need to sign up to use it</p>
            <p>Just answer to some our questions</p>
            
            <div class="form-group">
                <label for="username">Enter your username:</label>
                <input type="text" id="username" name="username" placeholder="Enter your username" />
            </div>
            
            <div class="form-group">
                <label for="password">Create your password:</label>
                <input type="password" id="password" name="password" placeholder="Enter your password" />
            </div>
            
            <div class="form-group">
                <label for="birthday">Share us your birthday:</label>
                <input type="date" id="birthday" name="birthday" />
            </div>
            
            <div class="form-group">
                <label for="email">We need also your email:</label>
                <input type="email" id="email" name="email" placeholder="Enter your email" />
            </div>
            
            <input type="submit" value="Отправить" />
        </div> 
    </form>
</body>
</html>
