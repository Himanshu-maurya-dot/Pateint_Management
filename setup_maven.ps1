$ErrorActionPreference = "Stop"
$mavenUrl = "https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.6/apache-maven-3.9.6-bin.zip"
$zipPath = "d:\projects\patient-management-app\maven.zip"
$extractPath = "d:\projects\patient-management-app"

Write-Host "Downloading Maven from $mavenUrl..."
Invoke-WebRequest -Uri $mavenUrl -OutFile $zipPath

Write-Host "Extracting Maven..."
Expand-Archive -Path $zipPath -DestinationPath $extractPath -Force

Write-Host "Maven setup complete."
