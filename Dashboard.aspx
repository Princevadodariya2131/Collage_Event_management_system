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
                            14
                        </div>

                    </div>


                    <!-- TOTAL VOTES -->

                    <div class="kpi">

                        <div class="label">
                            Total votes
                        </div>

                        <div class="value">
                            1,280
                        </div>

                    </div>


                    <!-- APPROVED IDEAS -->

                    <div class="kpi">

                        <div class="label">
                            Approved ideas
                        </div>

                        <div class="value">
                            6
                        </div>

                    </div>


                    <!-- RECENT ACTIVITY -->

                    <div class="kpi">

                        <div class="label">
                            Recent activity
                        </div>

                        <div class="value">
                            +18%
                        </div>

                    </div>


                </div>


                <!-- =========================
                     DASHBOARD CARDS
                ========================== -->

                <div class="grid-3">


                    <!-- RECENT ACTIVITY -->

                    <article class="card">

                        <h3>
                            Recent Activity
                        </h3>


                        <div class="list-item">

                            <span>
                                New vote received
                            </span>

                            <strong>
                                2h ago
                            </strong>

                        </div>


                        <div class="list-item">

                            <span>
                                Idea approved
                            </span>

                            <strong>
                                5h ago
                            </strong>

                        </div>


                        <div class="list-item">

                            <span>
                                Comment added
                            </span>

                            <strong>
                                Today
                            </strong>

                        </div>

                    </article>


                    <!-- NOTIFICATIONS -->

                    <article class="card">

                        <h3>
                            Notifications
                        </h3>


                        <div class="list-item">

                            <span>
                                Faculty review complete
                            </span>

                            <strong>
                                New
                            </strong>

                        </div>


                        <div class="list-item">

                            <span>
                                Event reminder
                            </span>

                            <strong>
                                2 days
                            </strong>

                        </div>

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