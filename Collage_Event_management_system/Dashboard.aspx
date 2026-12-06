<%@ Page Title="Student Dashboard"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Dashboard.aspx.cs"
    Inherits="Collage_Event_management_system.Dashboard" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Student Dashboard

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="HeadContent"
    runat="server">

</asp:Content>


<asp:Content ID="Content3"
    ContentPlaceHolderID="MainContent"
    runat="server">


    <main class="section">

        <div class="container layout">


            <!-- =========================
                 SIDEBAR
            ========================== -->

            <aside class="panel sidebar-card">


                <!-- SIDEBAR BRAND -->

                <div class="brand"
                     style="margin-bottom: 16px;">

                    <span class="brand-mark">
                        ◆
                    </span>

                    <span>
                        Student Hub
                    </span>

                </div>


                <!-- SIDEBAR NAVIGATION -->

                <div class="sidebar-nav">


                    <asp:HyperLink
                        ID="lnkOverview"
                        runat="server"
                        NavigateUrl="~/Dashboard.aspx"
                        CssClass="active">

                        Overview

                    </asp:HyperLink>


                    <asp:HyperLink
                        ID="lnkSubmitIdea"
                        runat="server"
                        NavigateUrl="~/Submit.aspx">

                        Submit Idea

                    </asp:HyperLink>


                    <asp:HyperLink
                        ID="lnkBrowseIdeas"
                        runat="server"
                        NavigateUrl="~/Browse.aspx">

                        Browse Ideas

                    </asp:HyperLink>


                    <asp:HyperLink
                        ID="lnkVotingResults"
                        runat="server"
                        NavigateUrl="~/VotingResults.aspx">

                        Voting Results

                    </asp:HyperLink>


                    <asp:HyperLink
                        ID="lnkComments"
                        runat="server"
                        NavigateUrl="~/Comments.aspx">

                        Comments

                    </asp:HyperLink>


                    <asp:HyperLink
                        ID="lnkNotifications"
                        runat="server"
                        NavigateUrl="~/Notifications.aspx">

                        Notifications

                    </asp:HyperLink>


                    <asp:HyperLink
                        ID="lnkProfile"
                        runat="server"
                        NavigateUrl="~/Profile.aspx">

                        Profile

                    </asp:HyperLink>


                </div>

            </aside>


            <!-- =========================
                 DASHBOARD CONTENT
            ========================== -->

            <div class="cards-grid">


                <!-- KPI SECTION -->

                <div class="kpis">


                    <!-- TOTAL IDEAS -->

                    <div class="kpi">

                        <div class="label">
                            Total ideas
                        </div>

                        <div class="value">
                            <asp:Label ID="lblTotalIdeas" runat="server" Text="0" />
                        </div>

                    </div>


                    <!-- TOTAL VOTES -->

                    <div class="kpi">

                        <div class="label">
                            Total votes
                        </div>

                        <div class="value">
                            <asp:Label ID="lblTotalVotes" runat="server" Text="0" />
                        </div>

                    </div>


                    <!-- APPROVED IDEAS -->

                    <div class="kpi">

                        <div class="label">
                            Approved ideas
                        </div>

                        <div class="value">
                            <asp:Label ID="lblApprovedIdeas" runat="server" Text="0" />
                        </div>

                    </div>


                    <!-- MY IDEAS -->

                    <div class="kpi">

                        <div class="label">
                            My ideas
                        </div>

                        <div class="value">
                            <asp:Label ID="lblMyIdeas" runat="server" Text="0" />
                        </div>

                    </div>


                </div>


                <div class="card-row">


                    <article class="card">
                        <h3>My ideas</h3>
                        <p class="meta">Check the status of the ideas you have submitted. An administrator review update will appear in your notifications.</p>
                        <asp:HyperLink runat="server" NavigateUrl="~/Notifications.aspx" CssClass="btn btn-secondary">View notifications</asp:HyperLink>
                    </article>


                    <!-- BROWSE IDEAS -->

                    <article class="card">
                        <h3>Browse ideas</h3>
                        <p class="meta">Explore approved campus event ideas and vote for the ones you support.</p>
                        <asp:HyperLink runat="server" NavigateUrl="~/Browse.aspx" CssClass="btn btn-secondary">Browse ideas</asp:HyperLink>
                    </article>


                    <!-- SUGGESTED NEXT STEP -->

                    <article class="card">

                        <h3>
                            Suggested next step
                        </h3>


                        <p class="meta">

                            Elevate your latest submission
                            with a refined visual concept
                            and stronger narrative.

                        </p>


                        <asp:HyperLink
                            ID="lnkSubmitAnotherIdea"
                            runat="server"
                            NavigateUrl="~/Submit.aspx"
                            CssClass="btn btn-primary">

                            Submit another idea

                        </asp:HyperLink>

                    </article>


                </div>

            </div>

        </div>

    </main>


</asp:Content>