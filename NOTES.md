# Backend v4 (apply on top of: original + security1 + "merged")
Copy everything into the backend project root keeping the paths, choose Replace. It includes the scheduling-clash patch
(Scheduling.cs, TimeHelper.cs, SessionsService.cs), so you do NOT need to apply that one separately.

## Database — run once, in this order, on your existing DB
  db/06_team_schedule.sql   teams.instructor_id / schedule_day / schedule_time (+ backfills the instructor from each team's sessions)
  db/07_indexes.sql         5 indexes (safe to re-run)
Teams with no sessions yet keep instructor_id = NULL: assign one in the app (the instructor can't see the team until then).

## What changed
* Teams: instructor + usual weekly slot (create / edit / deactivate via PATCH /teams/{id}); GET /teams/instructors for the picker (Admin, TeamLead).
* Instructor scope: sees only the teams they lead (or have a session with) and the children in them (+ children on their sessions).
* Follow-ups: an EXCUSED child of a Basic session shows up for a Recap once that session is closed (field `reason`: Absent | Excused | Incomplete).
* GET /my/badges: the four menu counts in one cheap call.
* POST /children/{id}/admission/accept-direct (Admin): accept a Pending child without a Free Session.
* One scheduled Free session per child is now race-free (checked under the scheduling lock).
* AsSplitQuery on session and homework detail queries; CORS limited to the methods/headers the app uses.
Not compiled or run by the author of this patch: run `dotnet build` first.
