# Build context = the backend folder (where Academy.slnx lives)
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY Academy.Domain/*.csproj Academy.Domain/
COPY Academy.Infrastructure/*.csproj Academy.Infrastructure/
COPY Academy.Api/*.csproj Academy.Api/
RUN dotnet restore Academy.Api/Academy.Api.csproj
COPY . .
RUN dotnet publish Academy.Api/Academy.Api.csproj -c Release -o /app --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
ENV ASPNETCORE_ENVIRONMENT=Production \
    DOTNET_gcServer=0
COPY --from=build /app .
USER app
EXPOSE 8080
# Railway injects PORT at runtime. A fixed ENV here would ignore it.
ENTRYPOINT ["/bin/sh", "-c", "export ASPNETCORE_URLS=http://+:${PORT:-8080}; exec dotnet Academy.Api.dll"]
