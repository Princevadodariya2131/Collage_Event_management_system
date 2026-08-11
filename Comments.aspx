<%@ Page Title="Comments & Feedback"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Comments.aspx.cs"
    Inherits="Collage_Event_management_system.Comments" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">

    Comments & Feedback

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
                    Comments & Feedback
                </h2>

                <span class="badge">
                    Community insights
                </span>

            </div>


            <!-- COMMENTS PANEL -->

            <div class="panel">


                <!-- COMMENT 1 -->

                <div class="comment-card">

                    <div class="comment-head">

                        <strong>
                            Sophia
                        </strong>

                        <span class="badge">
                            Helpful
                        </span>

                    </div>


                    <div class="meta">

                        The concept is strong, though it would
                        benefit from a clearer budget overview.

                    </div>

                </div>


                <!-- COMMENT 2 -->

                <div class="comment-card">

                    <div class="comment-head">

                        <strong>
                            Lucas
                        </strong>

                        <span class="badge">
                            Supportive
                        </span>

                    </div>


                    <div class="meta">

                        This feels imaginative, timely, and very
                        aligned with student interests.

                    </div>

                </div>


            </div>

        </div>

    </main>


</asp:Content>