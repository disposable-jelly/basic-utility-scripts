$macs = ipconfig /all | findstr /c:Description /c:Physical
$macs = $macs.trimstart()
$macs = $macs.substring(36)
$macs = for($i = 0; $i -lt $macs.Count; $i += 2){$macs[$i,($i+1)] -join ': '}
$macs2 = $macs -join ' | '
echo $macs
echo " "
echo "Active Interfaces:"
Get-NetAdapter -physical | Format-Table InterfaceDescription, Status
echo "See macs.txt for this list compressed into one line."
echo " "
echo "List of interfaces and their MAC addresses:" > macs.txt
echo " " >> macs.txt
$macs >> macs.txt
echo " " >> macs.txt
echo "Above list compressed into one line:" >> macs.txt
echo " " >> macs.txt
$macs2 >> macs.txt
cmd /k