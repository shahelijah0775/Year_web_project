<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="EYWP.SignUp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            padding: 20px;
            font-family: Arial, sans-serif;
            background-color = #f9f9f4;
            box-shadow: inset 0 0 100px rgba(138, 77, 15, 0.2);
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
        }
        p::first-letter, h1::first-letter, input::first-letter {
          float: left;
          font-size: 3em;
          line-height: 1;
          padding-right: 8px;
          color: #b22222; 
          font-family: 'Veles', serif;
        }

        input[type="text"],
        input[type="password"],
        input[type="date"],
        input[type="email"] {
            width: 300px;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        input[type="submit"] {
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-top: 10px;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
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
