# College Event Management System

This is an ASP.NET Web Forms project for .NET Framework 4.7.2, using C#, SQL Server LocalDB, and Visual Studio 2022.

## Main features

- Student registration and login
- Password hashing for new accounts (PBKDF2 with a random salt)
- Student dashboard with database counts
- Student profile editing
- Submit event ideas for review
- Browse approved ideas and search by title/category
- Vote once per approved idea
- Voting results ranked by vote count
- Comments on approved ideas
- Notifications when an idea is submitted or reviewed, with mark-as-read support
- Administrator sign-in and idea moderation (approve/reject/delete)
- Shared responsive layout and logout

## Open the project

1. Extract the ZIP file to a normal folder (not inside a ZIP preview).
2. Open `Collage_Event_management_system.sln` in Visual Studio 2022.
3. Allow NuGet restore if Visual Studio asks.
4. Confirm that SQL Server Express LocalDB is installed.
5. In Visual Studio, open **View > SQL Server Object Explorer**.
6. Connect to `(localdb)\\MSSQLLocalDB`.
7. Open `App_Data/college_event_management.mdf` or attach it if it is not already attached.
8. Open `Database/Setup.sql`, select the `college_event_management` database, and execute the script. If the database is not listed, attach the MDF first.
9. Check that `Web.config` uses `|DataDirectory|\\college_event_management.mdf`.
10. Set `Home.aspx` as the start page and press **F5**.

The setup script creates the tables used by this version if they do not exist. It keeps existing student records and adjusts the `Students.Password` column to hold password hashes.

## Demo accounts

Student: register an account from the website.

Administrator demo credentials:
- Email: `admin@college.local`
- Password: `ChangeMe123!`

Change these values in `Web.config` before sharing the project or deploying it. This simple configuration-based admin login is for a classroom demo, not a production deployment.

## Recommended demonstration sequence

1. Register a student account.
2. Sign in as the student.
3. Submit an event idea.
4. Sign out.
5. Open **Admin** and sign in with the demo administrator credentials.
6. Open Manage Event Ideas and change the idea's status to Approved.
   - Use Approve or Reject to set an idea status directly.
7. Sign out and sign in as the student again.
8. Browse ideas, vote, and verify the vote count on Voting Results.
9. Try voting for the same idea again; the database unique constraint should prevent a second vote.
10. Add a comment and update the student profile.

## Database files

The configured database is `App_Data/college_event_management.mdf`. The ZIP also contains an older `Students.mdf` file; this version does not use that second database. Keep the two databases separate and do not change the connection string to the older file unless you intentionally migrate the schema.

## Important notes

- The image upload control was removed because the original code did not save uploaded images.
- Attendance and certificate management are not implemented in this version.
- The code uses parameterized SQL for user input.
- New passwords are hashed. For compatibility, old plain-text passwords can still be verified once; after a successful login they are replaced with a hash.
- This project was statically inspected in the current environment, but a full IIS Express + SQL Server LocalDB run must be completed on Windows with Visual Studio because those Windows components are unavailable in this environment.
