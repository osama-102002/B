# Merged backend package (security2 + the read-scope/TimeHelper fixes) — unbuilt, unrun. Build first.

Copy over your project, same paths, then: dotnet build.

From security2 (kept as is): AuthController, AuthService, PasswordService, ChildrenService, Limits, DependencyInjection,
UserService, Program.cs  — lock per (account + IP), Admin notification "AccountLocked", password rules, one-use setup link,
no false refresh-reuse alarms, production start checks, audit in one transaction.

Added on top:
- NEW TimeHelper.cs, DbErrorMapper.cs (the build failed without them).
- Instructor read scope: ChildHistory (own sessions only), ChildCard, Enrollments (children they teach), Teams members
  (teams they have a session with). Admission GET and homework-deliveries GET: Admin + TeamLead only.
- Program.cs: login 20/min/IP, refresh 120/min/IP (offices share one IP).
- AuthService: account-wide failure limit 20 -> 60 (20 meant only 4 addresses were enough to lock the Admin out).
- UserService: changing an Instructor's role with upcoming sessions -> 409 (deactivate already was).

Frontend to do: Notifications.tsx needs  AccountLocked: { title: 'Account locked', text: 'Too many wrong passwords on an account.' }
and a link target (e.g. /users) in target().
