<%@ Page Title="Administrator Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="Collage_Event_management_system.AdminLogin" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Administrator Login</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <main class="section">
        <div class="container" style="max-width:520px;">
            <div class="form-card">
                <h1>Administrator Login</h1>
                <p class="muted">Sign in to review student event ideas.</p>
                <asp:Label ID="lblEmail" runat="server" AssociatedControlID="txtEmail" Text="Admin email" />
                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="validation" Display="Dynamic" />
                <asp:Label ID="lblPassword" runat="server" AssociatedControlID="txtPassword" Text="Password" />
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" />
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="validation" Display="Dynamic" />
                <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn btn-primary" OnClick="btnLogin_Click" />
                <br /><br />
                <asp:Label ID="lblMessage" runat="server" CssClass="muted" />
            </div>
        </div>
    </main>
</asp:Content>
