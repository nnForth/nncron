$chrome_exe="C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
$chrome_cmd="--start-fullscreen --new-window --kiosk http://oboykin.ru"
$chrome = "chrome.exe"
$kiosk=Get-WmiObject Win32_Process -Filter "name = '$chrome'" | Where-Object -FilterScript {$_.CommandLine -like "*kiosk*"}
#Select-Object CommandLine | Select-String "$chrome_cmd"
Write-Host $kiosk
if(!$kiosk) {
        & "$chrome_exe" $chrome_cmd
    }
else {
    Write-Host $kiosk.ID
}