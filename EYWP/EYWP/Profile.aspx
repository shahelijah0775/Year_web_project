<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="EYWP.Profile" MasterPageFile="~/Site.Master"%>

<asp:Content ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        table { border-collapse: separate; border-spacing: 10px; }
        th, td { padding: 10px; }
        .thead { text-align: center; }
        .head { text-align: center; }
    </style>
</asp:Content>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="head">
        <h1>Your profile</h1>
        <h1 id="uName" runat="server"></h1>
    </div>
    <table>
        <thead>
            <tr><th colspan="2" class="thead">Information about you</th></tr>
        </thead>
        <tr><th>First name</th><td id="fName" runat="server"></td></tr>
        <tr><th>Last name</th><td id="lName" runat="server"></td></tr>
        <tr><th>Email</th><td id="email" runat="server"></td></tr>
        <tr><th>Gender</th><td id="gender" runat="server"></td></tr>
        <tr><th>City</th><td id="city" runat="server"></td></tr>
        <tr><th>Year born</th><td id="yearBorn" runat="server"></td></tr>
        <tr><th>Number</th><td id="number" runat="server"></td></tr>
        <tr><th>Written essays</th><td id="writtenEssays" runat="server"></td></tr>
        <tr><th>Average score</th><td id="averageScore" runat="server"></td></tr>
        <tr><th>Last score</th><td id="lastScore" runat="server"></td></tr>
    </table>
    <asp:Literal ID="litResult" runat="server" />
</asp:Content>