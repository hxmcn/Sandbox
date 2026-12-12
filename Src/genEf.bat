cd SandboxDb

rem postgresql:
dotnet ef dbcontext scaffold ^
  "Host=db.hwares.com;Port=5432;Database=hwares_log;Username=ulog;Password=log20Master26;TrustServerCertificate=true" ^
  Npgsql.EntityFrameworkCore.PostgreSQL -o HWaresLog --force

rem SQL Server on linux
dotnet ef dbcontext scaffold ^
  "server=hwares.com;database=Sandbox;uid=dev;password=dev26user12HYX;TrustServerCertificate=True;MultiSubnetFailover=True" ^
  Microsoft.EntityFrameworkCore.SqlServer -o SSSandbox --force

cd ..

cd TestSandbox
dotnet publish . --sc -r linux-x64 -c release -o c:\publish\LinuxConsole
pause