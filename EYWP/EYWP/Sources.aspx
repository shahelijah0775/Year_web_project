<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Sources.aspx.cs" Inherits="EYWP.Sources" MasterPageFile="~/Site.Master" %>

<asp:Content ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=EB+Garamond:ital,wght@0,400;0,600;1,400&family=Playfair+Display:wght@700&display=swap" rel="stylesheet" />
    <style>
        .page-title { font-family: 'Playfair Display', serif; font-size: 2.4rem; color: var(--text); margin-bottom: 32px; display: flex; align-items: baseline; }
        .page-title .dropcap { font-family: 'Playfair Display', serif; font-size: 5.5rem; color: var(--crimson); line-height: 0.8; margin-right: 4px; flex-shrink: 0; }
        .stable { border-collapse: collapse; width: 100%; font-family: sans-serif; box-shadow: 0 0 20px rgba(0,0,0,0.15); }
        .stable td { padding: 10px 16px; border-bottom: 1px solid var(--light); }
        .stable a { color: var(--crimson); }
    </style>
</asp:Content>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-title">
        <span class="dropcap">O</span><span>ur sources:</span>
    </div>
    <table class="stable">
        <tbody>
            <tr>
                <td><b>Historian</b></td>
                <td><b>Book</b></td>
                <td><b>Download</b></td>
            </tr>
            <tr>
                <td>Klyuchevsky V.O</td>
                <td>Course of Russian history</td>
                <td><a href="/Historian_Sources/Ключевский Василий. Полный курс русской истории.pdf" download="Курс русской истории.pdf">Download</a></td>
            </tr>
            <tr>
                <td>Karamzin N.M</td>
                <td>Russian state's history</td>
                <td><a href="/Historian_Sources/Karamzin_N_Polnaya_Istoriya_Gosudars.a6_.pdf" download="История государства Российского.pdf">Download</a></td>
            </tr>
        </tbody>
    </table>
</asp:Content>