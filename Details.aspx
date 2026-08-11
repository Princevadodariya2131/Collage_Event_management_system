<%@ Page Title="Event Details"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Details.aspx.cs"
    Inherits="Collage_Event_management_system.Details" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Event Details

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="HeadContent"
    runat="server">

</asp:Content>


<asp:Content ID="Content3"
    ContentPlaceHolderID="MainContent"
    runat="server">


    <main class="section">

        <!-- =========================
             EVENT DETAILS
        ========================== -->

        <div class="container form-grid">


            <!-- EVENT INFORMATION -->

            <div class="hero-card">

                <span class="eyebrow">
                    Featured concept
                </span>


                <h1>
                    Rooftop Lantern Gala
                </h1>


                <p class="meta">

                    A graceful campus celebration combining
                    performance, light installations, and
                    intimate networking.

                </p>


                <!-- EVENT TAGS -->

                <div class="tag-row">

                    <span class="tag">
                        Culture
                    </span>

                    <span class="tag">
                        Community
                    </span>

                    <span class="tag">
                        Evening
                    </span>

                </div>


                <!-- VOTE BUTTON -->

                <asp:HyperLink
                    ID="lnkVoteNow"
                    runat="server"
                    NavigateUrl="~/VotingResults.aspx"
                    CssClass="btn btn-primary">

                    Vote Now

                </asp:HyperLink>

            </div>


            <!-- EVENT INFORMATION PANEL -->

            <div class="panel">

                <h3>
                    Event information
                </h3>


                <div class="muted-list">

                    <div>
                        Category:
                        <strong>Culture</strong>
                    </div>

                    <div>
                        Location:
                        <strong>Rooftop Terrace</strong>
                    </div>

                    <div>
                        Audience:
                        <strong>300 students</strong>
                    </div>

                    <div>
                        Votes:
                        <strong>1,284</strong>
                    </div>

                </div>

            </div>

        </div>


        <!-- =========================
             COMMENTS
        ========================== -->

        <div class="container"
             style="margin-top: 20px;">

            <div class="panel">

                <h3>
                    Comments & feedback
                </h3>


                <!-- COMMENT 1 -->

                <div class="comment-card">

                    <div class="comment-head">

                        <strong>
                            Nadia
                        </strong>

                        <span class="badge">
                            Loved it
                        </span>

                    </div>


                    <div class="meta">

                        The atmosphere feels premium and
                        memorable. It would attract such a
                        strong audience.

                    </div>

                </div>


                <!-- COMMENT 2 -->

                <div class="comment-card">

                    <div class="comment-head">

                        <strong>
                            Owen
                        </strong>

                        <span class="badge">
                            Great fit
                        </span>

                    </div>


                    <div class="meta">

                        This feels polished and very realistic
                        for the campus culture.

                    </div>

                </div>


            </div>

        </div>

    </main>


</asp:Content>