# Run and test the project in Visual Studio 2022

## Before you start

1. Extract the ZIP to a normal folder.
2. Open `Collage_Event_management_system.sln`.
3. Make sure SQL Server Express LocalDB is installed.
4. In **View > SQL Server Object Explorer**, connect to `(localdb)\\MSSQLLocalDB`.
5. Attach `App_Data/college_event_management.mdf` if it is not already attached.
6. Open `Database/Setup.sql`, select the `college_event_management` database, and execute the script.
7. Set `Home.aspx` as the start page and press **F5**.

## Student test flow

- [ ] Register a new student.
- [ ] Confirm duplicate email, username, and student ID are rejected.
- [ ] Log in with the correct password.
- [ ] Confirm a wrong password is rejected.
- [ ] Open Dashboard and Profile.
- [ ] Update the profile and confirm the new details persist.
- [ ] Submit an idea.
- [ ] Open Notifications and confirm the submission notice appears.
- [ ] Log out and confirm protected pages return to login.
- [ ] Sign in again and browse approved ideas.
- [ ] Search by title and filter by category.
- [ ] Vote for an approved idea and confirm the message and count update.
- [ ] Vote for the same idea again and confirm duplicate voting is blocked.
- [ ] Post a comment and confirm it appears in the comment list.
- [ ] Mark a notification as read and confirm the unread count changes.

## Administrator test flow

- [ ] Open Admin and sign in with the classroom demo credentials in `README_SETUP.md`.
- [ ] Search the idea list.
- [ ] Approve a pending idea and confirm the student receives a notification.
- [ ] Reject an idea and confirm the status and notification update.
- [ ] Delete a test idea and confirm it is removed from public pages.
- [ ] Log out and confirm the admin page asks for login again.

## Build and layout checks

- [ ] **Build > Rebuild Solution** completes without errors.
- [ ] The home page opens without an exception.
- [ ] All navbar and dashboard links work.
- [ ] Check layout at desktop and mobile widths.
- [ ] Confirm no yellow ASP.NET error page appears during normal use.

If a test fails, copy the full Visual Studio error text or take a screenshot of the browser error page before changing the code.
