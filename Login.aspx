<%@ Page Title="Student Login"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="Collage_Event_management_system.Login" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    Student Login
</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="HeadContent"
    runat="server">
</asp:Content>

<asp:Content ID="Content3"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <main class="section">

        <div class="container form-grid">

            <!-- LEFT INFORMATION PANEL -->
            <div class="hero-card">

                <span class="eyebrow">
                    Secure student access
                </span>

                <h1>
                    Welcome back to your campus
                    voting lounge.
                </h1>

                <p class="meta">
                    Log in to review ideas, cast votes,
                    and keep your event plans moving forward.
                </p>

                <div class="hero-stack" style="margin-top: 20px;">

                    <div class="stat-pill">

                        <span>
                            Pending review
                        </span>

                        <strong>
                            8
                        </strong>

                    </div>

                    <div class="stat-pill">

                        <span>
                            Votes this week
                        </span>

                        <strong>
                            41
                        </strong>

                    </div>

                </div>

            </div>


            <!-- LOGIN FORM -->
            <div class="form-card">

                <h2>
                    Student Login
                </h2>

                <!-- EMAIL -->

                <asp:Label
                    ID="lblEmail"
                    runat="server"
                    AssociatedControlID="txtEmail"
                    Text="Email address">
                </asp:Label>

                <asp:TextBox
                    ID="txtEmail"
                    runat="server"
                    TextMode="Email"
                    CssClass="form-control"
                    placeholder="student@university.edu">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvEmail"
                    runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Email address is required."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>


                <!-- PASSWORD -->

                <asp:Label
                    ID="lblPassword"
                    runat="server"
                    AssociatedControlID="txtPassword"
                    Text="Password">
                </asp:Label>

                <asp:TextBox
                    ID="txtPassword"
                    runat="server"
                    TextMode="Password"
                    CssClass="form-control"
                    placeholder="••••••••">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvPassword"
                    runat="server"
                    ControlToValidate="txtPassword"
                    ErrorMessage="Password is required."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>


                <!-- SIGN IN -->

                <asp:Button
                    ID="btnSignIn"
                    runat="server"
                    Text="Sign In"
                    CssClass="btn btn-primary"
                    Style="width:100%;"
                    OnClick="btnSignIn_Click" />


                <!-- REGISTER LINK -->

                <p class="meta" style="margin-top: 12px;">

                    No account yet?

                    <asp:HyperLink
                        ID="lnkCreateAccount"
                        runat="server"
                        NavigateUrl="~/Register.aspx"
                        Style="color: var(--accent);">

                        Create one

                    </asp:HyperLink>

                </p>


                <!-- LOGIN MESSAGE -->

                <asp:Label
                    ID="lblMessage"
                    runat="server"
                    CssClass="meta">
                </asp:Label>

            </div>

        </div>

    </main>

</asp:Content>
