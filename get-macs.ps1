$macs = ipconfig /all | findstr /c:Description /c:Physical
$macs = $macs.trimstart()
$macs = $macs.substring(36)
$macs = for($i = 0; $i -lt $macs.Count; $i += 2){$macs[$i,($i+1)] -join ': '}
$macs2 = $macs -join ' | '
echo $macs
echo " "
echo "Active Interfaces:"
Get-NetAdapter -physical | Format-Table InterfaceDescription, Status
echo "Above list compressed into one line:"
echo " "
echo $macs2
echo " "
cmd /k
