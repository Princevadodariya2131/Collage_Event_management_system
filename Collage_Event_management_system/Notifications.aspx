<%@ Page Title="Notifications" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="Collage_Event_management_system.Notifications" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Notifications</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .notification-list { display: grid; gap: 12px; }
        .notification-card { padding: 18px; background: #fff; border: 1px solid var(--border); border-radius: 16px; }
        .notification-card.unread { border-left: 4px solid var(--accent); }
        .notification-top { display: flex; justify-content: space-between; gap: 12px; align-items: center; }
        @media (max-width: 600px) { .notification-top { align-items: flex-start; flex-direction: column; } }
    </style>
</asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <main class="section"><div class="container">
        <div class="section-title"><h1>Notifications</h1><span class="badge">Account updates</span></div>
        <p class="muted">Updates about your submitted ideas appear here.</p>
        <asp:Label ID="lblMessage" runat="server" CssClass="muted" />
        <div class="notification-list">
            <asp:Repeater ID="rptNotifications" runat="server" OnItemCommand="rptNotifications_ItemCommand">
                <ItemTemplate>
                    <article class='<%# Convert.ToBoolean(Eval("IsRead")) ? "notification-card" : "notification-card unread" %>'>
                        <div class="notification-top">
                            <div>
                                <strong><%#: Eval("Title") %></strong>
                                <p><%#: Eval("Message") %></p>
                                <small class="muted"><%#: Eval("CreatedAt", "{0:dd MMM yyyy, hh:mm tt}") %></small>
                            </div>
                            <asp:LinkButton ID="btnMarkRead" runat="server" CssClass="btn btn-secondary"
                                CommandName="MarkRead" CommandArgument='<%# Eval("NotificationId") %>'
                                Visible='<%# !Convert.ToBoolean(Eval("IsRead")) %>' CausesValidation="false">Mark as read</asp:LinkButton>
                        </div>
                    </article>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <asp:HyperLink ID="lnkBrowse" runat="server" NavigateUrl="~/Browse.aspx" CssClass="btn btn-primary" style="margin-top:18px;">Browse ideas</asp:HyperLink>
    </div></main>
</asp:Content>
