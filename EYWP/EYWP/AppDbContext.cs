<%@ Page Language = "C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="HistoryProject.SignUp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Sign up</title>
    <link href="Content/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class= "container mt-5" >
            < h2 > Sign up new user</h2>
            
            <asp:Label ID = "lblMessage" runat="server" CssClass="alert" Visible="false"></asp:Label >


            < div class= "mb-3" >
                < label > Name:</ label >
                < asp:TextBox ID = "txtName" runat="server" CssClass="form-control"></asp:TextBox >
                < asp:RequiredFieldValidator
                    ID = "rfvName" 
                    runat="server" 
                    ControlToValidate="txtName"
                    ErrorMessage="Enter yor email" 
                    CssClass="text-danger">
                </asp:RequiredFieldValidator >
            </ div >


            < div class= "mb-3" >
                < label > Email:</ label >
                < asp:TextBox ID = "txtEmail" runat="server" TextMode="Email" CssClass="form-control"></asp:TextBox >
                < asp:RequiredFieldValidator
                    ID = "rfvEmail" 
                    runat="server" 
                    ControlToValidate="txtEmail"
                    ErrorMessage="Enter your email" 
                    CssClass="text-danger">
                </asp:RequiredFieldValidator >
                < asp:RegularExpressionValidator
                    ID = "revEmail" 
                    runat="server"
                    ControlToValidate="txtEmail"
                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                    ErrorMessage="Invalide email's format"
                    CssClass="text-danger">
                </asp:RegularExpressionValidator >
            </ div >


            < div class= "mb-3" >
                < label > Password:</ label >
                < asp:TextBox ID = "txtPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox >
                < asp:RequiredFieldValidator
                    ID = "rfvPassword" 
                    runat="server" 
                    ControlToValidate="txtPassword"
                    ErrorMessage="Enter your password" 
                    CssClass="text-danger">
                </asp:RequiredFieldValidator >
            </ div >


            < asp:Button ID = "btnRegister" runat="server" Text="To sign up" 
                        CssClass="btn btn-primary" OnClick="btnRegister_Click" />
        </div>
    </form>
</body>
</html>