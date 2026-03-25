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
            background-color: #f9f9f4;
            box-shadow: inset 0 0 100px rgba(138, 77, 15, 0.2);
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
        }
        p::first-letter, h1::first-letter {
            font-size: 3em;
            line-height: 1;
            padding-right: 8px;
            color: #b22222;
            font-family: 'Veles', serif;
        }
        input[type="text"],
        input[type="password"],
        input[type="date"],
        input[type="email"],
        input[type="number"],
        select {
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
        .phone-row {
            display: flex;
            gap: 8px;
        }
        .phone-row select {
            width: 100px;
        }
        .phone-row input {
            width: 195px;
        }
        .hobbies-group label {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-weight: normal;
            margin-right: 12px;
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
                <input type="text" id="username" name="username" maxlength="30" placeholder="Enter your username" />
            </div>

            <div class="form-group">
                <label for="fName">First name:</label>
                <input type="text" id="fName" name="fName" maxlength="15" placeholder="Enter your first name" />
            </div>

            <div class="form-group">
                <label for="lName">Last name:</label>
                <input type="text" id="lName" name="lName" maxlength="20" placeholder="Enter your last name" />
            </div>

            <div class="form-group">
                <label for="password">Create your password:</label>
                <input type="password" id="password" name="password" maxlength="15" placeholder="Enter your password" />
            </div>

            <div class="form-group">
                <label for="email">We need also your email:</label>
                <input type="email" id="email" name="email" maxlength="50" placeholder="Enter your email" />
            </div>

            <div class="form-group">
                <label for="gender">Gender:</label>
                <select id="gender" name="gender">
                    <option value="">-- Select --</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="form-group">
                <label for="city">City:</label>
                <input type="text" id="city" name="city" maxlength="30" placeholder="Enter your city" />
            </div>

            <div class="form-group">
                <label for="yearBorn">Year of birth:</label>
                <input type="number" id="yearBorn" name="yearBorn" min="1900" max="2099" placeholder="e.g. 1995" style="width:300px;" />
            </div>

            <div class="form-group">
                <label>Phone number:</label>
                <div class="phone-row">
                    <select id="prefix" name="prefix">
                        <option value="">Prefix</option>
                        <option value="050">050</option>
                        <option value="052">052</option>
                        <option value="053">053</option>
                        <option value="054">054</option>
                        <option value="055">055</option>
                        <option value="058">058</option>
                    </select>
                    <input type="text" id="phone" name="phone" maxlength="7" placeholder="7-digit number" />
                </div>
            </div>


            <input type="submit" value="Submit" />

            <asp:Literal ID="litResult" runat="server" />
        </div>
    </form>
</body>
</html>
