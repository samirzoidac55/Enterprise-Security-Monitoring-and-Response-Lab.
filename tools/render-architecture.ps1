# Author: Samir AITSAID
param([string]$OutputPath = (Join-Path $PSScriptRoot "..\Architecture-rendered.png"))

Add-Type -AssemblyName System.Drawing
$bmp = New-Object System.Drawing.Bitmap 1600,1100
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode='AntiAlias'; $g.TextRenderingHint='AntiAliasGridFit'; $g.Clear([System.Drawing.Color]::White)
function Txt($s,$x,$y,$size=20,$color='#444444',$bold=$false){$style=[System.Drawing.FontStyle]::Regular;if($bold){$style=[System.Drawing.FontStyle]::Bold};$f=New-Object System.Drawing.Font('Arial',$size,$style,[System.Drawing.GraphicsUnit]::Pixel);$b=New-Object System.Drawing.SolidBrush([System.Drawing.ColorTranslator]::FromHtml($color));$g.DrawString($s,$f,$b,[single]$x,[single]$y);$f.Dispose();$b.Dispose()}
function Fill($x,$y,$w,$h,$color){$b=New-Object System.Drawing.SolidBrush([System.Drawing.ColorTranslator]::FromHtml($color));$g.FillRectangle($b,$x,$y,$w,$h);$b.Dispose()}
function Frame($x,$y,$w,$h){$p=New-Object System.Drawing.Pen([System.Drawing.ColorTranslator]::FromHtml('#AEB4BB'),1);$g.DrawRectangle($p,$x,$y,$w,$h);$p.Dispose()}
function Link($xy,$dashed=$false){$p=New-Object System.Drawing.Pen([System.Drawing.ColorTranslator]::FromHtml('#AEB4BB'),1.3);if($dashed){$p.DashStyle='Dash'};$pts=@();for($i=0;$i -lt $xy.Count;$i+=2){$pts+=New-Object System.Drawing.PointF($xy[$i],$xy[$i+1])};$g.DrawLines($p,[System.Drawing.PointF[]]$pts);$p.Dispose()}
function Pc($x,$y,$color='#23A8D5'){Fill $x $y 66 44 $color;Fill ($x+4) ($y+4) 58 36 '#FFFFFF';Fill ($x+8) ($y+8) 50 28 '#F0F3F5';Fill ($x+28) ($y+44) 10 10 $color;Fill ($x+14) ($y+54) 38 4 $color}
function Server($x,$y){for($i=0;$i -lt 3;$i++){Fill $x ($y+$i*18) 55 14 '#62788A';Fill ($x+6) ($y+$i*18+5) 4 4 '#FFFFFF'}}
function Win($x,$y){Fill $x $y 23 23 '#00A5DE';Fill ($x+26) $y 23 23 '#00A5DE';Fill $x ($y+26) 23 23 '#00A5DE';Fill ($x+26) ($y+26) 23 23 '#00A5DE'}

# Layout follows Architecture.png. Gray = network, blue = telemetry, purple = API.
function Flow($xy,$color,$dash='Dash') {
    $pen=New-Object System.Drawing.Pen([System.Drawing.ColorTranslator]::FromHtml($color),1.6)
    $pen.DashStyle=$dash
    $cap=New-Object System.Drawing.Drawing2D.AdjustableArrowCap(4,5)
    $pen.CustomEndCap=$cap
    $pts=@(); for($i=0;$i -lt $xy.Count;$i+=2){$pts+=New-Object System.Drawing.PointF($xy[$i],$xy[$i+1])}
    $g.DrawLines($pen,[System.Drawing.PointF[]]$pts);$pen.Dispose();$cap.Dispose()
}
# Connections are drawn before labels and devices.
Link @(400,140,400,205,610,205,610,310)
Link @(500,380,155,380,155,520)
Link @(610,410,610,690,380,690)
Link @(380,690,825,690)
Link @(610,500,820,500,820,520)
foreach($x in @(380,530,675,825)){Link @($x,690,$x,715)}
Flow @(710,380,940,380,940,190,1070,190) '#00759A'
Flow @(905,565,940,565,940,190,1070,190) '#00759A'
Flow @(380,858,380,865,940,865,940,190,1070,190) '#00759A'
foreach($x in @(530,675,825)){Flow @($x,858,$x,865) '#00759A'}
Flow @(1130,225,1130,280,1225,280) '#00759A'
Flow @(1080,230,1080,520) '#77548C' 'Dot'
Flow @(1145,550,1280,550) '#77548C' 'Dot'
Flow @(1335,590,1335,650) '#77548C' 'Dot'
Flow @(1390,675,1460,675) '#77548C' 'Dot'
Flow @(1080,590,1080,780,945,780,945,875,1025,875) '#77548C' 'Dot'
Flow @(945,875,945,993,1260,993,1260,965) '#77548C' 'Dot'
# Internet and perimeter.
$p=New-Object System.Drawing.Pen([System.Drawing.ColorTranslator]::FromHtml('#AEB4BB'),1)
$g.DrawEllipse($p,330,65,140,75);$p.Dispose()
Txt 'Internet' 367 90 21 '#333333' $true
Pc 367 175
Txt 'Internet gateway' 340 241 17
for($r=0;$r -lt 3;$r++){for($c=0;$c -lt 4;$c++){Fill (550+$c*31) (300+$r*16) 28 13 '#DB2929'}}
Frame 500 350 210 70
Txt 'pfSense + Snort' 516 360 23 '#24538A' $true
Txt 'Firewall with integrated IDS' 515 393 15
Txt 'Firewall logs / IDS alerts' 724 351 17 '#00759A'
Frame 60 520 200 160
Pc 127 540 '#465967'
Txt 'Kali Linux' 106 610 23 '#333333' $true
Txt 'Attack simulation' 94 647 18
Frame 730 520 175 90
Txt 'Zeek' 778 531 28 '#304E67' $true
Txt 'Network analysis' 750 568 17
Txt 'Custom detections' 747 590 16
Txt 'Observed lab traffic' 662 475 17
# Four monitored hosts.
Frame 290 630 615 260
Txt 'Lab network' 309 644 22 '#333333' $true
Win 356 715;Win 506 715;Server 650 715;Win 801 715
Txt 'Windows Server 2022' 309 775 16 '#333333' $true
Txt 'Domain controller (AD)' 306 799 15
Txt 'Windows 11' 488 775 17 '#333333' $true
Txt 'Domain-joined' 484 799 15
Txt 'Ubuntu Server' 625 775 17 '#333333' $true
Txt 'Linux server' 636 799 15
Txt 'Windows 11' 784 775 17 '#333333' $true
Txt 'Lateral movement' 766 799 15
foreach($x in @(335,485,630,780)){Txt 'Wazuh agent' $x 839 15 '#00759A'}
# Monitoring services.
Frame 985 95 560 260
Txt 'SecOps' 1005 110 22 '#333333' $true
Server 1050 158
Txt 'Wazuh Server' 1017 214 18 '#333333' $true
Server 1250 158
Txt 'Wazuh Indexer' 1216 214 18 '#333333' $true
Pc 1435 154
Txt 'Wazuh Dashboard' 1372 214 18 '#333333' $true
Txt 'Elastic Stack' 1240 267 26 '#304E67' $true
Txt 'Elasticsearch / Logstash / Kibana' 1210 312 17
# Response and external services.
Frame 975 460 580 290
Txt 'Response' 1150 477 22 '#333333' $true
Txt 'Shuffle' 1025 533 27 '#C76A24' $true
Txt 'SOAR workflows' 1016 569 17
Txt 'TheHive' 1284 533 27 '#87731F' $true
Txt 'Case management' 1271 569 17
Txt 'Cortex' 1285 657 25 '#26959C' $true
Txt 'Observable analysis' 1240 697 17
Txt 'MISP' 1460 657 24 '#207895' $true
Txt 'Threat intelligence' 1400 724 16
Txt 'Wazuh alerts' 1099 410 17 '#77548C'
Txt 'Create case' 1162 520 16 '#77548C'
Txt 'Run analyzers' 1350 618 16 '#77548C'
Txt 'IOC lookup' 1409 644 15 '#77548C'
Frame 960 805 400 175
Txt 'External Shuffle integrations' 987 821 20 '#333333' $true
Txt 'VirusTotal' 982 890 24 '#3C5795' $true
Txt 'File / URL enrichment' 975 930 16
Txt 'Gmail' 1185 890 24 '#444444' $true
Txt 'Alert notifications' 1165 930 16
Link @(65,1035,110,1035);Txt 'Network connection' 123 1023 17
Flow @(355,1035,405,1035) '#00759A';Txt 'Telemetry / detection' 420 1023 17
Flow @(710,1035,760,1035) '#77548C' 'Dot';Txt 'Workflow / API call' 777 1023 17
Txt 'Logical topology; deployment settings and traffic capture must be configured separately.' 65 1060 16 '#777777'
$resolvedOutput=[System.IO.Path]::GetFullPath($OutputPath)
try { $bmp.Save($resolvedOutput,[System.Drawing.Imaging.ImageFormat]::Png) }
finally { $g.Dispose();$bmp.Dispose() }
Write-Output "Diagram saved to $resolvedOutput"
