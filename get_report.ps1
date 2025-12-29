$h2JarPath = "C:\Users\kusum\.m2\repository\com\h2database\h2\2.2.224\h2-2.2.224.jar"
$dbUrl = "jdbc:h2:file:d:\projects\patient-management-app\backend\data\patientdb;AUTO_SERVER=TRUE"
$query = "SELECT PATIENT_NAME, DOCTOR_NAME, DATE FROM APPOINTMENTS;"

Write-Host "Fetching Appointment Report..." -ForegroundColor Cyan
Write-Host "---------------------------------------------------" -ForegroundColor Gray

try {
    java -cp $h2JarPath org.h2.tools.Shell -url $dbUrl -user sa -password password -sql $query
}
catch {
    Write-Error "Failed to fetch data. Make sure Java is installed and the backend path is correct."
}

Write-Host "---------------------------------------------------" -ForegroundColor Gray
Write-Host "Done."
