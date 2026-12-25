# Academy Backend — المرحلة 0 + 1 (Auth والمستخدمين)

## المطلوب على جهازك
.NET SDK (LTS) • Docker (للـ PostgreSQL) • VS Code أو Visual Studio أو Rider

## 1) قاعدة البيانات
```
docker compose up -d
```
بيعمل database اسمها `academy` وبيشغّل `db/01_schema.sql` ثم `db/02_auth_tables.sql` تلقائيًا (أول تشغيل بس).
لو عايز تعيد من الأول: `docker compose down -v` ثم `docker compose up -d`.

## 2) إنشاء المشروع (من الـ folder ده)
```
dotnet new sln -n Academy
dotnet new classlib -n Academy.Domain
dotnet new classlib -n Academy.Infrastructure
dotnet new webapi -n Academy.Api --use-controllers
dotnet sln add Academy.Domain Academy.Infrastructure Academy.Api

dotnet add Academy.Infrastructure reference Academy.Domain
dotnet add Academy.Api reference Academy.Infrastructure Academy.Domain

dotnet add Academy.Infrastructure package Npgsql.EntityFrameworkCore.PostgreSQL
dotnet add Academy.Infrastructure package EFCore.NamingConventions
dotnet add Academy.Infrastructure package BCrypt.Net-Next
dotnet add Academy.Infrastructure package Microsoft.IdentityModel.JsonWebTokens
dotnet add Academy.Infrastructure package Microsoft.Extensions.Options.ConfigurationExtensions
dotnet add Academy.Api package Microsoft.AspNetCore.Authentication.JwtBearer
dotnet add Academy.Api package Swashbuckle.AspNetCore
```
بعدها **امسح** ملفات القالب:
`Academy.Domain/Class1.cs` و `Academy.Infrastructure/Class1.cs` و `Academy.Api/WeatherForecast.cs` و `Academy.Api/Controllers/WeatherForecastController.cs`

الملفات اللي في الـ zip بالفعل في مكانها الصح جوه نفس الـ folders، فلو فكيت الـ zip في نفس المكان قبل أو بعد الأوامر (وافق على الاستبدال) هتبقى في مكانها.

## 3) التشغيل
```
dotnet run --project Academy.Api --launch-profile https
```
افتح `/swagger` (الـ port بيتكتب في الـ console). للتجربة استخدم `auth.http` (VS Code REST Client أو Rider) أو Postman.
الـ Admin الأول: `admin@academy.local` / `ChangeMe-12345` (من `appsettings.Development.json`، غيّره).

## Endpoints
| | |
|---|---|
| `POST /auth/login` `/auth/refresh` `/auth/logout` | الـ refresh token في httpOnly cookie |
| `POST /auth/set-password` | من رابط الدعوة / الـ reset |
| `POST /auth/change-password` `GET /auth/me` | لأي مستخدم مسجّل |
| `GET/POST /users`, `PATCH /users/{id}` | Admin فقط |
| `POST /users/{id}/deactivate` `/activate` `/reset-password` | Admin فقط |

## للـ Production
- الإعدادات من environment variables: `Jwt__Key`, `ConnectionStrings__Default`, `App__FrontendBaseUrl`, `Cors__Origins__0`... وما تحطش الـ secrets في الـ git.
- شيل `Seed:*` بعد إنشاء أول Admin وغيّر باسورده.
- HTTPS إجباري (الـ cookie Secure). ولو وراء Nginx فعّل Forwarded Headers عشان الـ rate limit يشوف الـ IP الحقيقي.
- الـ frontend: لو `mustChangePassword = true` في رد الـ login وجّه المستخدم لتغيير الباسورد.
- إرسال الرابط بالإيميل لسه: حاليًا الـ Admin بياخد `setupLink` من الرد ويبعته للموظف.
