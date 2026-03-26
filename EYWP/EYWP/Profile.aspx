<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="EYWP.Profile" %>
<!DOCTYPE html>
<html>
<head>
    <title>Profile</title>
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
            text-align:center;
            margin-left: auto;
  margin-right: auto;
        }
        .head{text-align:center;}
        table {
  border-collapse: separate;
  border-spacing: 10px;       
}
    th, td {
  padding: 10px;             
}
.thead {text-align: center;}
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div class="head">
                 <h1>Your profile</h1>
                 <h1 id="uname" runat="server"></h1>
            </div>
            <table>
                 <thead>
                    <tr><th colspan="2" class="thead">Information about you</th></tr>
                 </thead>
                 <tr>
                     <th>First name</th>
                     <td id="fname" runat="server"></td>
                 </tr>
                 <tr>
                     <th>Last name</th>
                     <td id="lname" runat="server"></td>
                 </tr>
                 <tr>
                     <th>Email</th>
                     <td id="email" runat="server"></td>
                 </tr>
                 <tr>
                     <th>Gender</th>
                     <td id="gender" runat="server"></td>
                 </tr>
                 <tr>
                     <th>City</th>
                     <td id ="city" runat="server"></td>
                 </tr>
                 <tr>
                     <th>Year born</th>
                     <td id="yearBorn" runat="server"></td>
                 </tr>
                <tr>
                    <th>Number</th>
                    <td id ="number" runat="server"></td>
                </tr>
                <tr>
                    <th>Written essays</th>
                    <td id="writtenEssays" runat="server"></td>
                </tr>
                <tr>
                    <th>Average score</th>
                    <td id="averageScore" runat="server"></td>
                </tr>
                <tr>
                    <th>Last score</th>
                    <td id="lastScore" runat="server"></td>
                </tr>
             </table>
            <asp:Literal ID="litResult" runat="server" />
        </div>
    </form>
</body>
</html>
