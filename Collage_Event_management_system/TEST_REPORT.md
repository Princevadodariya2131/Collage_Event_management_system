# College Event Management System — Test Report

## Environment

- Project type: ASP.NET Web Forms
- Framework: .NET Framework 4.7.2
- Language: C#
- Database: SQL Server LocalDB
- IDE target: Visual Studio 2022

## Static checks completed in this workspace

| Check | Result |
|---|---|
| `Web.config` XML is well-formed | PASS |
| `.csproj` XML is well-formed | PASS |
| Explicit project file references exist | PASS |
| ASPX code-behind files exist | PASS |
| Markup event handlers have matching methods | PASS |
| Code-behind control references exist in markup/designer files | PASS |
| C# brace, parenthesis, and bracket balance | PASS |
| Database setup defines `CE_Ideas` | PASS |
| Database setup defines `CE_IdeaVotes` | PASS |
| Database setup defines `CE_Comments` | PASS |
| Database setup defines `CE_Notifications` | PASS |
| Unique constraint prevents duplicate votes per idea/student | PASS by SQL source inspection |
| Main user-input queries use SQL parameters | PASS by source inspection |
| Category query-string filtering uses a parameter | PASS by source inspection |
| Student submission and admin review create notification records | PASS by source inspection |
| Notification page supports marking a notification as read | PASS by source inspection |

**Static result: 16 checks passed.** These checks verify source and project structure. They are not a substitute for compiling and running the site.

## Runtime tests still required on Windows

This workspace does not have Visual Studio, IIS Express, or SQL Server LocalDB, so the following end-to-end tests have not been represented as passed.

1. Open `Collage_Event_management_system.sln` in Visual Studio 2022 and run **Build > Rebuild Solution**.
2. Attach or open `App_Data/college_event_management.mdf` in SQL Server Object Explorer.
3. Execute `Database/Setup.sql` against the `college_event_management` database.
4. Run the website using IIS Express.
5. Register a student using valid details; confirm the account is saved.
6. Try registering with the same email, username, and student ID; confirm duplicates are rejected.
7. Log in with the new account; confirm a wrong password is rejected.
8. Open `Dashboard.aspx`, `Profile.aspx`, `Submit.aspx`, and `Notifications.aspx` while signed out; confirm they redirect to login.
9. Submit an idea; confirm it appears in admin moderation and a submission notification appears for the student.
10. Sign in as admin; approve the idea; confirm it appears in `Browse.aspx`.
11. Reject another idea; confirm its status changes and the submitter receives a notification.
12. Vote for an approved idea; confirm the count increases and the success message remains visible.
13. Vote for the same idea a second time; confirm the duplicate vote is blocked.
14. Add a comment; confirm it appears in Comments & Feedback.
15. Update the student profile; confirm the changes persist after reloading.
16. Mark a notification as read; confirm the unread count decreases.
17. Search for ideas and open each category page; confirm category filtering works.
18. Delete an idea from admin moderation; confirm its votes/comments are removed and it no longer appears publicly.
19. Test the layout at desktop width and a narrow mobile width.
20. Check that no SQL exception or yellow error page appears during these flows.

## Known scope and limitations

- This version is centered on student-submitted event ideas, approval, voting, comments, and notifications. It does not yet include full event scheduling, event-seat registration, attendance, or certificate generation.
- The app uses a classroom demo administrator account configured in `Web.config`. Change it before sharing the project. For a production system, administrator credentials should be stored and verified more securely.
- The ZIP includes two MDF files from the original project. This version is configured to use `App_Data/college_event_management.mdf`; it does not automatically migrate data from `Students.mdf`.
- The setup script adds missing common student columns to older `Students` tables, but databases with a substantially different schema may need a manual migration.
