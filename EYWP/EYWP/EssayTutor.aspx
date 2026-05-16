<%@ Page Title="Essay Tutor" Language="C#" AutoEventWireup="true" CodeBehind="EssayTutor.aspx.cs" Inherits="EYWP.EssayTutor" MasterPageFile="~/Site.Master" %>

<asp:Content ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        h1 { font-family: 'Playfair Display', serif; font-size: 2.2rem; color: var(--crimson); margin-bottom: 32px; border-bottom: 1px solid var(--light); padding-bottom: 16px; }
        .section-block { margin-bottom: 28px; }
        .section-block h3 { font-family: 'Playfair Display', serif; font-size: 1.3rem; color: var(--crimson); margin-bottom: 10px; }
        .section-block p { font-family: 'EB Garamond', serif; font-size: 1rem; line-height: 1.8; }
        .score-badge { font-family: 'Playfair Display', serif; font-weight: 700; color: var(--crimson); }
    </style>
</asp:Content>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <h1>Essay Analysis</h1>
    <asp:PlaceHolder ID="phResult" runat="server" />
</asp:Content>  