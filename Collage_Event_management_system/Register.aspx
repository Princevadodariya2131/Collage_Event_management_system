<%@ Page Title="Create Account"
Language="C#"
MasterPageFile="~/Site.Master"
AutoEventWireup="true"
CodeBehind="Register.aspx.cs"
Inherits="Collage_Event_management_system.Register" %>

<asp:Content ID="Content1"
ContentPlaceHolderID="TitleContent"
runat="server">
Create Account
</asp:Content>

<asp:Content ID="Content2"
ContentPlaceHolderID="HeadContent"
runat="server">

```
<style>
    .register-form-group {
        margin-bottom: 2px;
    }

    .validation {
        color: #c0392b;
        font-size: 0.82rem;
        display: block;
        margin-top: -8px;
        margin-bottom: 10px;
    }

    .success-message {
        color: #218c54;
        font-size: 0.9rem;
        display: block;
        margin-top: 12px;
    }

    .register-button {
        width: 100%;
        margin-top: 8px;
    }
</style>
```

</asp:Content>

<asp:Content ID="Content3"
ContentPlaceHolderID="MainContent"
runat="server">

```
<main class="section">

    <div class="container form-grid">

        <!-- LEFT INFORMATION PANEL -->

        <div class="hero-card">

            <span class="eyebrow">
                Join the community
            </span>

            <h1>
                Create your profile and start
                shaping campus moments.
            </h1>

            <p class="meta">
                A refined onboarding flow that opens
                the door to voting, submission, and
                collaboration.
            </p>

        </div>


        <!-- REGISTRATION FORM -->

        <div class="form-card">

            <h2>Create Account</h2>

            <p class="meta">
                Fill in your details to join Goldleaf
                and start exploring campus opportunities.
            </p>


            <!-- FULL NAME -->

            <div class="register-form-group">

                <asp:Label
                    ID="lblFullName"
                    runat="server"
                    AssociatedControlID="txtFullName"
                    Text="Full name">
                </asp:Label>

                <asp:TextBox
                    ID="txtFullName"
                    runat="server"
                    CssClass="form-control"
                    placeholder="Ava Martinez">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvFullName"
                    runat="server"
                    ControlToValidate="txtFullName"
                    ErrorMessage="Full name is required."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

            </div>


            <!-- USERNAME -->

            <div class="register-form-group">

                <asp:Label
                    ID="lblUsername"
                    runat="server"
                    AssociatedControlID="txtUsername"
                    Text="Username">
                </asp:Label>

                <asp:TextBox
                    ID="txtUsername"
                    runat="server"
                    CssClass="form-control"
                    placeholder="ava_martinez">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvUsername"
                    runat="server"
                    ControlToValidate="txtUsername"
                    ErrorMessage="Username is required."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator
                    ID="revUsername"
                    runat="server"
                    ControlToValidate="txtUsername"
                    ValidationExpression="^[a-zA-Z0-9_]{4,20}$"
                    ErrorMessage="Username must be 4-20 characters and contain only letters, numbers, or underscore."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RegularExpressionValidator>

            </div>


            <!-- EMAIL -->

            <div class="register-form-group">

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
                    placeholder="ava@university.edu">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvEmail"
                    runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Email address is required."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator
                    ID="revEmail"
                    runat="server"
                    ControlToValidate="txtEmail"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ErrorMessage="Enter a valid email address."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RegularExpressionValidator>

            </div>


            <!-- PHONE -->

            <div class="register-form-group">

                <asp:Label
                    ID="lblPhone"
                    runat="server"
                    AssociatedControlID="txtPhone"
                    Text="Phone number">
                </asp:Label>

                <asp:TextBox
                    ID="txtPhone"
                    runat="server"
                    TextMode="Phone"
                    CssClass="form-control"
                    placeholder="+91 98765 43210">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvPhone"
                    runat="server"
                    ControlToValidate="txtPhone"
                    ErrorMessage="Phone number is required."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator
                    ID="revPhone"
                    runat="server"
                    ControlToValidate="txtPhone"
                    ValidationExpression="^[6-9][0-9]{9}$"
                    ErrorMessage="Enter a valid 10-digit Indian mobile number."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RegularExpressionValidator>

            </div>


            <!-- DATE OF BIRTH -->

        <div class="register-form-group">

    <asp:Label
        ID="lblDOB"
        runat="server"
        AssociatedControlID="txtDOB"
        Text="Date of birth">
    </asp:Label>

    <asp:TextBox
        ID="txtDOB"
        runat="server"
        TextMode="Date"
        CssClass="form-control">
    </asp:TextBox>

    <asp:RequiredFieldValidator
        ID="rfvDOB"
        runat="server"
        ControlToValidate="txtDOB"
        ErrorMessage="Date of birth is required."
        CssClass="validation"
        Display="Dynamic">
    </asp:RequiredFieldValidator>

</div>


            <!-- GENDER -->

            <div class="register-form-group">

                <asp:Label
                    ID="lblGender"
                    runat="server"
                    AssociatedControlID="ddlGender"
                    Text="Gender">
                </asp:Label>

                <asp:DropDownList
                    ID="ddlGender"
                    runat="server"
                    CssClass="form-control">

                    <asp:ListItem
                        Text="Select gender"
                        Value="">
                    </asp:ListItem>

                    <asp:ListItem
                        Text="Male"
                        Value="Male">
                    </asp:ListItem>

                    <asp:ListItem
                        Text="Female"
                        Value="Female">
                    </asp:ListItem>

                    <asp:ListItem
                        Text="Other"
                        Value="Other">
                    </asp:ListItem>

                </asp:DropDownList>

                <asp:RequiredFieldValidator
                    ID="rfvGender"
                    runat="server"
                    ControlToValidate="ddlGender"
                    InitialValue=""
                    ErrorMessage="Please select your gender."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

            </div>


            <!-- DEPARTMENT -->

            <div class="register-form-group">

                <asp:Label
                    ID="lblDepartment"
                    runat="server"
                    AssociatedControlID="ddlDepartment"
                    Text="Department">
                </asp:Label>

                <asp:DropDownList
                    ID="ddlDepartment"
                    runat="server"
                    CssClass="form-control">

                    <asp:ListItem
                        Text="Select department"
                        Value="">
                    </asp:ListItem>

                    <asp:ListItem Text="B.C.A." Value="B.C.A." />
                    <asp:ListItem Text="M.C.A." Value="M.C.A." />
                    <asp:ListItem Text="B.B.A." Value="B.B.A." />
                    <asp:ListItem Text="M.B.A." Value="M.B.A." />
                    <asp:ListItem Text="B.Tech." Value="B.Tech." />
                    <asp:ListItem Text="M.Tech." Value="M.Tech." />
                    <asp:ListItem Text="Physology" Value="Physology" />
                    <asp:ListItem Text="Pharmasy" Value="Pharmasy" />

                </asp:DropDownList>

                <asp:RequiredFieldValidator
                    ID="rfvDepartment"
                    runat="server"
                    ControlToValidate="ddlDepartment"
                    InitialValue=""
                    ErrorMessage="Please select your department."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

            </div>


            <!-- STUDENT ID -->

            <div class="register-form-group">

                <asp:Label
                    ID="lblStudentId"
                    runat="server"
                    AssociatedControlID="txtStudentId"
                    Text="Student ID / Roll number">
                </asp:Label>

                <asp:TextBox
                    ID="txtStudentId"
                    runat="server"
                    CssClass="form-control"
                    placeholder="2024001">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvStudentId"
                    runat="server"
                    ControlToValidate="txtStudentId"
                    ErrorMessage="Student ID / Roll number is required."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

            </div>


            <!-- ADDRESS -->

            <div class="register-form-group">

                <asp:Label
                    ID="lblAddress"
                    runat="server"
                    AssociatedControlID="txtAddress"
                    Text="Address">
                </asp:Label>

                <asp:TextBox
                    ID="txtAddress"
                    runat="server"
                    TextMode="MultiLine"
                    CssClass="form-control"
                    placeholder="Enter your address">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvAddress"
                    runat="server"
                    ControlToValidate="txtAddress"
                    ErrorMessage="Address is required."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

            </div>


            <!-- PASSWORD -->

            <div class="register-form-group">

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

                <asp:RegularExpressionValidator
                    ID="revPassword"
                    runat="server"
                    ControlToValidate="txtPassword"
                    ValidationExpression="^(?=.*[A-Za-z])(?=.*\d).{8,}$"
                    ErrorMessage="Password must be at least 8 characters and contain a letter and a number."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RegularExpressionValidator>

            </div>


            <!-- CONFIRM PASSWORD -->

            <div class="register-form-group">

                <asp:Label
                    ID="lblConfirmPassword"
                    runat="server"
                    AssociatedControlID="txtConfirmPassword"
                    Text="Confirm password">
                </asp:Label>

                <asp:TextBox
                    ID="txtConfirmPassword"
                    runat="server"
                    TextMode="Password"
                    CssClass="form-control"
                    placeholder="••••••••">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvConfirmPassword"
                    runat="server"
                    ControlToValidate="txtConfirmPassword"
                    ErrorMessage="Please confirm your password."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

                <asp:CompareValidator
                    ID="cvPassword"
                    runat="server"
                    ControlToValidate="txtConfirmPassword"
                    ControlToCompare="txtPassword"
                    ErrorMessage="Passwords do not match."
                    CssClass="validation"
                    Display="Dynamic">
                </asp:CompareValidator>

            </div>


            <!-- CREATE ACCOUNT -->

            <asp:Button
                ID="btnCreateAccount"
                runat="server"
                Text="Create Account"
                CssClass="btn btn-primary register-button"
                OnClick="btnCreateAccount_Click"
                CausesValidation="true" />
            <a href="Register.aspx">Register.aspx</a>

            <!-- STATUS MESSAGE -->

            <asp:Label
                ID="lblMessage"
                runat="server"
                CssClass="meta">
            </asp:Label>

        </div>

    </div>

</main>
```

</asp:Content>
