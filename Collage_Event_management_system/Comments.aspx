<%@ Page Title="Comments and Feedback" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Comments.aspx.cs" Inherits="Collage_Event_management_system.Comments" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Comments &amp; Feedback</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <main class="section"><div class="container">
        <div class="section-title"><h1>Comments &amp; Feedback</h1><span class="badge">Student discussion</span></div>
        <div class="panel">
            <h2>Leave feedback</h2>
            <asp:Label ID="lblIdea" runat="server" AssociatedControlID="ddlIdea" Text="Approved idea" />
            <asp:DropDownList ID="ddlIdea" runat="server" />
            <asp:Label ID="lblComment" runat="server" AssociatedControlID="txtComment" Text="Your comment" />
            <asp:TextBox ID="txtComment" runat="server" TextMode="MultiLine" MaxLength="1000" />
            <asp:RequiredFieldValidator ID="rfvComment" runat="server" ControlToValidate="txtComment" ErrorMessage="Please enter a comment." CssClass="validation" Display="Dynamic" />
            <asp:Button ID="btnAddComment" runat="server" Text="Post comment" CssClass="btn btn-primary" OnClick="btnAddComment_Click" />
            <asp:Label ID="lblMessage" runat="server" CssClass="muted" />
        </div>
        <div class="panel" style="margin-top:20px;">
            <h2>Recent comments</h2>
            <asp:Repeater ID="rptComments" runat="server">
                <ItemTemplate>
                    <div class="card" style="margin-bottom:12px;">
                        <strong><%#: Eval("StudentName") %></strong>
                        <span class="badge"><%#: Eval("Title") %></span>
                        <p><%#: Eval("CommentText") %></p>
                        <small class="muted"><%#: Eval("CreatedAt", "{0:dd MMM yyyy, hh:mm tt}") %></small>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div></main>
</asp:Content>
