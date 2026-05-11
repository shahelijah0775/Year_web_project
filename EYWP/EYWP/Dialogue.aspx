<%@ Page Title="Dialogue" Language="C#" AutoEventWireup="true" CodeBehind="Dialogue.aspx.cs" Inherits="EYWP.Dialogue" %>
<!DOCTYPE html>
<html>
<head>
    
    <meta charset="utf-8" />
    <title>Dialogue</title>
    <link href="https://fonts.googleapis.com/css2?family=EB+Garamond&family=Playfair+Display:wght@700&display=swap" rel="stylesheet" />

    <style>
        :root {
            --crimson: #8B1A1A;
            --bg: #F5F0E8;
            --text: #2C2416;
            --light: #E8E0CC;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            background: var(--bg);
            color: var(--text);
            font-family: 'EB Garamond', Georgia, serif;
            font-size: 18px;
            line-height: 1.75;
            padding: 60px 40px;
        }

        .page { max-width: 860px; margin: 0 auto; }

        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 2.2rem;
            color: var(--crimson);
            margin-bottom: 32px;
            border-bottom: 1px solid var(--light);
            padding-bottom: 16px;
        }

        .historian-select {
            margin-bottom: 32px;
        }

        .historian-select select {
            font-family: 'EB Garamond', serif;
            font-size: 1rem;
            padding: 8px 16px;
            border: 1px solid var(--light);
            background: white;
            color: var(--text);
            cursor: pointer;
        }

        .dialogue-box {
            background: white;
            border: 1px solid var(--light);
            border-radius: 4px;
            padding: 32px;
            min-height: 200px;
            margin-bottom: 24px;
            font-size: 1rem;
            line-height: 1.8;
        }

        .dialogue-box .historian-name {
            font-family: 'Playfair Display', serif;
            font-size: 0.85rem;
            color: var(--crimson);
            text-transform: uppercase;
            letter-spacing: 0.1em;
            margin-bottom: 12px;
        }

        .dialogue-box .response-text {
            color: var(--text);
        }

        .input-row {
            display: flex;
            gap: 12px;
            align-items: flex-start;
        }

        .input-row textarea {
            flex: 1;
            font-family: 'EB Garamond', serif;
            font-size: 1rem;
            padding: 12px 16px;
            border: 1px solid var(--light);
            background: white;
            color: var(--text);
            resize: vertical;
            min-height: 60px;
            line-height: 1.6;
        }

        .input-row textarea:focus {
            outline: none;
            border-color: var(--crimson);
        }

        .btn-send {
            background: var(--crimson);
            color: #F5F0E8;
            border: none;
            padding: 12px 28px;
            font-family: 'EB Garamond', serif;
            font-size: 1rem;
            cursor: pointer;
            letter-spacing: 0.05em;
            white-space: nowrap;
        }

        .btn-send:hover { background: #6B1414; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="page">
            <h1>Dialogue</h1>

            <div class="historian-select">
                <asp:DropDownList ID="ddlHistorian" runat="server" CssClass="historian-select">
                    <asp:ListItem Value="Klyuchevsky">Klyuchevsky</asp:ListItem>
                    <asp:ListItem Value="Karamzin">Karamzin</asp:ListItem>
                    <asp:ListItem Value="Solovyov">Solovyov</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="dialogue-box">
                <div class="historian-name">
                    <asp:Label ID="lblHistorianName" runat="server" Text="" />
                </div>
                <div class="response-text">
                    <asp:Label ID="lblResponse" runat="server" Text="Choose a historian and enter your question" />
                </div>
            </div>

            <div class="input-row">
                <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" CssClass="input-row" placeholder="Ask the historian" />
                <asp:Button ID="btnSend" runat="server" Text="Ask" CssClass="btn-send" OnClick="btnSend_Click" />
            </div>
        </div>
    </form>
</body>
</html>