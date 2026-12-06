<%@ Page Title="Student Profile"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Profile.aspx.cs"
    Inherits="Collage_Event_management_system.Profile" %>

<asp:Content ID="TitleContent1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Student Profile

</asp:Content>


<asp:Content ID="HeadContent1"
    ContentPlaceHolderID="HeadContent"
    runat="server">

    <style>

        .profile-grid {
            display: grid;
            grid-template-columns: 0.75fr 1.25fr;
            gap: 22px;
            align-items: start;
        }


        .profile-card {
            text-align: left;
        }


        .profile-avatar {
            width: 70px;
            height: 70px;

            border-radius: 50%;

            display: grid;
            place-items: center;

            background: linear-gradient(
                135deg,
                var(--accent),
                #f0d891
            );

            color: white;

            font-size: 1.35rem;
            font-weight: 700;
            letter-spacing: 0.04em;

            margin-bottom: 14px;
        }


        .profile-card h2 {
            margin: 0 0 4px;
            font-size: 1.25rem;
        }


        .profile-meta {
            margin: 0 0 14px;
            color: var(--text-muted);
            font-size: 0.92rem;
        }


        .profile-facts {
            display: grid;
            gap: 10px;

            margin-top: 18px;
            padding-top: 18px;

            border-top: 1px solid var(--border);
        }


        .profile-facts div {
            display: flex;
            justify-content: space-between;
            gap: 14px;

            font-size: 0.92rem;
        }


        .profile-facts span {
            color: var(--text-muted);
        }


        .profile-facts strong {
            text-align: right;
            word-break: break-word;
        }


        .field-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 0 18px;
        }


        .field-full {
            grid-column: 1 / -1;
        }


        .readonly-input {
            background: #f4f1e9;
            color: var(--text-muted);
        }


        .validation {
            color: #c0392b;
            font-size: 0.82rem;
            display: block;

            margin-top: -8px;
            margin-bottom: 10px;
        }


        .profile-actions {
            display: flex;
            align-items: center;
            gap: 14px;
            flex-wrap: wrap;

            margin-top: 6px;
        }


        .profile-message {
            display: block;
            font-size: 0.9rem;
        }


        .profile-message.success {
            color: #218c54;
        }


        .profile-message.error {
            color: #c0392b;
        }


        @media (max-width: 900px) {

            .profile-grid {
                grid-template-columns: 1fr;
            }

        }


        @media (max-width: 600px) {

            .field-grid {
                grid-template-columns: 1fr;
            }


            .profile-facts div {
                flex-direction: column;
                gap: 2px;
            }


            .profile-facts strong {
                text-align: left;
            }

        }

    </style>

</asp:Content>


<asp:Content ID="MainContent1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <main class="section">

        <div class="container">

            <div class="section-title">

                <div>

                    <h2>
                        My Profile
                    </h2>

                    <p class="muted" style="margin: 4px 0 0;">
                        Keep your student details up to date.
                    </p>

                </div>


                <asp:HyperLink
                    ID="lnkBackDashboard"
                    runat="server"
                    NavigateUrl="~/Dashboard.aspx"
                    CssClass="btn btn-secondary">

                    Back to dashboard

                </asp:HyperLink>

            </div>


            <div class="profile-grid">


                <!-- PROFILE SUMMARY -->

                <aside class="panel profile-card">

                    <div class="profile-avatar">

                        <asp:Label
                            ID="lblAvatarInitials"
                            runat="server"
                            Text="ST" />

                    </div>

                    <h2>

                        <asp:Label
                            ID="lblCardName"
                            runat="server"
                            Text="Student" />

                    </h2>

                    <p class="profile-meta">

                        <asp:Label
                            ID="lblCardDepartment"
                            runat="server"
                            Text="Student" />

                    </p>

                    <span class="badge">
                        Student account
                    </span>


                    <div class="profile-facts">

                        <div>
                            <span>Student ID</span>
                            <strong><asp:Label ID="lblCardStudentId" runat="server" /></strong>
                        </div>

                        <div>
                            <span>Email</span>
                            <strong><asp:Label ID="lblCardEmail" runat="server" /></strong>
                        </div>

                        <div>
                            <span>Username</span>
                            <strong><asp:Label ID="lblCardUsername" runat="server" /></strong>
                        </div>

                    </div>

                </aside>


                <!-- EDITABLE DETAILS -->

                <div class="form-card">

                    <h3 style="margin-top: 0;">
                        Profile details
                    </h3>

                    <p class="muted" style="margin-top: 0;">
                        Student ID and email address are managed by the college
                        and cannot be edited here.
                    </p>


                    <div class="field-grid">


                        <!-- STUDENT ID (READ ONLY) -->

                        <div>

                            <asp:Label
                                ID="lblStudentId"
                                runat="server"
                                AssociatedControlID="txtStudentId"
                                Text="Student ID" />

                            <asp:TextBox
                                ID="txtStudentId"
                                runat="server"
                                ReadOnly="true"
                                CssClass="readonly-input" />

                        </div>


                        <!-- EMAIL (READ ONLY) -->

                        <div>

                            <asp:Label
                                ID="lblEmail"
                                runat="server"
                                AssociatedControlID="txtEmail"
                                Text="Email address" />

                            <asp:TextBox
                                ID="txtEmail"
                                runat="server"
                                ReadOnly="true"
                                CssClass="readonly-input" />

                        </div>


                        <!-- FULL NAME -->

                        <div>

                            <asp:Label
                                ID="lblFullName"
                                runat="server"
                                AssociatedControlID="txtFullName"
                                Text="Full name" />

                            <asp:TextBox
                                ID="txtFullName"
                                runat="server"
                                MaxLength="100" />

                            <asp:RequiredFieldValidator
                                ID="rfvFullName"
                                runat="server"
                                ControlToValidate="txtFullName"
                                ErrorMessage="Full name is required."
                                CssClass="validation"
                                Display="Dynamic" />

                        </div>


                        <!-- USERNAME -->

                        <div>

                            <asp:Label
                                ID="lblUsername"
                                runat="server"
                                AssociatedControlID="txtUsername"
                                Text="Username" />

                            <asp:TextBox
                                ID="txtUsername"
                                runat="server"
                                MaxLength="50" />

                            <asp:RequiredFieldValidator
                                ID="rfvUsername"
                                runat="server"
                                ControlToValidate="txtUsername"
                                ErrorMessage="Username is required."
                                CssClass="validation"
                                Display="Dynamic" />

                            <asp:RegularExpressionValidator
                                ID="revUsername"
                                runat="server"
                                ControlToValidate="txtUsername"
                                ValidationExpression="^[a-zA-Z0-9_]{4,20}$"
                                ErrorMessage="Username must be 4-20 characters and contain only letters, numbers, or underscore."
                                CssClass="validation"
                                Display="Dynamic" />

                        </div>


                        <!-- PHONE -->

                        <div>

                            <asp:Label
                                ID="lblPhone"
                                runat="server"
                                AssociatedControlID="txtPhone"
                                Text="Phone number" />

                            <asp:TextBox
                                ID="txtPhone"
                                runat="server"
                                TextMode="Phone"
                                MaxLength="20" />

                            <asp:RequiredFieldValidator
                                ID="rfvPhone"
                                runat="server"
                                ControlToValidate="txtPhone"
                                ErrorMessage="Phone number is required."
                                CssClass="validation"
                                Display="Dynamic" />

                            <asp:RegularExpressionValidator
                                ID="revPhone"
                                runat="server"
                                ControlToValidate="txtPhone"
                                ValidationExpression="^[6-9][0-9]{9}$"
                                ErrorMessage="Enter a valid 10-digit mobile number."
                                CssClass="validation"
                                Display="Dynamic" />

                        </div>


                        <!-- DATE OF BIRTH -->

                        <div>

                            <asp:Label
                                ID="lblDOB"
                                runat="server"
                                AssociatedControlID="txtDOB"
                                Text="Date of birth" />

                            <asp:TextBox
                                ID="txtDOB"
                                runat="server"
                                TextMode="Date" />

                            <asp:RequiredFieldValidator
                                ID="rfvDOB"
                                runat="server"
                                ControlToValidate="txtDOB"
                                ErrorMessage="Date of birth is required."
                                CssClass="validation"
                                Display="Dynamic" />

                        </div>


                        <!-- GENDER -->

                        <div>

                            <asp:Label
                                ID="lblGender"
                                runat="server"
                                AssociatedControlID="ddlGender"
                                Text="Gender" />

                            <asp:DropDownList
                                ID="ddlGender"
                                runat="server">

                                <asp:ListItem Text="Select gender" Value="" />
                                <asp:ListItem Text="Male" Value="Male" />
                                <asp:ListItem Text="Female" Value="Female" />
                                <asp:ListItem Text="Other" Value="Other" />

                            </asp:DropDownList>

                            <asp:RequiredFieldValidator
                                ID="rfvGender"
                                runat="server"
                                ControlToValidate="ddlGender"
                                InitialValue=""
                                ErrorMessage="Please select your gender."
                                CssClass="validation"
                                Display="Dynamic" />

                        </div>


                        <!-- DEPARTMENT -->

                        <div>

                            <asp:Label
                                ID="lblDepartment"
                                runat="server"
                                AssociatedControlID="ddlDepartment"
                                Text="Department" />

                            <asp:DropDownList
                                ID="ddlDepartment"
                                runat="server">

                                <asp:ListItem Text="Select department" Value="" />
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
                                Display="Dynamic" />

                        </div>


                        <!-- ADDRESS -->

                        <div class="field-full">

                            <asp:Label
                                ID="lblAddress"
                                runat="server"
                                AssociatedControlID="txtAddress"
                                Text="Address" />

                            <asp:TextBox
                                ID="txtAddress"
                                runat="server"
                                TextMode="MultiLine"
                                MaxLength="500" />

                            <asp:RequiredFieldValidator
                                ID="rfvAddress"
                                runat="server"
                                ControlToValidate="txtAddress"
                                ErrorMessage="Address is required."
                                CssClass="validation"
                                Display="Dynamic" />

                        </div>

                    </div>


                    <asp:HiddenField
                        ID="hdnRecordId"
                        runat="server" />


                    <div class="profile-actions">

                        <asp:Button
                            ID="btnSave"
                            runat="server"
                            Text="Save Profile"
                            CssClass="btn btn-primary"
                            OnClick="btnSave_Click" />

                        <asp:Label
                            ID="lblMessage"
                            runat="server"
                            CssClass="profile-message" />

                    </div>

                </div>

            </div>

        </div>

    </main>

</asp:Content>
