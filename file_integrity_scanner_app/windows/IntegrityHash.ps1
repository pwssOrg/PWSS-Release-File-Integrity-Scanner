# Version: 1.8.1
# Date: Dec 22, 2026
# Author:  © 2026 PWSS Org


if ($MyInvocation.MyCommand.Path) {
    $scriptDirectory = [System.IO.Path]::GetDirectoryName($MyInvocation.MyCommand.Path)
} else {
    $scriptDirectory = [System.AppContext]::BaseDirectory
}


# Change the working directory to scriptDirectory so that all relative paths work
Set-Location $scriptDirectory


Get-ChildItem -Path "$scriptDirectory\*.ps1" -File | Unblock-File

function Start-DB-If-Not-Running {
    $portInUse = netstat -ano | Select-String ":26556"

    if ($null -eq $portInUse) {
       # Write-Host "Nothing is running on port 26556. Starting the process..."
        # Start the PostgreSQL service on custom port
        & "$env:FIS_PSQL" start `
        -D "`"$env:FIS_DATA`"" `
        -l "`"$env:FIS_DATA\logfile.txt`"" `
        -o "-p 26556" `
        -w
    }
}

try{

$hashVerifyIntegrity = (Get-FileHash -Algorithm "SHA256" "$scriptDirectory\..\..\verify_integrity\verify_integrity.ps1").Hash
if($hashVerifyIntegrity -eq "FEF0BEE337EA4658699F62C69BF536DCBF22415F9688F0E11B6A4F3DC1110BD1"){

# Write-Host -ForegroundColor Green "The file (verify_integrity.ps1) hash matches the expected SHA256."

}

else {
    Write-Host -ForegroundColor Red "The file (verify_integrity.ps1) hash does NOT match the expected SHA256."
    exit
}


. "$scriptDirectory\..\..\verify_integrity\verify_integrity.ps1"

$fileIntegrityScannerJar = "$scriptDirectory\..\local_backend\File-Integrity-Scanner-1.9.4.jar"
$expectedSha256FileIntegrityScannerJar = "770C1ACA28C57C36260184CC608ED9EAD57A9072CEF8EA73B72F1DD4FD026A0D"

if (Verify-SHA256 -FilePath $fileIntegrityScannerJar -ExpectedHash $expectedSha256FileIntegrityScannerJar) {
    # Write-Host -ForegroundColor Green "The file (File-Integrity-Scanner-1.9.4.jar) hash matches the expected SHA256."
} else {
    Write-Host -ForegroundColor Red "The file (File-Integrity-Scanner-1.9.4.jar) hash does NOT match the expected SHA256."
    Contact-Message
    exit

}

$integrityHashJar = "$scriptDirectory\..\frontend\integrity_hash-2.1.jar"
$expectedSha256IntegrityHashJar = "794AB8A8F0FE382EC5983A90238581469A53DAA86296C89032170CE0E82F810F"

if (Verify-SHA256 -FilePath $integrityHashJar -ExpectedHash $expectedSha256IntegrityHashJar) {
    # Write-Host -ForegroundColor Green "The file (integrity_hash-2.1.jar) hash matches the expected SHA256."
} else {
    Write-Host -ForegroundColor Red "The file (integrity_hash-2.1.jar) hash does NOT match the expected SHA256."
    Contact-Message
    exit

}

} catch{


 Write-Host -ForegroundColor Red "The Integrity hash was unable to start due to an error. Extracting hashes from artifact files is not possible"
    exit

    }


Start-DB-If-Not-Running

# Write-Host "Checking if anything is running on port 15400..."

$portInUse = netstat -ano | Select-String ":15400"

# Set the working path to the frontend folder (Integrity Hash needs to point to the correct path for app settings and options folder)
cd "$scriptDirectory\..\frontend"


if ($null -eq $portInUse) {
    # Write-Host "Nothing is running on port 15400. Starting the process..."

    
    Start-Process -FilePath "java" -ArgumentList "-jar", ".\..\local_backend\File-Integrity-Scanner-1.9.4.jar" -NoNewWindow
    # Write-Host "File-Integrity-Scanner started."
    
    Start-Process -FilePath "java" `
    -ArgumentList "-jar `".\integrity_hash-2.1.jar`"" `
    -NoNewWindow `
    -Wait
    Stop-Process -Id $pid
} else {
   # Write-Host "File-Integrity-Scanner is already running on port 15400."
   Start-Process -FilePath "java" `
    -ArgumentList "-jar `".\integrity_hash-2.1.jar`"" `
    -NoNewWindow `
    -Wait
   Stop-Process -Id $pid 
}
# SIG # Begin signature block
# MIIFeQYJKoZIhvcNAQcCoIIFajCCBWYCAQExCzAJBgUrDgMCGgUAMGkGCisGAQQB
# gjcCAQSgWzBZMDQGCisGAQQBgjcCAR4wJgIDAQAABBAfzDtgWUsITrck0sYpfvNR
# AgEAAgEAAgEAAgEAAgEAMCEwCQYFKw4DAhoFAAQUYWBLLP7jCWGCX4KORm+5vsYq
# /k6gggMQMIIDDDCCAfSgAwIBAgIQXmVvwOLDSqNEgDBHrDCBhTANBgkqhkiG9w0B
# AQsFADAeMRwwGgYDVQQDDBNQV1NTIEludGVncml0eSBIYXNoMB4XDTI2MDUxMDEz
# MjIyMVoXDTI3MDUxMDEzNDIyMVowHjEcMBoGA1UEAwwTUFdTUyBJbnRlZ3JpdHkg
# SGFzaDCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBANqUszbFYHTZDyr8
# jlgAzUci6EqqC12xUJKcuIlyw1tXssw7zhchZPS/VdpOjqJIDQ1oq1trVpaDuB0/
# BX1r0I4FK53lPV+ns8GP06m3yC9vIasbsqBl03zGAoQPx6ldjuTFYCndjJPSDSBR
# 2X76YgyExJIXmqYZsra/CoIXGLufJlqzBOfQhYj3ks0xyzY2a+qiTDra+1qzS9od
# PhN7PuTsMt+7+cmG2BYQGxG4ho1ZQhVXdB5KcJ51TzTyG/B1SFW1/CDVbRtXGVwF
# /kDzi3UvN1jPujIbTJBvlYwJZ67GxiS5GkytmNm9I0HPkVSHVAynjTj8csBQbNEA
# ykOdoekCAwEAAaNGMEQwDgYDVR0PAQH/BAQDAgeAMBMGA1UdJQQMMAoGCCsGAQUF
# BwMDMB0GA1UdDgQWBBQ0NNA6OoansdCP9Z4pWmmDod3vszANBgkqhkiG9w0BAQsF
# AAOCAQEAxhcxWDyZ1w+vx0iP6ZQ3QHVHewZHp3sDqMhO58R0TrpmdWXACxGPT24r
# fJA4s3l41K20Hnprn33dxbQar8qR6oDlbMNEtKDpgfV5GhKqYRVTv6u0llxKk6Rc
# iFUJ1lE8Z6DCOxLMUOCOS+kfy4SXmO+pA30pd6Ctge7EDJA1xJ3XtDKONgfmFNnH
# BKiF7YrZ50QykvFjmpxU+7nvIMaXGdtR4lB9uO8a6RBefbvhY3zj5ugL1Jm8+ns3
# g+Btz8V6/K3XbMOojhzXrFuKm3bIb0ULs+HxFMyhqvYY5UBamm/+d9yqU03n2muX
# hZFJDFlqArdYjHreci2Yh6nhaqm3RDGCAdMwggHPAgEBMDIwHjEcMBoGA1UEAwwT
# UFdTUyBJbnRlZ3JpdHkgSGFzaAIQXmVvwOLDSqNEgDBHrDCBhTAJBgUrDgMCGgUA
# oHgwGAYKKwYBBAGCNwIBDDEKMAigAoAAoQKAADAZBgkqhkiG9w0BCQMxDAYKKwYB
# BAGCNwIBBDAcBgorBgEEAYI3AgELMQ4wDAYKKwYBBAGCNwIBFTAjBgkqhkiG9w0B
# CQQxFgQU6kC+Z1zN3Hfql2w1bYqbbdAzzgUwDQYJKoZIhvcNAQEBBQAEggEAzLLu
# kOUu7cYigtkhHsnY/fX6LMktWzA1oy6sJcbJFs1aX4qKcU7+81qZu2Hs00/a4C+6
# iQg2k/KCP0G6TnKgm/5zhwKu6Uw3h/XruvSIiGUofQia1kbGG0K/Gpb/dtFZ/RvT
# RBDKPuDwMBuoZJpSu/1h7SyzFJT5ArnzRSPLLFVXgvLlwD6zRhk4F35P+2OwJ9bT
# 4R+pqZQVJ5/hbi7V6tRX+L00QQIZowzNPuNuroPsCki8u1NYY558JHXPSzyr0m+5
# mWF+XKkycfZTND0i/fPdLOW+UkkcFttzCq6SxEPgnNuUGOT+BOb/GvG6wUu/yXKu
# gU8iUpQQ43PjlYiDKA==
# SIG # End signature block
