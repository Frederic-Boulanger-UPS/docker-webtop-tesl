$version="2024-06"
$eclipse="eclipse-modeling-${version}-R-win32-x86_64.zip"
$eclipsename="Eclipse_Modeling_TESL_${version}"
$client=new-object System.Net.WebClient

Write-Host "Downloading $eclipse ..."
$client.DownloadFile("https://archive.eclipse.org/technology/epp/downloads/release/${version}/R/${eclipse}", "${PWD}\${eclipse}")

Write-Host "Extracting eclipse to C:\${eclipsename} ..."
Expand-Archive -Path "${PWD}\${eclipse}" -DestinationPath "C:\"
Rename-Item -Path "C:\eclipse" -NewName "${eclipsename}"

Remove-Item -Path "${PWD}\${eclipse}"

$env:Path += "; C:\${eclipsename}"

Write-Host "Installing TESL feature (fr.supelec.tesl.feature.feature.group)"
C:\${eclipsename}\eclipse -nosplash `
			 -application org.eclipse.equinox.p2.director `
			 -repository https://wdi.centralesupelec.fr/tesl-update-site `
			 -installIU "fr.supelec.tesl.feature.feature.group"
$proc=Get-Process eclipse
Wait-Process -InputObject $proc
Write-Host "Done."
