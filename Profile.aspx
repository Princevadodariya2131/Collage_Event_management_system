<%@ Page Title="Student Profile"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Profile.aspx.cs"
    Inherits="Collage_Event_management_system.Profile" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Student Profile

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="HeadContent"
    runat="server">

    <style>
        .muted-list {
            display: grid;
            gap: 14px;
            color: var(--text-muted);
        }
    </style>

</asp:Content>


<asp:Content ID="Content3"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <main class="section">

        <div class="container form-grid">


            <!-- PROFILE CARD -->

            <div class="panel">

                <div class="avatar"
                     style="width:64px;height:64px;margin-bottom:12px;">

                    AM

                </div>

                <h2>
                    Ava Martinez
                </h2>

                <p class="meta">
                    Design & Innovation • Senior Student
                </p>

                <div class="tag-row">

                    <span class="tag">
                        14 ideas submitted
                    </span>

                    <span class="tag">
                        1,280 votes
                    </span>

                </div>

            </div>


            <!-- PROFILE DETAILS -->

            <div class="panel">

                <h3>
                    Profile Details
                </h3>

                <div class="muted-list">

                    <div>
                        <strong>Email:</strong>
                        ava@university.edu
                    </div>

                    <div>
                        <strong>Focus:</strong>
                        Creative events and campus storytelling
                    </div>

                    <div>
                        <strong>Status:</strong>
                        Active contributor
                    </div>

                </div>

            </div>

        </div>

    </main>

</asp:Content>