<%@ Page Title="Browse Event Ideas"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Browse.aspx.cs"
    Inherits="Collage_Event_management_system.Browse" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Browse Event Ideas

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
                    Browse Event Ideas
                </h2>


                <asp:HyperLink
                    ID="lnkSubmitIdea"
                    runat="server"
                    NavigateUrl="~/Submit.aspx"
                    CssClass="btn btn-secondary">

                    Submit New Idea

                </asp:HyperLink>

            </div>


            <!-- SEARCH -->

            <div class="card"
                 style="margin-bottom: 16px;">

                <asp:TextBox
                    ID="txtSearch"
                    runat="server"
                    CssClass="form-control"
                    placeholder="Search ideas, keywords, or categories">
                </asp:TextBox>

            </div>


            <!-- CATEGORY FILTERS -->

            <div class="tag-row"
                 style="margin-bottom: 16px;">

                <asp:LinkButton
                    ID="btnAll"
                    runat="server"
                    CssClass="tag"
                    Text="All">
                </asp:LinkButton>


                <asp:LinkButton
                    ID="btnAcademic"
                    runat="server"
                    CssClass="tag"
                    Text="Academic">
                </asp:LinkButton>


                <asp:LinkButton
                    ID="btnCulture"
                    runat="server"
                    CssClass="tag"
                    Text="Culture">
                </asp:LinkButton>


                <asp:LinkButton
                    ID="btnWellness"
                    runat="server"
                    CssClass="tag"
                    Text="Wellness">
                </asp:LinkButton>


                <asp:LinkButton
                    ID="btnInnovation"
                    runat="server"
                    CssClass="tag"
                    Text="Innovation">
                </asp:LinkButton>

            </div>


            <!-- EVENT CARDS -->

            <div class="grid-3">


                <!-- EVENT 1 -->

                <article class="card event-card">

                    <div class="event-image"></div>


                    <div class="event-head">

                        <h3>
                            Lantern Walk
                        </h3>


                        <span class="badge">
                            1.2k votes
                        </span>

                    </div>


                    <p class="meta">

                        A refined evening walk featuring
                        student performances and warm lighting.

                    </p>


                    <div class="list-item">

                        <span>
                            Culture
                        </span>


                        <asp:HyperLink
                            ID="lnkView1"
                            runat="server"
                            NavigateUrl="~/Details.aspx"
                            CssClass="btn btn-secondary">

                            View

                        </asp:HyperLink>

                    </div>

                </article>


                <!-- EVENT 2 -->

                <article class="card event-card">

                    <div class="event-image"></div>


                    <div class="event-head">

                        <h3>
                            Design Critique Salon
                        </h3>


                        <span class="badge">
                            978 votes
                        </span>

                    </div>


                    <p class="meta">

                        A premium critique space for creative
                        work and collaborative development.

                    </p>


                    <div class="list-item">

                        <span>
                            Academic
                        </span>


                        <asp:HyperLink
                            ID="lnkView2"
                            runat="server"
                            NavigateUrl="~/Details.aspx"
                            CssClass="btn btn-secondary">

                            View

                        </asp:HyperLink>

                    </div>

                </article>


                <!-- EVENT 3 -->

                <article class="card event-card">

                    <div class="event-image"></div>


                    <div class="event-head">

                        <h3>
                            Quiet Reset Lab
                        </h3>


                        <span class="badge">
                            830 votes
                        </span>

                    </div>


                    <p class="meta">

                        A thoughtful wellness event centered
                        on restoration and guided reflection.

                    </p>


                    <div class="list-item">

                        <span>
                            Wellness
                        </span>


                        <asp:HyperLink
                            ID="lnkView3"
                            runat="server"
                            NavigateUrl="~/Details.aspx"
                            CssClass="btn btn-secondary">

                            View

                        </asp:HyperLink>

                    </div>

                </article>


            </div>

        </div>

    </main>


</asp:Content>