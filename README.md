# basic-utility-scripts
Batch or Powershell scripts for specific basic uses.
These scripts are used when solving some basic problems or doing mundane tasks in Windows:


## tuneup-disable-services.bat

A batch script to disable services sysmain and diagtrack, as well as unnecessary autostart or background tasks for tools myself or some colleagues use, such as CCleaner's Performance Optimizer service, and several Glary's Utilities background services. I am in no way affiliated with CC or GU. I find disabling these services doesn't cause any problems, but your mileage may vary. Needs to be run as administrator.

## win-preconfig-calling-card.ps1

Powershell script to  change some customer information in the LogMeIn Rescue Calling Card for Nerds On Call. I am not affiliated with GoTo/LogMeIn. It specifically looks for channel IDs related to Nerds On Call, so it will not affect LMI Rescue Calling Cards for other companies. Needs to be run as administrator, run with the following batch script to avoid annoying PS permission prompts.


## start-cc-config-admin.bat

A batch file to invoke the previous powsershell script. This is useful for running the script without needing to go through the permission popups when running a powershell script directly. It only runs the customer information configuration PS script. Needs to be run as administrator.


## clear-acrobat-cache-admin.bat (retired, still works)

*EXPERIMENTAL* - A batch script to clear the Adobe Acrobat cache. Other utilities like CCleaner or Glary's Utilities should be able to do that, but I don't much like installing CC on people's computers and GU doesn't reliably clear the cache. Needs to be run as administrator.


## clear-print-queue-admin.bat

A basic batch script to stop the print spooler service, clear the spooler folder, then restart the print spooler service. Needs to be run as administrator.


## PS-clear-adobe-cache.ps1

*EXPERIMENTAL* - A powershell script to clear the Adobe Acrobat cache. Other utilities like CCleaner or Glary's Utilities should be able to do that, but I don't much like installing CC on people's computers and GU doesn't reliably clear the cache. It's basically the same as the batch script, but calculates a total size in megabytes of the cache to be cleared. Run with the following batch script to avoid annoying PS permission prompts. If there are no files in one of the locations it clears there may be an error that it can't sum without files present, but this is hardly a bug when you should be using this to clear cache and not use it immediately again after, that would be silly.


## start-adobe-clean-admin.bat

A batch file to invoke the previous powsershell script. This is useful for running the script without needing to go through the permission popups when running a powershell script directly. It only runs the customer information configuration PS script. Needs to be run as administrator.


## get-macs.ps1

A powershell script to gather the Windows computer's NICs and their MAC addresses, used for asset management. Shows a list one interface per line for easy reading, shows connected interface(s), and shows a version of the first list compressed into a single line of text (because the asset management system for the company I work for only has the one text field for this information). Does not need to be run as administrator.


## get-macs.bat

A batch file to invoke the previous powsershell script. This is useful for running the script without needing to go through the permission popups when running a powershell script directly. Does not need to be run as administrator.
