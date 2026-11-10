<%@ Page Title="Voting Results" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="VotingResults.aspx.cs" Inherits="Collage_Event_management_system.VotingResults" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Voting Results</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>.results-list{display:grid;gap:14px}.result-row{display:grid;grid-template-columns:1fr auto;gap:14px;align-items:center;padding:18px;border:1px solid var(--border);border-radius:16px;background:#fff}.rank{font-weight:800;color:var(--accent);margin-right:10px}</style>
</asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <main class="section"><div class="container">
        <div class="section-title"><h1>Voting Results</h1><span class="badge">Live totals</span></div>
        <p class="muted">Approved ideas are ranked by the number of student votes.</p>
        <div class="results-list">
            <asp:Repeater ID="rptResults" runat="server">
                <ItemTemplate><div class="result-row">
                    <div><div><span class="rank">#<%# Container.ItemIndex + 1 %></span><strong><%#: Eval("Title") %></strong></div><div class="muted"><%#: Eval("Category") %> · <%#: Eval("VoteCount") %> votes</div></div>
                    <asp:HyperLink runat="server" CssClass="btn btn-secondary" NavigateUrl='<%# "Details.aspx?id=" + Eval("IdeaId") %>'>Details</asp:HyperLink>
                </div></ItemTemplate>
            </asp:Repeater>
        </div>
        <asp:Label ID="lblMessage" runat="server" CssClass="muted" />
    </div></main>
</asp:Content>
