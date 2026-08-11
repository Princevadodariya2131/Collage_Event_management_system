<%@ Page Title="Submit Event Idea"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Submit.aspx.cs"
    Inherits="Collage_Event_management_system.Submit" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Submit Event Idea

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="HeadContent"
    runat="server">

    <style>

        .submit-form-group {
            margin-bottom: 2px;
        }

        .validation {
            color: #c0392b;
            font-size: 0.82rem;
            display: block;
            margin-top: -8px;
            margin-bottom: 10px;
        }

        .submit-button {
            width: 100%;
            margin-top: 8px;
        }

    </style>

</asp:Content>


<asp:Content ID="Content3"
    ContentPlaceHolderID="MainContent"
    runat="server">


    <main class="section">

        <div class="container form-grid">


            <!-- LEFT INFORMATION PANEL -->

            <div class="hero-card">

                <span class="eyebrow">
                    Proposal Studio
                </span>


                <h1>
                    Present a campus event idea
                    with clarity and polish.
                </h1>


                <p class="meta">

                    This elegant submission view highlights
                    the details that matter most to reviewers
                    and voters.

                </p>

            </div>


            <!-- SUBMISSION FORM -->

            <div class="form-card">

                <h2>
                    Submit Event Idea
                </h2>


                <!-- EVENT TITLE -->

                <div class="submit-form-group">

                    <asp:Label
                        ID="lblEventTitle"
                        runat="server"
                        AssociatedControlID="txtEventTitle"
                        Text="Event title">
                    </asp:Label>


                    <asp:TextBox
                        ID="txtEventTitle"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Moonlight Innovation Fair">
                    </asp:TextBox>


                    <asp:RequiredFieldValidator
                        ID="rfvEventTitle"
                        runat="server"
                        ControlToValidate="txtEventTitle"
                        ErrorMessage="Event title is required."
                        CssClass="validation"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>

                </div>


                <!-- CATEGORY -->

                <div class="submit-form-group">

                    <asp:Label
                        ID="lblCategory"
                        runat="server"
                        AssociatedControlID="ddlCategory"
                        Text="Category">
                    </asp:Label>


                    <asp:DropDownList
                        ID="ddlCategory"
                        runat="server"
                        CssClass="form-control">

                        <asp:ListItem
                            Text="Select category"
                            Value="">
                        </asp:ListItem>

                        <asp:ListItem
                            Text="Academic"
                            Value="Academic">
                        </asp:ListItem>

                        <asp:ListItem
                            Text="Culture"
                            Value="Culture">
                        </asp:ListItem>

                        <asp:ListItem
                            Text="Wellness"
                            Value="Wellness">
                        </asp:ListItem>

                    </asp:DropDownList>


                    <asp:RequiredFieldValidator
                        ID="rfvCategory"
                        runat="server"
                        ControlToValidate="ddlCategory"
                        InitialValue=""
                        ErrorMessage="Please select a category."
                        CssClass="validation"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>

                </div>


                <!-- SHORT DESCRIPTION -->

                <div class="submit-form-group">

                    <asp:Label
                        ID="lblShortDescription"
                        runat="server"
                        AssociatedControlID="txtShortDescription"
                        Text="Short description">
                    </asp:Label>


                    <asp:TextBox
                        ID="txtShortDescription"
                        runat="server"
                        CssClass="form-control"
                        placeholder="A refined evening celebration for students and faculty">
                    </asp:TextBox>


                    <asp:RequiredFieldValidator
                        ID="rfvShortDescription"
                        runat="server"
                        ControlToValidate="txtShortDescription"
                        ErrorMessage="Short description is required."
                        CssClass="validation"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>

                </div>


                <!-- DETAILED DESCRIPTION -->

                <div class="submit-form-group">

                    <asp:Label
                        ID="lblDetailedDescription"
                        runat="server"
                        AssociatedControlID="txtDetailedDescription"
                        Text="Detailed description">
                    </asp:Label>


                    <asp:TextBox
                        ID="txtDetailedDescription"
                        runat="server"
                        TextMode="MultiLine"
                        CssClass="form-control"
                        placeholder="Outline the atmosphere, goals, audience, and why this would be special...">
                    </asp:TextBox>


                    <asp:RequiredFieldValidator
                        ID="rfvDetailedDescription"
                        runat="server"
                        ControlToValidate="txtDetailedDescription"
                        ErrorMessage="Detailed description is required."
                        CssClass="validation"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>

                </div>


                <!-- IMAGE UPLOAD -->

                <div class="submit-form-group">

                    <asp:Label
                        ID="lblImage"
                        runat="server"
                        AssociatedControlID="fuImage"
                        Text="Image upload">
                    </asp:Label>


                    <asp:FileUpload
                        ID="fuImage"
                        runat="server"
                        CssClass="form-control" />

                </div>


                <!-- SUBMIT BUTTON -->

                <asp:Button
                    ID="btnSubmitIdea"
                    runat="server"
                    Text="Submit Idea"
                    CssClass="btn btn-primary submit-button"
                    OnClick="btnSubmitIdea_Click" />


                <!-- STATUS MESSAGE -->

                <asp:Label
                    ID="lblMessage"
                    runat="server"
                    CssClass="meta">
                </asp:Label>


            </div>

        </div>

    </main>


</asp:Content>