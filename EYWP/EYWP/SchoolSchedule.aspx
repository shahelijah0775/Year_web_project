<%@ Page Title="SchoolSchedule" Language="C#" AutoEventWireup="true" CodeBehind="SchoolSchedule.aspx.cs" Inherits="EYWP.SchoolSchedule" MasterPageFile="~/Site.Master" %>

<asp:Content ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        h1 { font-family: 'Playfair Display', serif; font-size: 2.2rem; color: var(--crimson); margin-bottom: 32px; border-bottom: 1px solid var(--light); padding-bottom: 16px; }
        table { width: 100%; border-collapse: collapse; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        th, td { border: 1px solid var(--light); padding: 12px; text-align: center; font-family: 'EB Garamond', serif; }
        th { background: var(--crimson); color: #F5F0E8; font-family: 'Playfair Display', serif; text-transform: uppercase; font-size: 0.9rem; }
        td:first-child { font-weight: bold; background: var(--light); color: var(--crimson); }
        .english { background-color: #c0392b; color: white; }
        .math { background-color: #2c3e50; color: white; }
        .freeperiod { background-color: white; color: var(--text); }
        .computers, .webdevelopment { background-color: #1a252f; color: #27ae60; }
        .ulpan { background-color: #fadbd8; color: var(--text); }
        .hinuch, .shelach { background-color: #e67e22; color: white; }
        .history { background-color: var(--crimson); color: white; }
        .physics { background-color: #6c3483; color: white; }
        .sports { background-color: #1e8449; color: white; }
        .music { background-color: #117a65; color: white; }
    </style>
</asp:Content>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <h1>School Schedule</h1>
    <table>
        <thead>
            <tr>
                <th>Period</th>
                <th>Sunday</th>
                <th>Monday</th>
                <th>Tuesday</th>
                <th>Wednesday</th>
                <th>Thursday</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>0</td>
                <td class="freeperiod">Free Period</td>
                <td class="freeperiod">Free Period</td>
                <td class="freeperiod">Free Period</td>
                <td class="freeperiod">Free Period</td>
                <td class="math">Mathematics</td>
            </tr>
            <tr>
                <td>1</td>
                <td class="freeperiod">Free Period</td>
                <td class="webdevelopment">Web Development</td>
                <td class="english">English</td>
                <td class="computers">Computers</td>
                <td class="math">Mathematics</td>
            </tr>
            <tr>
                <td>2</td>
                <td class="physics">Physics</td>
                <td class="webdevelopment">Web Development</td>
                <td class="ulpan">Ulpan</td>
                <td class="computers">Computers</td>
                <td class="ulpan">Ulpan</td>
            </tr>
            <tr>
                <td>3</td>
                <td class="physics">Physics</td>
                <td class="webdevelopment">Web Development</td>
                <td class="ulpan">Ulpan</td>
                <td class="ulpan">Ulpan</td>
                <td class="ulpan">Ulpan</td>
            </tr>
            <tr>
                <td>4</td>
                <td class="math">Mathematics</td>
                <td class="physics">Physics</td>
                <td class="computers">Computers</td>
                <td class="ulpan">Ulpan</td>
                <td class="ulpan">Ulpan</td>
            </tr>
            <tr>
                <td>5</td>
                <td class="math">Mathematics</td>
                <td class="english">English</td>
                <td class="computers">Computers</td>
                <td class="math">Mathematics</td>
                <td class="ulpan">Ulpan</td>
            </tr>
            <tr>
                <td>6</td>
                <td class="hinuch">Hinuch</td>
                <td class="english">English</td>
                <td class="math">Mathematics</td>
                <td class="computers">Computers</td>
                <td class="ulpan">Ulpan</td>
            </tr>
            <tr>
                <td>7</td>
                <td class="english">English</td>
                <td class="shelach">Shelach</td>
                <td class="freeperiod">Free Period</td>
                <td class="computers">Computers</td>
                <td class="ulpan">Ulpan</td>
            </tr>
            <tr>
                <td>8</td>  
                <td class="english">English</td>
                <td class="ulpan">Ulpan</td>
                <td class="ulpan">Ulpan</td>
                <td class="history">History</td>
                <td class="ulpan">Ulpan</td>
            </tr>
            <tr>
                <td>9</td>
                <td class="music">Music</td>
                <td class="ulpan">Ulpan</td>
                <td class="history">History</td>
                <td class="history">History</td>
                <td class="ulpan">Ulpan</td>
            </tr>
            <tr>
                <td>10</td>
                <td class="freeperiod">Free Period</td>
                <td class="ulpan">Ulpan</td>
                <td class="freeperiod">Free Period</td>
                <td class="sports">Sports</td>
                <td class="freeperiod">Free Period</td>
            </tr>
            <tr>
                <td>11</td>
                <td class="freeperiod">Free Period</td>
                <td class="freeperiod">Free Period</td>
                <td class="freeperiod">Free Period</td>
                <td class="sports">Sports</td>
                <td class="freeperiod">Free Period</td>
            </tr>
        </tbody>
    </table>
</asp:Content>