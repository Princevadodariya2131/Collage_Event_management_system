<%@ Page Title="Browse Event Ideas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Browse.aspx.cs" Inherits="Collage_Event_management_system.Browse" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Browse Event Ideas</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .idea-grid{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:18px}
        .idea-card{padding:22px;background:#fff;border:1px solid var(--border);border-radius:20px;box-shadow:var(--shadow)}
        .idea-card h3{margin-top:10px}.idea-actions{display:flex;gap:10px;flex-wrap:wrap;margin-top:18px}
        .search-row{display:flex;gap:10px;max-width:650px;margin:20px 0}
        @media(max-width:800px){.idea-grid{grid-template-columns:1fr}.search-row{display:block}}
    </style>
</asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <main class="section"><div class="container">
        <div class="section-title"><h1>Browse Event Ideas</h1><span class="badge">Student community</span></div>
        <p class="muted">Explore approved ideas and vote for the ones you would like to see on campus.</p>
        <div class="search-row">
            <asp:TextBox ID="txtSearch" runat="server" placeholder="Search by title or category" />
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" CausesValidation="false" />
            <asp:HyperLink ID="lnkSubmitIdea" runat="server" NavigateUrl="~/Submit.aspx" CssClass="btn btn-secondary">Submit an idea</asp:HyperLink>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="muted" />
        <div class="idea-grid">
            <asp:Repeater ID="rptIdeas" runat="server" OnItemCommand="rptIdeas_ItemCommand">
                <ItemTemplate>
                    <article class="idea-card">
                        <span class="badge"><%#: Eval("Category") %></span>
                        <h3><%#: Eval("Title") %></h3>
                        <p class="muted"><%#: Eval("ShortDescription") %></p>
                        <p><strong><%#: Eval("VoteCount") %></strong> votes</p>
                        <div class="idea-actions">
                            <asp:HyperLink runat="server" CssClass="btn btn-secondary" NavigateUrl='<%# "Details.aspx?id=" + Eval("IdeaId") %>'>View details</asp:HyperLink>
                            <asp:LinkButton runat="server" CssClass="btn btn-primary" CommandName="Vote" CommandArgument='<%# Eval("IdeaId") %>' CausesValidation="false">Vote</asp:LinkButton>
                        </div>
                    </article>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div></main>
</asp:Content>
