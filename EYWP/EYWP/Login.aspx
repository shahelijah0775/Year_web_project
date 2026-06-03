<%@ Page Title="Login" Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="EYWP.Login" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Login</title>
    <link href="https://fonts.googleapis.com/css2?family=EB+Garamond&family=Playfair+Display:wght@700&display=swap" rel="stylesheet" />
    <style>
        :root { --crimson: #8B1A1A; --bg: #F5F0E8; --text: #2C2416; --light: #E8E0CC; }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            background: var(--bg);
            color: var(--text);
            font-family: 'EB Garamond', Georgia, serif;
            font-size: 18px;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-container {
            background: white;
            border: 1px solid var(--light);
            padding: 48px 56px;
            width: 100%;
            max-width: 420px;
        }

        h2 {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            color: var(--crimson);
            margin-bottom: 32px;
            text-align: center;
        }

        .form-group { margin-bottom: 20px; }

        label {
            display: block;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.1em;
            color: var(--crimson);
            margin-bottom: 6px;
            font-family: 'Playfair Display', serif;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid var(--light);
            background: var(--bg);
            color: var(--text);
            font-family: 'EB Garamond', serif;
            font-size: 1rem;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            outline: none;
            border-color: var(--crimson);
        }

        .btn-login {
            width: 100%;
            padding: 12px;
            background: var(--crimson);
            color: #F5F0E8;
            border: none;
            font-family: 'EB Garamond', serif;
            font-size: 1rem;
            cursor: pointer;
            letter-spacing: 0.05em;
            margin-top: 8px;
        }

        .btn-login:hover { background: #6B1414; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h2>Login</h2>

            <div class="form-group">
                <asp:Label ID="lblUsername" runat="server" Text="Username" />
                <asp:TextBox ID="txtUsername" runat="server" />
            </div>

            <div class="form-group">
                <asp:Label ID="lblPassword" runat="server" Text="Password" />
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" />
            </div>

            <div class="form-group">
                <asp:Button ID="btnLogin" runat="server" Text="Login"
                    CssClass="btn-login" OnClick="btnLogin_Click" />
            </div>
            <div>
                <a href="SignUp.aspx" class="button-style">If you don't have an account, sign up!</a>

            </div>

            <asp:Literal ID="litResult" runat="server" EnableViewState="false" />
        </div>
    </form>
</body>
</html>