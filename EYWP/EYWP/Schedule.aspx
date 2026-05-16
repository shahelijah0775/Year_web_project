<%@ Page Title="Schedule" Language="C#" AutoEventWireup="true" CodeBehind="Schedule.aspx.cs" Inherits="EYWP.Schedule" MasterPageFile="~/Site.Master" %>

<asp:Content ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        h1 { font-family: 'Playfair Display', serif; font-size: 2.2rem; color: var(--crimson); margin-bottom: 32px; border-bottom: 1px solid var(--light); padding-bottom: 16px; }

        .add-row {
            display: flex;
            gap: 12px;
            margin-bottom: 32px;
            align-items: flex-end;
        }

        .add-row input[type="text"],
        .add-row input[type="date"] {
            font-family: 'EB Garamond', serif;
            font-size: 1rem;
            padding: 10px 14px;
            border: 1px solid var(--light);
            background: white;
            color: var(--text);
        }

        .add-row input[type="text"] { flex: 1; }

        .btn-add {
            background: var(--crimson);
            color: #F5F0E8;
            border: none;
            padding: 10px 24px;
            font-family: 'EB Garamond', serif;
            font-size: 1rem;
            cursor: pointer;
            white-space: nowrap;
        }

        .btn-add:hover { background: #6B1414; }

        table { width: 100%; border-collapse: collapse; }
        th { background: var(--crimson); color: #F5F0E8; padding: 10px 16px; text-align: left; font-family: 'Playfair Display', serif; font-size: 0.9rem; text-transform: uppercase; letter-spacing: 0.05em; }
        td { padding: 12px 16px; border-bottom: 1px solid var(--light); vertical-align: middle; }
        tr:hover td { background: white; }

        .task-done td { opacity: 0.5; text-decoration: line-through; }

        .badge-auto {
            font-size: 0.7rem;
            background: var(--light);
            color: var(--crimson);
            padding: 2px 8px;
            margin-left: 8px;
            font-family: 'EB Garamond', serif;
            vertical-align: middle;
        }

        .btn-action {
            border: none;
            padding: 6px 14px;
            font-family: 'EB Garamond', serif;
            font-size: 0.9rem;
            cursor: pointer;
            margin-right: 6px;
        }

        .btn-done { background: var(--light); color: var(--text); }
        .btn-done:hover { background: #d4c9b0; }
        .btn-delete { background: transparent; color: var(--crimson); border: 1px solid var(--crimson); }
        .btn-delete:hover { background: var(--crimson); color: #F5F0E8; }
    </style>
</asp:Content>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <h1>Your preparation schedule</h1>

    <div class="add-row">
        <asp:TextBox ID="txtDate" runat="server" TextMode="Date" />
        <asp:TextBox ID="txtTask" runat="server" placeholder="Add a task..." />
        <asp:Button ID="btnAdd" runat="server" Text="Add" CssClass="btn-add" OnClick="btnAdd_Click" />
    </div>

    <asp:GridView ID="gvTasks" runat="server" AutoGenerateColumns="false"
        OnRowCommand="gvTasks_RowCommand"
        RowStyle-CssClass=""
        GridLines="None">
        <Columns>
            <asp:TemplateField HeaderText="Date">
                <ItemTemplate>
                    <%# Eval("TaskDate") %>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Task">
                <ItemTemplate>
                    <%# Eval("TaskTitle") %>
                    <asp:Panel runat="server" Visible='<%# (bool)Eval("IsAuto") %>'>
                        <span class="badge-auto">AI</span>
                    </asp:Panel>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="">
                <ItemTemplate>
                    <asp:Button runat="server" CommandName="ToggleDone"
                        CommandArgument='<%# Eval("Id") %>'
                        Text='<%# (bool)Eval("IsDone") ? "Undo" : "Done" %>'
                        CssClass="btn-action btn-done" />
                    <asp:Button runat="server" CommandName="DeleteTask"
                        CommandArgument='<%# Eval("Id") %>'
                        Text="Delete" CssClass="btn-action btn-delete" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</asp:Content>