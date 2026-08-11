<%@ Page Title="Event Categories"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Categories.aspx.cs"
    Inherits="Collage_Event_management_system.Categories" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Event Categories

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="HeadContent"
    runat="server">

</asp:Content>


<asp:Content ID="Content3"
    ContentPlaceHolderID="MainContent"
    runat="server">


    <main class="section">

        <div class="container">


            <!-- PAGE HEADER -->

            <div class="section-title">

                <h2>
                    Event Categories
                </h2>

                <span class="badge">
                    Organized by vibe
                </span>

            </div>


            <!-- CATEGORY CARDS -->

            <div class="grid-3">


                <!-- ACADEMIC -->

                <div class="card">

                    <h3>
                        Academic
                    </h3>

                    <p class="meta">
                        Intellectually driven sessions
                        and thought leadership.
                    </p>

                </div>


                <!-- CULTURE -->

                <div class="card">

                    <h3>
                        Culture
                    </h3>

                    <p class="meta">
                        Artistic, expressive, and
                        community-centered experiences.
                    </p>

                </div>


                <!-- INNOVATION -->

                <div class="card">

                    <h3>
                        Innovation
                    </h3>

                    <p class="meta">
                        Experimental spaces for building
                        and prototyping new ideas.
                    </p>

                </div>


                <!-- WELLNESS -->

                <div class="card">

                    <h3>
                        Wellness
                    </h3>

                    <p class="meta">
                        Restorative experiences that support
                        balance and reflection.
                    </p>

                </div>


                <!-- COMMUNITY -->

                <div class="card">

                    <h3>
                        Community
                    </h3>

                    <p class="meta">
                        Inclusive gatherings that strengthen
                        campus belonging.
                    </p>

                </div>


                <!-- SOCIAL -->

                <div class="card">

                    <h3>
                        Social
                    </h3>

                    <p class="meta">
                        Celebratory experiences designed
                        for connection and energy.
                    </p>

                </div>


            </div>

        </div>

    </main>


</asp:Content>