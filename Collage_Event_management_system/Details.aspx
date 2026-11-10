<%@ Page Title="Idea Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Details.aspx.cs" Inherits="Collage_Event_management_system.Details" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Idea Details</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <main class="section"><div class="container form-grid">
        <div class="hero-card">
            <span class="eyebrow">Approved event idea</span>
            <h1><asp:Literal ID="litTitle" runat="server" /></h1>
            <p class="badge"><asp:Literal ID="litCategory" runat="server" /></p>
            <p class="meta"><asp:Literal ID="litShortDescription" runat="server" /></p>
            <asp:Button ID="btnVote" runat="server" Text="Vote for this idea" CssClass="btn btn-primary" OnClick="btnVote_Click" />
            <br /><br /><asp:Label ID="lblMessage" runat="server" CssClass="muted" />
        </div>
        <div class="panel">
            <h2>About this idea</h2>
            <p><asp:Literal ID="litDescription" runat="server" /></p>
            <p class="muted">Submitted by <asp:Literal ID="litSubmittedBy" runat="server" /></p>
            <p><strong>Votes:</strong> <asp:Literal ID="litVoteCount" runat="server" /></p>
            <asp:HyperLink ID="lnkBack" runat="server" NavigateUrl="~/Browse.aspx" CssClass="btn btn-secondary">Back to ideas</asp:HyperLink>
        </div>
    </div></main>
</asp:Content>
