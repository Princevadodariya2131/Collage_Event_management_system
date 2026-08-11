<%@ Page Title="Voting Results"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="VotingResults.aspx.cs"
    Inherits="Collage_Event_management_system.VotingResults" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Voting Results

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
                    Voting Results
                </h2>

                <span class="badge">
                    Live leaderboard
                </span>

            </div>


            <!-- RESULT CARDS -->

            <div class="grid-3"
                 style="margin-bottom: 18px;">


                <!-- WINNER CARD -->

                <article class="card">

                    <h3>
                        Winner card
                    </h3>

                    <p class="meta">

                        The Rooftop Lantern Gala currently leads
                        the vote with a strong lead across
                        cultural categories.

                    </p>

                </article>


                <!-- RANKINGS -->

                <article class="card">

                    <h3>
                        Rankings
                    </h3>


                    <div class="list-item">

                        <span>
                            1. Rooftop Lantern Gala
                        </span>

                        <strong>
                            1,284
                        </strong>

                    </div>


                    <div class="list-item">

                        <span>
                            2. Innovation Sprint Lab
                        </span>

                        <strong>
                            1,112
                        </strong>

                    </div>


                    <div class="list-item">

                        <span>
                            3. Midnight Study Lounge
                        </span>

                        <strong>
                            892
                        </strong>

                    </div>

                </article>


                <!-- STATISTICS -->

                <article class="card">

                    <h3>
                        Statistics
                    </h3>


                    <div class="list-item">

                        <span>
                            Turnout
                        </span>

                        <strong>
                            84%
                        </strong>

                    </div>


                    <div class="list-item">

                        <span>
                            New votes today
                        </span>

                        <strong>
                            48
                        </strong>

                    </div>

                </article>


            </div>


            <!-- PROGRESS OVERVIEW -->

            <div class="panel">

                <h3>
                    Progress overview
                </h3>


                <!-- EVENT 1 -->

                <div class="list-item">

                    <span>
                        Rooftop Lantern Gala
                    </span>

                    <strong>
                        81%
                    </strong>


                    <div class="progress"
                         style="width: 100%;">

                        <span style="width: 81%;"></span>

                    </div>

                </div>


                <!-- EVENT 2 -->

                <div class="list-item">

                    <span>
                        Innovation Sprint Lab
                    </span>

                    <strong>
                        72%
                    </strong>


                    <div class="progress"
                         style="width: 100%;">

                        <span style="width: 72%;"></span>

                    </div>

                </div>


                <!-- EVENT 3 -->

                <div class="list-item">

                    <span>
                        Midnight Study Lounge
                    </span>

                    <strong>
                        58%
                    </strong>


                    <div class="progress"
                         style="width: 100%;">

                        <span style="width: 58%;"></span>

                    </div>

                </div>


            </div>

        </div>

    </main>


</asp:Content>