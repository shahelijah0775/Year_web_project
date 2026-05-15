<%@ Page Title="Admin Panel" Language="C#" AutoEventWireup="true" CodeBehind="AdminPanel.aspx.cs" Inherits="EYWP.AdminPanel" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Админ панель</title>
    <link href="https://fonts.googleapis.com/css2?family=EB+Garamond&family=Playfair+Display:wght@700&display=swap" rel="stylesheet" />
    <style>
        :root { --crimson: #8B1A1A; --bg: #F5F0E8; --text: #2C2416; --light: #E8E0CC; }
        body { background: var(--bg); color: var(--text); font-family: 'EB Garamond', Georgia, serif; font-size: 18px; padding: 60px 40px; }
        .page { max-width: 860px; margin: 0 auto; }
        h1 { font-family: 'Playfair Display', serif; font-size: 2.2rem; color: var(--crimson); margin-bottom: 32px; border-bottom: 1px solid var(--light); padding-bottom: 16px; }
        table { width: 100%; border-collapse: collapse; background: white; }
        th { background: var(--crimson); color: #F5F0E8; padding: 10px 16px; text-align: left; font-family: 'Playfair Display', serif; }
        td { padding: 10px 16px; border-bottom: 1px solid var(--light); }
        .btn-delete { background: var(--crimson); color: #F5F0E8; border: none; padding: 6px 16px; cursor: pointer; font-family: 'EB Garamond', serif; font-size: 0.95rem; }
        .btn-delete:hover { background: #6B1414; }
        .status { margin-top: 16px; color: var(--crimson); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="page">
            <h1>Users managing</h1>

            <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false"
                OnRowCommand="gvUsers_RowCommand" CssClass="stable">
                <Columns>
                    <asp:BoundField DataField="uName" HeaderText="Username" />
                    <asp:BoundField DataField="fName" HeaderText="First Name" />
                    <asp:BoundField DataField="lName" HeaderText="Last Name" />
                    <asp:BoundField DataField="email" HeaderText="Email" />
                    <asp:BoundField DataField="isAdmin" HeaderText="Admin" />
                    <asp:ButtonField CommandName="DeleteUser" Text="Delete"
                        DataTextField="uName" ButtonType="Button" ControlStyle-CssClass="btn-delete" />
                </Columns>
            </asp:GridView>

            <asp:Label ID="lblStatus" runat="server" CssClass="status" />
        </div>
    </form>
</body>
</html>