$h2JarPath = "C:\Users\kusum\.m2\repository\com\h2database\h2\2.2.224\h2-2.2.224.jar"
$dbUrl = "jdbc:h2:file:d:\projects\patient-management-app\backend\data\patientdb;AUTO_SERVER=TRUE"

Write-Host "Opening SQL Console..." -ForegroundColor Cyan
Write-Host "---------------------------------------------------" -ForegroundColor Gray
Write-Host "Type your SQL queries below. Type 'quit' to exit." -ForegroundColor Yellow
Write-Host "Try checking both tables to see where your data is:" -ForegroundColor Green
Write-Host "1. SELECT * FROM PATIENTS;" -ForegroundColor White
Write-Host "2. SELECT * FROM APPOINTMENTS;" -ForegroundColor White
Write-Host "---------------------------------------------------" -ForegroundColor Gray

try {
    java -cp $h2JarPath org.h2.tools.Shell -url $dbUrl -user sa -password password
}
catch {
    Write-Error "Failed to open console. Ensure Java is installed and backend is running."
}
