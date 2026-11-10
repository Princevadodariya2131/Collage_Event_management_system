<%@ Page Title="Student Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Collage_Event_management_system.Profile" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Student Profile</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <main class="section"><div class="container" style="max-width:760px;">
        <div class="form-card">
            <h1>My Profile</h1>
            <p class="muted">Update your student details below.</p>
            <asp:Label ID="lblFullName" runat="server" AssociatedControlID="txtFullName" Text="Full name" />
            <asp:TextBox ID="txtFullName" runat="server" />
            <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Name is required." CssClass="validation" Display="Dynamic" />
            <asp:Label ID="lblUsername" runat="server" AssociatedControlID="txtUsername" Text="Username" />
            <asp:TextBox ID="txtUsername" runat="server" />
            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required." CssClass="validation" Display="Dynamic" />
            <asp:Label ID="lblPhone" runat="server" AssociatedControlID="txtPhone" Text="Phone" />
            <asp:TextBox ID="txtPhone" runat="server" />
            <asp:Label ID="lblAddress" runat="server" AssociatedControlID="txtAddress" Text="Address" />
            <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" />
            <asp:Label ID="lblEmail" runat="server" CssClass="muted" />
            <br /><br />
            <asp:Button ID="btnSave" runat="server" Text="Save Profile" CssClass="btn btn-primary" OnClick="btnSave_Click" />
            <asp:Label ID="lblMessage" runat="server" CssClass="muted" />
        </div>
    </div></main>
</asp:Content>
