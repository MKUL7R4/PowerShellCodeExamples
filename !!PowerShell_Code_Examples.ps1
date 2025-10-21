$Graphic = @"
                                        ____                          _____ __         ____                     
                                       / __ \____ _      _____  _____/ ___// /_  ___  / / /                     
                                      / /_/ / __ \ | /| / / _ \/ ___/\__ \/ __ \/ _ \/ / /                      
                                     / ____/ /_/ / |/ |/ /  __/ /   ___/ / / / /  __/ / /                       
                                    /_/____\____/|__/|__/\___/_/_  /____/_/_/_/\___/_/_/  

                                      :=####################%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%@@@#- 
                                     -####################%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%@@@@@@#:
                                    :*###################%%%%%%%%%%%%%%%%%%%%%%%%%%%%%@@@@@@@@* 
                                    :###########-. .-##%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%@@@@@@@@@- 
                                   :+##########=      +%%%%%%%%%%%%%%%%%%%%%%%%%%%%@@@@@@@@@@*: 
                                   -############.      .*%%%%%%%%%%%%%%%%%%%%%%%%@@@@@@@@@@@@=  
                                   =#############=       :#%%%%%%%%%%%%%%%%%%%%%@@@@@@@@@@@@%-  
                                  :*############%%#-      .-%%%%%%%%%%%%%%%%%%@@@@@@@@@@@@@@=:  
                                  =############%%%%%#.      .+%%%%%%%%%%%%%%@@@@@@@@@@@@@@@%-   
                                 :*##########%%%%%%%%%*.      .#%%%%%%%%%%%@@@@@@@@@@@@@@@@#    
                                 :#########%%%%%%%%%%%%%=.      :%%%%%%%%@@@@@@@@@@@@@@@@@@-    
                                :+########%%%%%%%%%%%%%%%#-      .=%%%%@@@@@@@@@@@@@@@@@@@#-    
                                :#######%%%%%%%%%%%%%%%%%%%#.      .+%@@@@@@@@@@@@@@@@@@@@+     
                                -######%%%%%%%%%%%%%%%%%%%%%%:      .#@@@@@@@@@@@@@@@@@@@%:     
                               :#####%%%%%%%%%%%%%%%%%%%%%*.        -%@@@@@@@@@@@@@@@@@@@+:     
                               =###%%%%%%%%%%%%%%%%%%%%#:        .-#%@@@@@@@@@@@@@@@@@@@@=      
                              :+##%%%%%%%%%%%%%%%%%%%=.       .:*%@@@@@@@@@@@@@@@@@@@@@@#-      
                              :#%%%%%%%%%%%%%%%%%%*:.       .=#%@@@@@@@@@@@@@@@@@@@@@@@@-       
                              +%%%%%%%%%%%%%%%%%-.        :*%@@@@@@@@@@@@@@@@@@@@@@@@@@%:       
                             :#%%%%%%%%%%%%%%*.        .+%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@+        
                             -%%%%%%%%%%%%#-.       .:#%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@%-        
                            :#%%%%%%%%%%+.        .+%%%@@@+.              .%@@@@@@@@@@*         
                            -%%%%%%%%%%=       .=#%%%@@@@#                 :@@@@@@@@@@=         
                           :+%%%%%%%%%%+     .*%%%%%@@@@@@+.              .*@@@@@@@@@#-         
                           :%%%%%%%%%%%%%=-+#%%%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@-          
                           +%%%%%%%%%%%%%%%%%%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@-          
                          :*%%%%%%%%%%%%%%%%%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@=           
                           -#%%%%%%%%%%%%%%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@*-            
"@

<#
.SYNOPSIS
Harness the Power of the Shell by weaving a tapestry of code.

.DESCRIPTION
Contains useful code snippets from every script I've ever scribed or beheld.

.EXAMPLE
Copy code snippets out as needed.

.LINK
See bottom of script for a list of useful hyperlinks.
#>

#region Global configuration
#Requires -RunAsAdministrator
$ScriptName = "PowerShell_Code_Examples.ps1"
$Version = "1.0"
$LastModified = (Get-Item .).LastWriteTime
$Author = "Matt Karwoski"
$CurrentDir = $PSScriptRoot
$DateFormat = "%m%d%Y_%H%M%S"
$DateTime = Get-Date -UFormat $DateFormat
$ScriptLogName = "$ScriptName"+"_Log_"+"$DateTime"
$ScriptLogPath = "C:\scripts\logs\$ScriptLogName.log"
$VerbosePreference = "Continue" # Default = "SilentlyContinue"
$ErrorActionPreference = "Stop" # Default = "Continue"
$WarningPreference = "Continue" # Default = "Continue"
$ErrorView = "NormalView" # Default = "NormalView"
$ConfirmPreference = "None" # Default = "High"
# Set-StrictMode -Version latest
# Set-StrictMode -Off
# Set-PowerCLIConfiguration -Scope User -ParticipateInCEIP $false -Confirm:$false
# Set-ExecutionPolicy -ExecutionPolicy Unrestricted -Force
# Enable-PSRemoting
$PSDefaultParameterValues["Write-Host:ForegroundColor"] = "Green"
$PSDefaultParameterValues["Write-Host:BackgroundColor"] = "Black"
$Host.UI.RawUI.WindowTitle = "$ScriptName"
#endregion

#region Splatted text colors (Doesn't work with Write-Log)
$White = @{ForegroundColor = "White"; BackgroundColor = "Black"}
$Cyan = @{ForegroundColor = "Cyan"; BackgroundColor = "Black"}
$Green = @{ForegroundColor = "Green"; BackgroundColor = "Black"}
$Yellow = @{ForegroundColor = "Yellow"; BackgroundColor = "Black"}
$Red = @{ForegroundColor = "Red"; BackgroundColor = "Black"}
$Blue = @{ForegroundColor = "Blue"; BackgroundColor = "Black"}
$Magenta = @{ForegroundColor = "Magenta"; BackgroundColor = "Black"}
$PurpSkurp = @{ForegroundColor = "White"; BackgroundColor = "DarkMagenta"}
$MattyIce = @{ForegroundColor = "White"; BackgroundColor = "DarkCyan"}
$MTron = @{ForegroundColor = "Green"; BackgroundColor = "DarkRed"}
$Blackberry = @{ForegroundColor = "Black"; BackgroundColor = "Magenta"}
$Stealth = @{ForegroundColor = "Black"; BackgroundColor = "Black"}
# Write-Host "This color scheme is inspired by the Lego M:Tron theme" @MTron
#endregion

Function Write-Log {
    <#
    .SYNOPSIS
      Write-Log writes a message to a specified log file and/or the host with the current time stamp.
    .DESCRIPTION
      Author: Matt Karwoski
      Write-Log writes a message to a specified log file and/or the host with the current time stamp.
      Uses "C:\scripts\logs\Default_Log.log" as the default log file if no path/file name is specified.
      Define $ScriptLogPath variable in the script to change the default log location.
    .PARAMETER Message
      Message is the content that you wish to add to the log file.
    .PARAMETER Level
      Specify the criticality of the log information being written to the log (i.e. Error, Warning, Informational)
    .PARAMETER LogPath
      Specify a path and file name for the log file.
    .PARAMETER NoHost
      Generates log entries without outputting to the host.
    .EXAMPLE
      Write-Log -Message "Warning log message" -Level Warning -NoHost
      Writes a warning message to the log file without outputting to the host.
    .EXAMPLE
      Write-Log "Folder does not exist." -LogPath "C:\Scripts\Logs\test1.log" -Level Error
      Writes a message to the host and the log file located at "C:\Scripts\Logs\test1.log", and writes the message to the error pipeline.
    .EXAMPLE
      Write-Log "Informational message"
      Writes the message to the host and logs it as informational in the default or predefined log file location.
    #>
    [CmdletBinding()]
    Param (
        [Parameter(
            Mandatory=$true,
            ValueFromPipeline=$true,
            Position=0)]
        [ValidateNotNullorEmpty()]
        [String]$Message,
        [Parameter(Position=1)]
        [ValidateSet("Information","Warning","Error","Debug","Verbose")]
        [String]$Level = 'Information',
        [String]$LogPath = $ScriptLogPath,
        [Switch]$NoHost
    )
    Begin {
        if (!(Test-Path $LogPath)) {
            $null = New-Item -Path $LogPath -Force
        }
    }
    Process {
        $DateFormat = "%m/%d/%Y %H:%M:%S"
        If (-Not $NoHost) {
            Switch ($Level) {
                "Information" {
                    Write-Host ("[{0}] {1}" -F (Get-Date -UFormat $DateFormat), $Message)
                }
                "Warning" {
                    Write-Warning ("[{0}] {1}" -F (Get-Date -UFormat $DateFormat), $Message)
                }
                "Error" {
                    Write-Error ("[{0}] {1}" -F (Get-Date -UFormat $DateFormat), $Message)
                }
                "Debug" {
                    Write-Debug ("[{0}] {1}" -F (Get-Date -UFormat $DateFormat), $Message) -Debug:$true
                }
                "Verbose" {
                    Write-Verbose ("[{0}] {1}" -F (Get-Date -UFormat $DateFormat), $Message) -Verbose:$true
                }
            }
        }
        Add-Content -Path $LogPath -Value ("[{0}] ({1}) {2}" -F (Get-Date -UFormat $DateFormat), $Level, $Message)
    }
}

Function Write-Animation {
<#
.SYNOPSIS
    Animates a Write-Host output, with options to write vertically, change the write speed (time), and make text rainbow colored.
.NOTES
    Name: Write-Animation
    Author: Matt Karwoski
    Version: 1.0
    DateCreated: 8-21-25
.DESCRIPTION
    Parameters:
    Object - the message to animate
    FGColor - foreground color
    BGColor - background color
    Vertical - writes text vertically instead of horizontally
    Rainbow - writes foregroundcolor in rainbow colors
    Time - total time (ms) it takes for the whole string to print
.EXAMPLE
    Write-Animation "THE SKY IS FALLING!" -Vertical -Time 3000
    Write-Animation "My favorite track in Mario Kart is Rainbow Road!!!" -Rainbow -Time 250
    Write-Animation "Wake up, Neo..." -FGColor Green -BGColor Black -Time 2500
    Write-Animation -Msg "Add some flair to your scripting experience :)" -FGColor Magenta -BGColor White -Time 250
    Write-Animation -Msg "This is a prime example of everything that you can possibly do with this function." -Vertical -Rainbow -Time 12500
#>
    [CmdletBinding()]
    param(
        [Parameter(
            Mandatory = $false,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true,
            Position = 0
        )]
        [Alias("Msg", "Message")][string]$Object,
        [ValidateScript( {[enum]::GetNames([consolecolor])} )][string]$FGColor = "White",
        [ValidateScript( {[enum]::GetNames([consolecolor])} )][string]$BGColor = "Black",
        [switch]$Vertical,
        [switch]$Rainbow,
        [int]$Time
    )
    BEGIN {
        $Char = 0
        $Length = $Object.Length
        if ($Time) {
            $TimeIncrement = $Time / $Length
        }
        $RainbowColors = @(
            'Red'
            'Yellow'
            'Green'
            'Cyan'
            'Blue'
            'Magenta'
        )
    }
    PROCESS {
        if ($Vertical -and !$Time -and !$Rainbow) {
            do {
                $DisplayChar = $Object[$Char]
                Write-Host "$DisplayChar" -ForegroundColor $FGColor -BackgroundColor $BGColor
                Start-Sleep -Milliseconds 25
                $Char++
            } until ($Char -eq $Length)
        } elseif ($Vertical -and $Time -and !$Rainbow) {
            do {
                $DisplayChar = $Object[$Char]
                Write-Host "$DisplayChar" -ForegroundColor $FGColor -BackgroundColor $BGColor
                Start-Sleep -Milliseconds $TimeIncrement
                $Char++
            } until ($Char -eq $Length)
        } elseif ($Vertical -and $Time -and $Rainbow) {
            $RainbowColorsInt = 0
            [int]$RainbowColorsCount = $RainbowColors.count
            do {
                if ($RainbowColorsInt -eq $RainbowColorsCount) {
                    $RainbowColorsInt = 0
                }
                $DisplayChar = $Object[$Char]
                Write-Host "$DisplayChar" -ForegroundColor $RainbowColors[$RainbowColorsInt] -BackgroundColor $BGColor
                Start-Sleep -Milliseconds $TimeIncrement
                $Char++
                $RainbowColorsInt++
            } until ($Char -eq $Length)
        } elseif ($Time -and !$Vertical -and !$Rainbow) {
            do {
                $DisplayChar = $Object[$Char]
                Write-Host -NoNewLine "$DisplayChar" -ForegroundColor $FGColor -BackgroundColor $BGColor
                Start-Sleep -Milliseconds $TimeIncrement
                $Char++
            } until ($Char -eq $Length)
        } elseif ($Time -and $Rainbow -and !$Vertical) {
            $RainbowColorsInt = 0
            [int]$RainbowColorsCount = $RainbowColors.count
            do {
                if ($RainbowColorsInt -eq $RainbowColorsCount) {
                    $RainbowColorsInt = 0
                }
                $DisplayChar = $Object[$Char]
                Write-Host -NoNewLine "$DisplayChar" -ForegroundColor $RainbowColors[$RainbowColorsInt] -BackgroundColor $BGColor
                Start-Sleep -Milliseconds $TimeIncrement
                $Char++
                $RainbowColorsInt++
            } until ($Char -eq $Length)
        } elseif ($Rainbow -and !$Time -and !$Vertical) {
            $RainbowColorsInt = 0
            [int]$RainbowColorsCount = $RainbowColors.count
            do {
                if ($RainbowColorsInt -eq $RainbowColorsCount) {
                    $RainbowColorsInt = 0
                }
                $DisplayChar = $Object[$Char]
                Write-Host -NoNewLine "$DisplayChar" -ForegroundColor $RainbowColors[$RainbowColorsInt] -BackgroundColor $BGColor
                Start-Sleep -Milliseconds 25
                $Char++
                $RainbowColorsInt++
            } until ($Char -eq $Length)
        } elseif ($Rainbow -and $Vertical -and !$Time) {
            $RainbowColorsInt = 0
            [int]$RainbowColorsCount = $RainbowColors.count
            do {
                if ($RainbowColorsInt -eq $RainbowColorsCount) {
                    $RainbowColorsInt = 0
                }
                $DisplayChar = $Object[$Char]
                Write-Host "$DisplayChar" -ForegroundColor $RainbowColors[$RainbowColorsInt] -BackgroundColor $BGColor
                Start-Sleep -Milliseconds 25
                $Char++
                $RainbowColorsInt++
            } until ($Char -eq $Length)
        } else {
            do {
                $DisplayChar = $Object[$Char]
                Write-Host -NoNewLine "$DisplayChar" -ForegroundColor $FGColor -BackgroundColor $BGColor
                Start-Sleep -Milliseconds 25
                $Char++
            } until ($Char -eq $Length)
        }
    }
    END {
        # This is the end, my friend.
    }
}

Trap {
    Write-Host "$(Get-Date) Unexpected error occurred: $($_.Exception.Message)" -ForegroundColor Magenta -BackgroundColor Black
    $ErrorMessage = "$(Get-Date) Unexpected error occurred: $($_.Exception.Message)"
    Add-Content -Path $ScriptLogPath -Value $ErrorMessage
    Write-Host "Exception name: $($_.Exception.GetType().FullName)" -ForegroundColor Magenta -BackgroundColor Black
    $ErrorException = "Exception name: $($_.Exception.GetType().FullName)"
    Add-Content -Path $ScriptLogPath -Value $ErrorException
    Write-Host "Line number: $($_.InvocationInfo.ScriptLineNumber)" -ForegroundColor Magenta -BackgroundColor Black
    $ErrorLineNumber = "Line number: $($_.InvocationInfo.ScriptLineNumber)"
    Add-Content -Path $ScriptLogPath -Value $ErrorLineNumber
    throw # terminates entire script
    # break # stop code execution for current loop
    # continue # resume code execution
}

#region Graphic and Animation
$Graphic
$String1 = "Script Name: $ScriptName"
Write-Animation "$String1" -FGColor White -BGColor Blue
Write-Host ""
$String2 = "Author: $Author"
Write-Animation "$String2" -FGColor White -BGColor Blue
Write-Host ""
$String3 = "Version: $Version"
Write-Animation "$String3" -FGColor White -BGColor Blue
Write-Host ""
$String4 = "Last Modified: $LastModified"
Write-Animation "$String4" -FGColor White -BGColor Blue
Write-Host ""
$String5 = "Current Directory: $CurrentDir"
Write-Animation "$String5" -FGColor White -BGColor Blue
Write-Host ""
Start-Sleep 1
$Major = ($PSVersionTable).PSVersion.Major
$Minor = ($PSVersionTable).PSVersion.Minor
$Build = ($PSVersionTable).PSVersion.Build
$Revision = ($PSVersionTable).PSVersion.Revision
$FullPSVersion = "$Major"+"."+"$Minor"+"."+"$Build"+"."+"$Revision"
Write-Host "PowerShell Version: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$FullPSVersion`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
$VerbosePreference = "Continue"
Write-Host "Verbose Preference: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$VerbosePreference`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
Write-Host "ErrorAction Preference: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$ErrorActionPreference`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
Write-Host "Warning Preference: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$WarningPreference`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
Write-Host "ErrorView Preference: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$ErrorView`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
Write-Host "Confirm Preference: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$ConfirmPreference`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
$ExecutionPolicy = Get-ExecutionPolicy
Write-Host "Execution Policy: " -NoNewLine -BackgroundColor Black -ForegroundColor Magenta
Write-Host "$ExecutionPolicy`n" -NoNewLine -BackgroundColor Black -ForegroundColor Yellow
#endregion

# Print script start time and add log entry
Write-Log -Message "Script $ScriptName started."
$StartTime = Get-Date

# Prompt for vCenter to connect to
$vCenter = Read-Host "`nEnter FQDN of vCenter to connect to"
if ($vCenter -like "*prodvcname1*" -or $vCenter -like "*prodvcname2*") {
    $Warning = Read-Host "WARNING: You are connecting to a production vCenter. Enter 'y' to continue, or anything else to abort."
    if ($Warning -eq 'y') {} else {
        Write-Log "Aborting script." -Level Error
        throw
    }
}
if (Connect-VIServer $vCenter) {
    Write-Log "Established connection to vCenter $vCenter"
} else {
    Write-Log "Failed to establish connection to vCenter $vCenter"
    throw
}

# Create an input list on current user's desktop, show contents of input file, allow user to make changes until 'y' is input
$user = $env:username
$inputFilePath = "C:\users\$user\desktop\input.txt"
if (!(Test-Path $inputFilePath)) {
    $null = New-Item -Path $inputFilePath -Force
}
notepad.exe $inputFilePath
do {
    Write-Host "`nPlease confirm that the text file located at '$inputFilePath' contains a full list of objects to iterate on.`nCurrent list contents are displayed below:" @MattyIce
    Get-Content $inputFilePath
    $answer1 = Read-Host "`nIf the above list is correct, enter 'y' to continue. Otherwise, update the file and enter 'n' to show file contents again."
} until ($answer1 -eq 'y')
$inputList = Get-Content $inputFilePath

# Read-Host with confirmation
do {
    $Answer2 = Read-Host "What datacenter would you like to perform actions on? (Ex. 'Arizona_Time')"
    Write-Host "Selected datacenter: $Answer2"
    $Confirm = Read-Host "Enter 'y' to confirm or 'n' to change selection."
} until ($Confirm -eq 'y')

# Final confirmation
Write-Log "LXCA firmware policy $Policy will be applied to the following clusters: $InputFile"
$Confirm2 = Read-Host "Enter 'y' to confirm, or anything else to abort the script"
if ($Confirm2 -eq 'y') {
    continue
} else {
    Write-Log "Inputs were not confirmed. Aborting script." -Level Error
    throw
}

# Start/stop transcript to log all script output
$ScriptName = "RunAfterReboot"
$DateFormat = "%m%d%Y_%H%M%S"
$DateTime = Get-Date -UFormat $DateFormat
$ScriptLogName = "$ScriptName"+"_Log_"+"$DateTime"
$ScriptLogPath = "C:\Scripts\Logs\$ScriptLogName.log"
Start-Transcript -Path $ScriptLogPath -Append -NoClobber -IncludeInvocationHeader
### code ###
Stop-Transcript

# Get PowerShell modules path
$env:PSModulePath
# Open all PowerShell module folders in Windows Explorer
$Paths = ($env:PSModulePath).split(';')
foreach ($P in $Paths) {
    Invoke-Item $P -ErrorAction SilentlyContinue
}

# Create a local PS Module repository for .nukpg files
Register-PSRepository -Name LocalPackages -SourceLocation C:\SCRIPTS\NuPkg -InstallationPolicy Trusted
Install-Package -Name <package name>

# Get PowerShell version info
$PSVersionTable
$Major = ($PSVersionTable).PSVersion.Major
$Minor = ($PSVersionTable).PSVersion.Minor
$Build = ($PSVersionTable).PSVersion.Build
$Revision = ($PSVersionTable).PSVersion.Revision
$FullPSVersion = "$Major"+"."+"$Minor"+"."+"$Build"+"."+"$Revision"

# Display progress bar of a 'foreach' loop
$InputFile = Get-Content $InputPath
$TotalItems = $InputFile.count
$CurrentItem = 1
foreach ($I in $InputFile) {
    $ClusterName = "$I"+"_Cluster"
    $PercentComplete = ([math]::Round(($CurrentItem/$TotalItems)*100))
    Write-Progress -Activity "Currently working on server $I" -Status "Server $CurrentItem of $TotalItems - $PercentComplete% Complete" -PercentComplete $PercentComplete
    ############### Actions to perform on each cluster in the list ###############
    # Update progress bar after performing actions
    $CurrentItem++
}

# Display progress bar of a 'for' loop
for ($i = 1; $i -le 100; $i++ ) {
    Write-Progress -Activity "Meaningless Progress Bar in Progress" -Status "$i% Complete:" -PercentComplete $i
    Start-Sleep -Milliseconds 250
}

# Get command syntax/help
Get-Service -?
# Get-View
Get-VMHost -Name "slaba5726.dpos.loc" | Get-View
# Show-Object - Part of PoshFunctions suite, opens browsable property window for an object
    # Piping an object's Get-View to Show-Object allows for even more advanced property browsing
Get-VMHost -Name "slaba5726.dpos.loc" | Show-Object
Get-VMHost -Name "slaba5726.dpos.loc" | Get-View | Show-Object
# Get the cluster object that a VM host is part of
(Get-VMHost -Name "slaba5726.dpos.loc").Parent
# Get the cluster name that a VM host is part of
(Get-VMHost -Name "slaba5726.dpos.loc").Parent.Name
# Get the IP address of a VM
(Get-VMHost -Name "slaba5726.dpos.loc").Guest.IPAddress
# Get properties and methods of a cmdlet
Get-Member -InputObject Get-Service
Get-Service | Get-Member
# Get further properties and methods of a variable
$Notepad = Get-Process -Name Notepad
Get-Member -InputObject $Notepad
$Notepad.Kill() # Execute the Kill method
# Get object type using the GetType method
$proc = Get-Process -Name lsass
$proc.GetType()
# Get object properties
Get-Service -Name w32time | Select-Object -Property *
# Literal strings use single quotes, ignore variables
$Literal = 'Ignores $Variable'
# Expandable strings use double quotes, heed variables
$Expandable = "Variable is $Variable"
# Variable sub-expressions
$Date = Get-Date
Write-Log "Today is $($Date.DayOfWeek)"

# Get a host
$ESXiHost = Get-VMHost -Name "slaba5726.dpos.loc"
$HostName = $ESXiHost.Name
$ESXiHost2 = Get-Cluster $ClusterName | Get-VMHost | Where-Object Name -like "*555*"
$Host5726 = Get-Cluster $ClusterName | Get-VMHost | Where-Object Name -like "*5726*"
# Get host MGMT IP
$HostMgmtIP = (Get-VMHost -Name "slaba5726.dpos.loc" | Get-VMHostNetworkAdapter | Where-Object Name -eq "vmk0").IP
# Get a witness host
$WitnessHost = (Get-VMHost (Get-VsanClusterConfiguration -Cluster $ClusterName | Select-Object WitnessHost).WitnessHost.name)
# Put a host in Maintenance Mode
$VMHostStatus = $ESXiHost.State
if ($VMHostStatus -eq "Maintenance") {
    Write-Log "Host $HostName is already in maintenance mode."
} else {
    Write-Log "Host $HostName is not in maintenance mode. Placing host $HostName into maintenance mode. All VM's must be migrated off."
    $spec = new-object VMware.Vim.HostMaintenanceSpec
    $spec.VsanMode = new-object VMware.Vim.VsanHostDecommissionMode
    $spec.VsanMode.ObjectAction = "ensureObjectAccessibility"
    $ESXiHost.ExtensionData.EnterMaintenanceMode(0, $false, $spec)
}
# Wait until host is in maintenance mode
do {
    $VMHostStatus = (Get-VMHost $HostName).State
    Write-Log "Waiting for host $HostName to enter maintenance mode..."
    Start-Sleep 10
} until ($VMHostStatus -eq "Maintenance")
# Remove a host from Maintenance Mode
Write-Log "Removing host $HostName from maintenance mode."
$ESXiHost | Set-VMHost -State Connected

# Get a cluster
$Cluster = Get-Cluster $ClusterName
# Get VM's from a cluster
$VM = Get-Cluster $ClusterName | Get-VM | Where-Object Name -notlike "*499*"
# Get a VM from any cluster
$VM = Get-VM | Where-Object Name -like "$I"
# Get a VM from any cluster using multiple/nested comparison operators
$VM = Get-VM | Where-Object {($_.PowerState -eq "PoweredOn") -and ($_.Name -like "*006*" -or $_.Name -like "*007*")}
# Same query except using Where method for better performance
$VM = (Get-VM).where({($_.PowerState -eq "PoweredOn") -and ($_.Name -like "*399*" -or $_.Name -like "*499*")})
# Get cluster names by time zone (Datacenter)
(Get-Datacenter "Arizona_Time" | Get-Cluster | Sort-Object).Name
(Get-Datacenter "Central_Time" | Get-Cluster | Sort-Object).Name
(Get-Datacenter "Eastern_Time" | Get-Cluster | Sort-Object).Name
(Get-Datacenter "Mountain_Time" | Get-Cluster | Sort-Object).Name
(Get-Datacenter "Pacific_Time" | Get-Cluster | Sort-Object).Name

# Check for standard store cluster
foreach ($C in $Clusters) {
    $Check5726 = $C | Get-VMHost | where {$_.Name -like "*5726*"}
    $Check2876 = $C | Get-VMHost | where {$_.Name -like "*2876*"}
    $Check399 = $C | Get-VM | where {$_.Name -like "*399*"}
    $Check499 = $C | Get-VM | where {$_.Name -like "*499*" -and $_.Name -notlike "*replica*"}
    $Check203 = $C | Get-VM | where {$_.Name -like "*203*"}
    $Check370 = $C | Get-VM | where {$_.Name -like "*370*"}
    $Count399 = $Check399.count
    $Count499 = $Check499.count
    $Count203 = $Check203.count
    $Count370 = $Check370.count
    if ($Check5726 -and $Check2876 -and $Check399 -and $Check499 -and $Check203 -and $Check370 -and $Count399 -eq "1" -and $Count499 -eq "1" -and $Count203 -eq "1" -and $Count370 -eq "1") {
        Write-Host "$C is a standard store cluster."
    }
}

# Get VM's from a host
$VM = $HostName | Get-VM | Where-Object Name -like "*555*"
$5726VMs = $C | Get-VM | where {$_.name -notlike "*replica*" -and ($_.name -like "*399*" -or $_.name -like "*499*")}
$2876VMs = $C | Get-VM | where {$_.name -notlike "*replica*" -and ($_.name -like "*203*" -or $_.name -like "*370*")}
# Restart VM without confirmation
$VM | Restart-VM -RunAsync -Confirm:$false
# Shutdown VM without confirmation
$VM | Stop-VM -Confirm:$false
# Get a list of Powered On and Powered Off VM's using the Where method
$PoweredOn,$PoweredOff = (Get-VM).where({$_.PowerState -eq 'PoweredOn'},'Split')
# Select properties to display
Get-Service | Select-Object -Property DisplayName, Status, StartType 
# Sort outputs
Get-ChildItem -Path C:\Windows | Sort-Object -Property Length -Descending
# Select properties and sort
Get-Process | Sort-Object handles -Descending | Select-Object -First 5
# Format outputs
Get-VM | Format-List * # Adding wildcard will display all properties
Get-VM | Format-Table
Get-VM | Format-Wide
Get-VM | Out-GridView # Opens a table in a new window which can be filtered
# Group objects
Get-Service | Group-Object -Property status 
# Example
Get-ChildItem -Path C:\Windows\System32 | Group-Object -Property Extension | Sort-Object -Property Count -Descending | Select-Object -First 5 

# Search folders recursively for a file
if (Get-ChildItem -Path "C:\Windows\ccmcache" -Filter "Milestone 2024 R2C Master.7z" -Recurse -ErrorAction SilentlyContinue -Force) {
    Write-Host "0"
} else {
    Write-Host "1"
}

# Compare Read-Host response against a range of numbers
$Range = 1..5
do {
    $Selection = Read-Host "Please enter your selection number"
} until ($Selection -in $Range)

# Where method increases performance of Where-Object filters
$services = Get-Service
$services.where({$_.Name -match '^r'},'First',3)
$running,$notRunning = $services.Where({$_.Status -eq 'Running'},'Split')
# Show the Running services
$running
# Show the services that are not Running
$notRunning
# Better example where performance gains are larger
$IdentifyingNumber = ((Get-CimInstance Win32_Product).where({$_.Name -like "UniversalForwarder"})).IdentifyingNumber

# Get local computer name/FQDN
$Computer = (Get-CimInstance Win32_ComputerSystem).Name
$Domain = (Get-CimInstance Win32_ComputerSystem).Domain
$FQDN = "$Computer"+"."+"$Domain"

# Create a generic list of hosts
$HostList = [System.Collections.Generic.List[int]]::new()
$HostList = foreach ($I in $InputFile) {
    $ClusterName = "$I"+"_Cluster"
    Get-Cluster | Where-Object {$_.Name -like "$ClusterName"} | Get-VMHost
}

# Check if a VM is contained within a list of VM's
$VM = Get-VM | Where-Object Name -like "*123*"
if ($VM -contains "server123"){
    Write-Host "VM server123 found." -ForegroundColor Green -BackgroundColor Black
}

# Force immediate restart of the local computer
Restart-Computer -Force -Confirm:$false

# Script Blocks - blocks of code that can be quickly called and reused
$ScriptBlock = {
    Write-Host "This is inside a script block"
    Get-Date
    Get-Service -Name WinRM
} 
$ScriptBlock.Invoke()
# or
Invoke-Command -ScriptBlock $ScriptBlock

# Start script block as a job with spinning line animation (Only works in PS7+?)
$ScriptBlock = {
    Start-Sleep 10
}
$Symbols = [string[]]('|','/','-','\')
[int]$SymbolIndex = 0
$Job = Start-Job -ScriptBlock $ScriptBlock
while ($Job.JobStateInfo.State -eq 'Running') {
    if ($SymbolIndex -ge $Symbols.Count) {
        [int]$SymbolIndex = 0
    }
    Write-Host -NoNewline -Object ("{0}`b" -f $Symbols[$SymbolIndex++])
    Start-Sleep -Milliseconds 150
}

# Start script block as a job with spiral dot animation (Only works in PS7+?)
$ScriptBlock = {
    Start-Sleep 10
}
$Symbols = [string[]]('⠋','⠙','⠹','⠸','⠼','⠴','⠦','⠧','⠇','⠏')
[int]$SymbolIndex = 0
$Job = Start-Job -ScriptBlock $ScriptBlock
while ($Job.JobStateInfo.State -eq 'Running') {
    if ($SymbolIndex -ge $Symbols.Count) {
        [int]$SymbolIndex = 0
    }
    Write-Host -NoNewline -Object ("{0}`b" -f $Symbols[$SymbolIndex++])
    Start-Sleep -Milliseconds 150
}

# Show completed job information
$JobName = $Job.Name
$JobBegin = $Job.PSBeginTime
$JobEnd = $Job.PSEndTime
$RunTime = $JobEnd - $JobBegin
$FormattedTime = "{0:HH:mm:ss}" -f ([datetime]$RunTime.Ticks)
Write-Log "$JobName is complete."
Write-Log "Start time: $JobBegin"
Write-Log "End time: $JobEnd"
Write-Log "Total run time: $FormattedTime"

# Get list of jobs
Get-Job
# Select relevant properties
Get-Job | Select-Object -Property ID, Name, State

# Write-Host horizontal animation
$String = "Malleus Maleficarum - The Witch's Hammer"
$StringLength = $String.Length
$Char = 0
do {
    $DisplayChar = $String[$Char]
    Write-Host -NoNewLine "$DisplayChar" @Magenta
    Start-Sleep -Milliseconds 100
    $Char++
} until ($Char -eq $StringLength)

# Run ESXCLI commands via PowerShell
    # Get root password
    $RootPassword = Read-Host "Please enter the root password of the ESXi host"
    Clear-Host
    # Set root credentials
    $user = "root"
    $pass = ConvertTo-SecureString $RootPassword -asplaintext -force
    $cred = New-Object -typename System.Management.Automation.PSCredential -ArgumentList $user, $pass
    $ESXiHostSSHConnect = Connect-VIServer -Server $HostNameFQDN -Credential $cred
    $ESXCLI = Get-ESXCLI -VMHost $HostNameFQDN -V2
    # Get a list of user accounts on the host
    $ESXCLI.system.account.list()
    # Get a list of physical NICs on the host
    $ESXCLI.network.nic.list.invoke()
    # Clear password variable when done
    Clear-Variable -Name pass
    Clear-Variable -Name RootPassword
# Use Posh-SSH to open an SSH session and run ESXCLI commands via PowerShell (Requires Posh-SSH module installed and SSH service running)
    # Get root password
    $RootPassword = Read-Host "Please enter the root password of the ESXi host"
    Clear-Host
    # Set root credentials
    $user = "root"
    $pass = ConvertTo-SecureString $RootPassword -asplaintext -force
    $cred = New-Object -typename System.Management.Automation.PSCredential -ArgumentList $user, $pass
    # Start SSH service on host
    Get-VMHostservice -VMHost $HostnameFQDN | Where-Object {$_.Key -eq "TSM-SSH"} | Start-VMHostService -Confirm:$false -ErrorAction SilentlyContinue
    Start-Sleep 5
    # Use Posh-SSH module to open an SSH session
    $SSHSession = New-SSHSession -ComputerName $HostnameFQDN -Credential $cred -AcceptKey
    $Command = "tail -n 30 /scratch/log/auth.log"
    $Result = Invoke-SSHCommand -SSHSession $SSHSession -Command $Command
    $Result.output
    # Close SSH session, suppress command output by redirecting to $null
    Remove-SSHSession -SSHSession $SSHSession > $null
    # Close SSH session with a different way to null output
    $null = Remove-SSHSession -SSHSession $SSHSession
    # Stop SSH service on host
    Get-VMHostservice -VMHost $HostnameFQDN | Where-Object {$_.Key -eq "TSM-SSH"} | Stop-VMHostService -Confirm:$false -ErrorAction SilentlyContinue
    # Clear password variable when done
    Clear-Variable -Name pass
    Clear-Variable -Name RootPassword

# Convert a variable with a switch
$day = 3
$result = switch ($day)
{
    1 {'Monday'}
    2 {'Tuesday'}
    3 {'Wednesday'}
    4 {'Thursday'}
    5 {'Friday'}
    6 {'Saturday'}
    7 {'Sunday'}
}

# If Not Null - Check if variable is null--if not, do something, otherwise do something else (Ex: some clusters have a "555" server and some do not)
# For some commands, $null is a valid output - be careful using this for error handling
$VM = Get-VM | Where-Object Name -like "*555*"
if ($VM) {
    $Disks = Get-HardDisk -VM $VM
    $DiskCount = $Disks.count
    $VMname = $VM.name
    Write-Log -Message "VM: $VMname, Disk Count: $DiskCount" -NoHost
} else {}

# If Null - Opposite of above. Instead of checking if variable IS NOT null, it checks if a variable IS null
if(!$Variable) {
    # code
} else {}

# If/Else - Set condition variables, check the condition of variables, if true do something, if false do something else, write to log file
$Disks5726 = Get-VsanDisk -VMHost $Host5726
$Disks2876 = Get-VsanDisk -VMHost $Host2876
$DiskVersion5726 = $Disks5726.DiskFormatVersion
$DiskVersion2876 = $Disks2876.DiskFormatVersion
if ($DiskVersion5726 -ne '15' -or $DiskVersion2876 -ne '15') {
    Write-Log "$GetCluster - vSAN disk formats outdated. Starting vSAN on-disk format upgrade."
    Start-VsanClusterDiskUpdate -Cluster $GetCluster -Confirm:$False
} else {
    Write-Log "$GetCluster - vSAN disk formats up to date."
}

# Nested If/Elseif/Else - Evaluates first condition, if true evaluates two sub-conditions, ending else catches anything that does not meet the
    # first condition, performs actions based on results, writes to log file
if ($VM.Name -like "*399*") {
    if ($VM.PowerState -like "PoweredOn") {
        Write-Log "VM $VM is a 399 server and is powered on."
    } elseif ($VM.PowerState -like "PoweredOff") {
        Write-Log "VM $VM is a 399 server and is powered off."
    }
} else {
    Write-Log "VM $VM is not a 399 server."
}

# If statement checking for a match against a set of values
if ($Domain -notmatch "dds|dpos") {
    Write-Log -Message "Invalid domain" -Level Error
    throw
}

# Do/Until statement - Repeats a loop until a condition is satisfied
do {
    $VMHostStatus = (Get-VMHost -Name $Host2876Name).State
    Write-Log "Waiting for $Host2876Name host to exit maintenance mode..."
    Start-Sleep 10
} until ($VMHostStatus -eq "Connected")

# While loop - performs a loop while a condition is satisifed
while ($val -ne 3)
{
    $val++
    Write-Host $val
    Start-Sleep 1
}

# Create a formatted timestamp (Best to use Write-Log instead)
$Timestamp = Get-Date -Format "dddd MM/dd/yyyy HH:mm:ss"

# Dot sourcing calls another script
. "C:\Users\karwosm\Documents\Scripts\!!My Scripts\Magnum Opus\Matrix_Script_Exit_Full.ps1"

# Hashtable parameter splatting
$HashArguments = @{
  Path = "test.txt"
  Destination = "test2.txt"
  WhatIf = $true
}
Copy-Item @HashArguments

# Send email
$mailserverfqdn = 'mailserver.domain.com'
$subject = "Your admin account password has been reset"
$body = "The password for user account $user has been reset to: $password"
$to = "server_admin@domain.com"
$from = "password.reset@domain.com"
Send-MailMessage -SMTPServer $mailserverfqdn -Port 25 -From $from -To $to -Subject $subject -Body $body -Priority High

# Create a collection (Performance optimized)
$Random = New-Object -TypeName System.Random
$Collection = foreach ($i in 1..1000) {
    $Random.Next(0,1000)
}

# Get a list of installed software
$Installer = New-Object -ComObject WindowsInstaller.Installer; $InstallerProducts = $Installer.ProductsEx("", "", 7); $InstalledProducts = ForEach($Product in $InstallerProducts){[PSCustomObject]@{ProductCode = $Product.ProductCode(); LocalPackage = $Product.InstallProperty("LocalPackage"); VersionString = $Product.InstallProperty("VersionString"); ProductPath = $Product.InstallProperty("ProductName")}}

# Uninstall a package
(Get-Package).where({$_.Name -like "Microsoft Monitoring Agent"}) | Uninstall-Package

# Install an MSI executable file
$NinjaInstaller = "C:\Users\karwosm\Desktop\NinjaOne\NinjaOne_Agent_Installers\Ninja_DPOS_Mountain_Arizona_Pacific.msi"
Start-Process msiexec "/i $NinjaInstaller /qn"

# Find an MSI uninstall string and execute it (Does not work for .exe installations)
$SoftwareName = "Microsoft SQL Server 4992 Native Client"
$SoftwareInfo = Get-ChildItem -Path HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall, HKLM:\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Uninstall | Get-ItemProperty | Where-Object {$_.DisplayName -match $SoftwareName } | Select-Object -Property DisplayName, UninstallString, PSChildName
$ProductCode = $SoftwareInfo.PSChildName
# Uninstall
Start-Process 'msiexec.exe' -ArgumentList " /passive /x $ProductCode" -Wait # Other common silent strings include /q /qn /s

# Array used with do/until - Arrays are used to store multiple objects (Can be different types) in one variable
    # Arrays start at integer 0 - index into arrays with [x]
$HostArray = Get-Cluster $ClusterName | Get-VMHost
$Host0 = $HostArray[0]
$Host1 = $HostArray[1]
$HostCount = $HostArray.count
$Int = 0
do {
    $SelectHost = $HostArray[$Int]
    $HostName = $SelectHost.name
    Write-Log "Performing action on host $HostName"
    $Int++
} until ($Int -eq $HostCount)

# Type casting variables
[string]$NewString = "Hello world"
$NewString = [string] "Hello world"
[int]$Int = 0
$Int = [int] 0
# Type casting of each object within an array
$Symbols = [string[]]('|','/','-','\')
# $Symbols is a Sysem.Array which contains strings
# $Symbols[1] for example, is a string
# Dynamic casting
$d = [DateTime]
"12/25/3997" -as $d

# Create a basic hash table
$NetworkInfoTable = @{AdapterName = "$AdapterDescription"; MACAddress = "$MACAddress"; IPv4Address = "$IPv4Address"; SubnetMask = "$SubnetMask"; DefaultGateway = "$DefaultGateway"; DNSServers = "$DNSServers"}

# Combining arrays + more array stuff
# Create new array with type casting
[array]$ScoreTable = @()
# Import array from CSV
[array]$ScoreTable = Import-CSV $HighScoresFile
# Create new score array
$Player = $env:username
$Date = Get-Date
$Score = 1..100 | Get-Random
[array]$NewScore = @()
$NewScore = [PSCustomObject]@{
    "Date"   = "$Date";
    "Player" = "$Player";
    "Score"  = "$Score";
}
# Combine new array with existing array
$ScoreTable += $NewScore
# Export high scores table to CSV
$ScoreTable | Export-CSV -Path $HighScoresFile -Append
# Display top 10 high scores
Import-CSV -Path $HighScoresFile | Sort-Object {[int]$_.Score} -Descending | Select-Object -First 10 | Out-GridView -Title "~~~~~High Scores~~~~~"

# Compare two arrays for matching items
$Services = (Get-Service).Name
$TargetServices = @(
    'WiaRPC';
    'wisvc';
    'XboxNetApiSvc';
    'notarealservice';
    'fakeservice'
)
[array]$Matches = @()
foreach ($S in $Services) {
    if ($TargetServices -contains $S) {
        $Matches += $S
    }
}
$Matches

# Ping test loop
$HostName = server1
do {
    $Ping = (Test-Connection $HostName -Quiet)
    Write-Log "Waiting for response from host $HostName..."
    Start-Sleep 10
} until ($Ping -eq $true)

# Ping test if true
$HostName = server1
if ($Ping = (Test-Connection $HostName -Quiet)) {
    Write-Log "Ping successful"
    # Execute commands such as New-PSSession
} else {
    Write-Log "Ping failed" -Level Error
}

# Test specific port connection
$Target = "vront003"
$Result = Test-NetConnection -ComputerName $Target -Port 80
$Result.PingSucceeded

# Sleep counter
$SleepCount = 15
Write-Log "Sleeping for $SleepCount seconds..."
foreach ($Z in 1..$SleepCount) {
    Write-Log "$Z"
    Start-Sleep 1
}

# Countdown with beeps
Write-Host "Game starting in 3 seconds..." -ForegroundColor Cyan -BackgroundColor Black
foreach ($Z in 3..1) {
    Write-Host "$Z" @Yellow
    [console]::beep(600,250)
    Start-Sleep 1
}
[console]::beep(900,500)
Write-Host "GO!!!" @Green

# Take a snapshot of a powered on VM
$VM = Get-Cluster $ClusterName | Get-VM | Where-Object {$_.Name -like "*370*" -and $_.PowerState -eq 'PoweredOn'}
New-Snapshot -VM $VM -Name BeforePatch

# Get currently logged on user's desktop path
$User = $env:username
$DesktopPath = "C:\users\$user\desktop"

# Test if a file or folder exists at a specific path, if not, create the directories and file and nullify console output
$TestPath = "C:\Support\test.txt"
if (!(Test-Path $TestPath)) {
    $null = New-Item -Path $TestPath -Force
}

# Create a directory if it doesn't exist and nullify console output
$null = New-Item -Path "C:\Support\test1\test2" -ItemType "directory" -ErrorAction SilentlyContinue
$path = "C:\Support\logfile.log"
if (!(Test-Path $path)) {
    $null = New-Item -Path $path -Force
}

# Expand/unzip a zipped file archive
Expand-Archive -LiteralPath "C:\Users\karwosm\Desktop\WinX64_File_System_Core.zip" -DestinationPath "C:\Users\karwosm\Desktop\WinX64_File_System_Core"

# Compress/zip a folder with parameter splatting
$compress = @{
    Path = "C:\Reference\Draftdoc.docx", "C:\Reference\Images\*.vsd"
    CompressionLevel = "Fastest"
    DestinationPath = "C:\Archives\Draft.zip"
}
Compress-Archive @compress

# Export data to a text file
$ESXiHostname | Out-File "$PathVendorSuppliedAccounts\$FileNameVendorSuppliedAccountsESX.txt"
$ESXiVersion | Out-File "$PathVendorSuppliedAccounts\$FileNameVendorSuppliedAccountsESX.txt" -Append
Add-Content -Path "$PathVendorSuppliedAccounts\$FileNameVendorSuppliedAccountsESX.txt" -Value "Default vendor-supplied accounts screen print:"
# Export data to a CSV file
$Req21a | Export-CSV -Path "$PathVendorSuppliedAccounts\$FileNameVendorSuppliedAccounts.csv" -NoTypeInformation
# or
Get-CimInstance Win32_ComputerSystem | Select-Object -Property * | Out-File "c:\support\Win32_ComputerSystem.csv"

# Create a credential object
$User = "Domain01\User01"
$Password = ConvertTo-SecureString -String "P@sSwOrd" -AsPlainText -Force
$Credential = New-Object -TypeName System.Management.Automation.PSCredential -ArgumentList $User, $Password
# Create a credential object from prompts
do {
    $Username = Read-Host "Please enter the username for the LXCA connection (Ex. dpos\karwosm)"
    $Password = Read-Host "Please enter the password for user $Username"
    Write-Host "Username: $Username" @MTron
    Write-Host "Password: $Password" @MTron
    $Confirm = Read-Host "If the above username and password are correct, enter 'y' to continue. Otherwise, enter 'n' to alter the username and password."
} until ($Confirm -eq "y")
$PasswordSecure = ConvertTo-SecureString -String $Password -AsPlainText -Force
$Credential = New-Object -TypeName System.Management.Automation.PSCredential -ArgumentList $Username, $PasswordSecure
Clear-Variable -Name Password
Clear-Variable -Name PasswordSecure
Clear-Host

# Easier, more secure, more efficient way to create a credential object
$MyCredential = Get-Credential -Message "Please enter root username and password for the ESXi host."

# Using encrypted key files to import for credential object
# To create encrypted keys:
$creds = Get-Credential -Message "Enter credentials: (domainname\username)"
$username = $creds.UserName.Split("\")[1]
New-Item -Path C:\Support\Keys -ItemType Directory -Force
$path="c:\support\keys"
# Generate a random AES Encryption Key
$AESKey = New-Object Byte[] 32
[Security.Cryptography.RNGCryptoServiceProvider]::Create().GetBytes($AESKey)
# Store the AESKey in a file
Set-Content "$Path\$username.key" $AESKey   # Any existing AES Key file will be overwritten
$password = $creds.Password | ConvertFrom-SecureString -Key $AESKey
Add-Content "$path\$username.txt" $password

# Once you have your username.txt & username.key files, these will need to be copied to the template for use
# In the script (inside the operating system), run the following to create your credential object:
$username = "dds\svc_serverbuild"
$userkey = Get-Content "c:\support\keys\svc_serverbuild.key"
$userpwd = Get-Content "c:\support\keys\svc_serverbuild.txt"
$secpwd = $userpwd | ConvertTo-SecureString -Key $userkey
$credObj = New-Object System.Management.Automation.PSCredential -ArgumentList $username, $secpwd
# To make changes to objects in Active Directory (from the operating system):
Install-WindowsFeature -Name RSAT-AD-PowerShell -IncludeManagementTools
Import-Module ActiveDirectory
$DCName = (Get-ADDomainController -Discover -Service ADWS).HostName.value
Get-Adcomputer $env:COMPUTERNAME -Credential ($credObj) | Move-ADObject -Credential ($credObj) -TargetPath "OU=Application,OU=Arizona,OU=Servers,DC=DPOS,DC=LOC" -Server $DCName
Set-ADComputer $env:COMPUTERNAME -credential ($credObj)  -Description "$description" -Confirm:$false -Server $DCName
# Remove RSAT Active Directory for Powershell and delete files
Remove-WindowsFeature -Name RSAT-AD-PowerShell -Confirm:$false
Remove-Item -Path "c:\support\keys" -Recurse -Confirm:$false

# Migrate powered on VM's off of current host to other hosts in the cluster
    # Uses -RunAsync to perform migrations in parallel
Write-Log "Migrating VM's off of host $HostName to other hosts in cluster $ClusterName."
$VMArray = $SelectHost | Get-VM | Where-Object {$_.powerstate -eq 'PoweredOn' -and $_.name -notlike '*vCLS-*'} | Sort-Object -Property "NumCPU" -Descending
$VMCount = $VMArray.count
$OtherHostsArray = $GetCluster | Get-VMHost | Where-Object {$_.name -notlike "$HostName"}
$OtherHostsCount = $OtherHostsArray.count
$VMInt = 0
$HostInt = 0
do {
    $TargetVM = $VMArray[$VMInt].name
    $TargetHost = $OtherHostsArray[$HostInt].name
    Write-Log "Migrating $TargetVM to $TargetHost"
    $VMArray[$VMInt] | Move-VM -Destination $OtherHostsArray[$HostInt] -RunAsync
    $VMInt++
    $HostInt++
    if ($HostInt -eq $OtherHostsCount){
        $HostInt = 0
    } else {}
} until ($VMInt -eq $VMCount)

# New-PSSession - This can be used to invoke commands locally within a Windows operating system
    # Use $Result1 = at the beginning to export information from the remote session
    # Use -ArgumentList and param() to import variables into the remote session
$Server = "vront004.dds.domain.net"
$Sesh1 = New-PSSession -ComputerName $Server
$Result1 = Invoke-Command -Session $Sesh1 -ArgumentList $Server -Scriptblock {
    param($Server)
    $SENSStatus = (Get-Service | Where-Object Name -like "SENS").Status
    $Timestamp = Get-Date
    "[$Timestamp] SENS service is $SENSStatus on $Server"
    Start-Sleep 5
    $WecsvcStatus = (Get-Service | Where-Object Name -like "Wecsvc").Status
    $Timestamp = Get-Date
    "[$Timestamp] Wecsvc service is $WecsvcStatus on $Server"
}
# Add logging from the remote session into the log file
Add-Content -Path $ScriptLogPath -Value $Result1
# Remove the session
Remove-PSSession $Sesh1
# Copy a file from the local machine to a session
Copy-Item -ToSession $Sesh1 -Path C:\PowerShellScripts\SampleText.txt -Destination C:\SampleText.txt
# This example is passes the $Result1 hashtable back into a session
$Result2 = Invoke-Command -Session $Sesh -ArgumentList $Result1 -Scriptblock {
    param($Result1)
    New-Item -Path "C:\Support\logs\" -ItemType "directory" -ErrorAction SilentlyContinue
    $LogPath = "C:\Support\logs\Network_Info.log"
    $Result1["Adapter"] >> $LogPath
    $Result1["MACAddress"] >> $LogPath
    $Result1["IPv4Address"] >> $LogPath
    $Result1["SubnetMask"] >> $LogPath
    $Result1["DefaultGateway"] >> $LogPath
    $Result1["DNSServers"] >> $LogPath   
}
# Invoke commands on multiple remote computers simultaneously using the -AsJob parameter
$InputFile = Get-Content "C:\scripts\karwosm\input.txt"
$Sesh = New-PSSession -ComputerName $InputFile
$ScriptBlock = {
    Get-EventLog system
}
Invoke-Command -Session $Sesh -ScriptBlock $ScriptBlock -AsJob

# Run a command as a different user
$username = 'username'
$password = 'password'
$securePassword = ConvertTo-SecureString $password -AsPlainText -Force
$credential = New-Object System.Management.Automation.PSCredential $username, $securePassword
Start-Process Notepad.exe -Credential $credential

# -WhatIf - Use this to see what actions will be performed without actually completing them
$Path = "C:\Windows\ccmcache"
Get-ChildItem -Path $Path -Recurse -Force | Remove-Item -Force -Recurse -WhatIf
# Remove/delete a folder and all subfolders and files recursively without confirmation
Remove-Item -Path "C:\Windows\SoftwareDistribution.old" -Recurse -Confirm:$false

# Create registry keys and different types of entries
$path1 = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings'
$path2 = 'HKLM:\Software\Policies\Microsoft\Windows\CurrentVersion\Internet Settings'
New-Item -Path $path1
New-ItemProperty -Path $path1 -Name 'ProxyEnable' -Value 1 -PropertyType DWord -Force # Enables system proxy
New-ItemProperty -Path $path1 -Name 'ProxyServer' -Value '172.16.8.15' -PropertyType String -Force # Specifies proxy address
New-Item -Path $path2
New-ItemProperty -Path $path2 -Name 'ProxySettingsPerUser' -Value 0 -PropertyType DWord -Force # Sets the proxy configuration as per machine (Not per user)
# Find and remove/delete registry keys
$VMwareRegistryKeys = Get-ChildItem -Path "HKLM:\SYSTEM\CurrentControlSet\services\" | Get-ItemProperty | Where-Object {$_.DisplayName -like "*vmware*"}
$VMwareRegistryKeys | Remove-Item -Recurse -Confirm:$false
# Remove a programs list entry
$VMwareUninstallKey = Get-ChildItem -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall" | Get-ItemProperty | Where-Object {$_.DisplayName -like "*vmware*"}
$VMwareUninstallKey | Remove-Item -Recurse -Confirm:$false

# Use any Unicode character as a variable
${🜁} = "Air"
${🜂} = "Fire"
${🜃} = "Earth"
${🜄} = "Water"
Write-Host "The four classical alchemical elements are ${🜁}, ${🜃}, ${🜂}, and ${🜄}, and are believed to compose all matter."

# Use substring method to extract a portion of a string
$DatacomComputerName = (Get-CimInstance Win32_ComputerSystem).Name
$StoreCode = $DatacomComputerName.Substring(1,4) # This takes a string and extracts characters 1 through 4
$ComputerName = (Get-CimInstance Win32_ComputerSystem).Name
$ComputerMinusOne = $ComputerName.Substring(2) # This removes the first two characters of the string

# Remove characters from the end of a string
$String = "String cheese"
$String.Substring(0,$String.Length-3) # Outputs: "string che"

# Convert FQDN to short name
$ServerFQDN = "servert876.dds.domain.net"
if ($ServerFQDN -like "*.dds.domain.net*") {
    $ServerShortName = $ServerFQDN.Substring(0,$ServerFQDN.Length-17) 
} elseif ($ServerFQDN -like "*.dpos.loc*") {
    $ServerShortName = $ServerFQDN.Substring(0,$ServerFQDN.Length-9) 
} elseif ($ServerFQDN -like "*.cdicon.com*") {
    $ServerShortName = $ServerFQDN.Substring(0,$ServerFQDN.Length-11) 
} else {}

# Convert string to uppercase
$String.ToUpper()

# Get free random IP address within a specified subnet
do {
    $last_octet = Get-Random -Minimum 11 -Maximum 241
    $freeip = ("192.168.12." + $last_octet)
    $test = Test-Connection $freeip -Quiet -Count 2 -BufferSize 16
    $gateway = "192.168.1.1"
    $subnetmask="255.255.0.0"
    $dns_servers = "192.168.1.15","192.168.1.14"
} until ($test -ne $true)

# Set static IP address
$IP = "10.10.10.10"
$MaskBits = 24 # This means subnet mask = 255.255.255.0
$Gateway = "10.10.10.1"
$Dns = "10.10.10.100"
$IPType = "IPv4"
# Retrieve the network adapter that you want to configure
$adapter = Get-NetAdapter | ? {$_.Status -eq "up"}
# Remove any existing IP, gateway from our ipv4 adapter
If (($adapter | Get-NetIPConfiguration).IPv4Address.IPAddress) {
 $adapter | Remove-NetIPAddress -AddressFamily $IPType -Confirm:$false
}
If (($adapter | Get-NetIPConfiguration).Ipv4DefaultGateway) {
 $adapter | Remove-NetRoute -AddressFamily $IPType -Confirm:$false
}
 # Configure the IP address and default gateway
$adapter | New-NetIPAddress -AddressFamily $IPType -IPAddress $IP -PrefixLength $MaskBits -DefaultGateway $Gateway
# Configure the DNS client server IP addresses
$adapter | Set-DnsClientServerAddress -ServerAddresses $DNS

# Get all network enabled adapters and disable (killswitch)
$Adapters = Get-Netadapter | Where-Object {$_.Status -ne "Disabled"}
$AdapterNames = $Adapters.Name
foreach ($A in $AdapterNames) {
    Disable-NetAdapter -Name $A -Confirm:$false -Force
}

# Show current computer's IP address
$env:HostIP = (
    Get-NetIPConfiguration |
    Where-Object {
        $_.IPv4DefaultGateway -ne $null -and
        $_.NetAdapter.Status -ne "Disconnected"
    }
).IPv4Address.IPAddress

# Show current computer's operating system
$opsys = (Get-WmiObject win32_operatingsystem).caption
Write-Host "Operating system: $opsys"

# Show elapsed time and require user input to exit
Write-Host "Press q to exit script." -ForegroundColor Yellow -BackgroundColor Black
$Time = [System.Diagnostics.Stopwatch]::StartNew()
while ($true) {
    $CurrentTime = $Time.Elapsed
    Write-host $([string]::Format("`rTime: {0:d2}:{1:d2}:{2:d2}",
        $CurrentTime.hours,
        $CurrentTime.minutes,
        $CurrentTime.seconds)) -nonewline
    sleep 1
    if ($Host.UI.RawUI.KeyAvailable -and ("q" -eq $Host.UI.RawUI.ReadKey("IncludeKeyUp,NoEcho").Character)) {
        Write-Host "`nScript has been exited." -ForegroundColor Yellow -BackgroundColor Black
        break;
    }
}

# Loop a script infinitely
do {
    Write-Log "Script is running..."
    # Script body
    do {
        $Again = Read-Host "Do you want to run the script again? (Y/N)"
        if (($Again -eq "Y") -or ($Again -eq "N")) {
            $Go = $true
        }
        else {
            Write-Error "Invalid input. Please try again."
            $Go = $false
        }
    } until ($Go)
} until ($Again -eq "N")
Write-Log "Script completed."

# Infinite loop
While ($true) { 
    $i++
    Write-Host "Action has run $i times"
    Start-Sleep 5
}

# Create/delete registry keys to continue running scripts after a reboot
# Delete previous keys
REG DELETE HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run /v Run /f
# Create new key to automatically run next script
regedit -s C:\windows\setup\scripts\WindowsFirstRun.reg
<#   .reg file contents:
[HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run]
"Run"="c:\\windows\\system32\\WindowsPowershell\\v1.0\\powershell.exe -ExecutionPolicy Bypass -file c:\\windows\\setup\\scripts\\JoinDomain.ps1"
#>

# Save console output as a variable by piping to Tee-Object
Write-Log "Changing root password on host $I"
$ESXiHost = Get-VMHost $I
$ESXCLI = Get-EsxCli -VMHost $ESXiHost -V2
$arguments = $ESXCLI.system.account.set.CreateArgs()
$arguments.id = 'root'
$arguments.password = $NewRootPassword
$arguments.passwordconfirmation = $NewRootPassword
$ESXCLI.system.account.set.Invoke($arguments) | Tee-Object -Variable Result # This command outputs "true" to the console if it succeeds
if ($Result -eq "true") {
    Write-Log "Root password change succeeded on host $I"
} else {
    Write-Log "Root password change failed on host $I" -Level Error
}

# Save Verbose console output as a variable
$verboseOutput = & { Write-Verbose "This is a verbose message" -Verbose } 4>&1

# Basic menu
$Title = "What would you like to do?"
$Prompt = "Enter your choice"
$Choices = [System.Management.Automation.Host.ChoiceDescription[]] @("&Yes", "&No", "M&aybe")
$Default = 0
$Choice = $host.UI.PromptForChoice($Title, $Prompt, $Choices, $Default)
switch ($choice) {
    0{write-output "you chose yes"}
    1{write-output "you chose no"}
    2{write-output "you chose maybe"}
}

#region Example of how to create collapsible regions for organizational purposes
Write-Host "This is a collapsible region"
#endregion

# Estimate the time remaining in foreach loop
$pings = 7
for ($x=1 ; $x -le $pings; $x++) {
	$start = get-date
	ping google.com -n 3 | out-null
	$benchmark = get-date
	$delta = $benchmark - $start
	$loops_left = $pings - $x 
"time left: $($delta.totalseconds * $loops_left)"
}

# Create a scheduled task to run a PowerShell script after a reboot
$action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-ExecutionPolicy Bypass -File C:\Support\BuildXCP.ps1 -pass $pass -description $description"
$trigger = New-ScheduledTaskTrigger -AtStartup
$settings = New-ScheduledTaskSettingsSet -Priority 5 -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
$principal = New-ScheduledTaskPrincipal -UserId 'SYSTEM' -LogonType ServiceAccount
Register-ScheduledTask -TaskName 'BuildXCP' -Action $action -Trigger $trigger -Settings $settings -Principal $principal
# Unregister scheduled task in the next script
$TaskName = 'BuildXCP'
Write-Log "Ungregistering scheduled task: $TaskName"
Unregister-ScheduledTask -TaskName "$TaskName" -Confirm:$false

# Display a pop-up message window
$wshell = New-Object -ComObject Wscript.Shell
$wshell.Popup("Running new build script and joining DDS domain...", 0, "Alert", 0)

# Measure-Command
Measure-Command { Get-ChildItem -Path C:\Windows\*.txt -Recurse }
# Use instead of Measure-Command to more accurately benchmark scripts (Stopwatch takes script output into account)
function start-stopwatch {
    $script:StopWatch = [System.Diagnostics.Stopwatch]::StartNew()
    write-output "Stopwatch started at $(get-date). Use stop-stopwatch or esw to stop."
}
function stop-stopwatch {
    $script:StopWatch.Stop()
    write-output "Stopwatch stopped at $(get-date). Elapsed time is $($script:StopWatch.elapsed.tostring())"
    write-output $script:Stopwatch.Elapsed
}
function continue-stopwatch {
    $script:StopWatch.Start()
    write-output "Stopwatch continuing from $($script:StopWatch.elapsed.tostring())"
}
function get-stopwatch {
    If ($script:Stopwatch.IsRunning) {$state = "running"}Else{$state = "stopped"}
    write-output "Stopwatch is currently $state. Elapsed time is $($script:StopWatch.elapsed.tostring())"
    write-output $script:Stopwatch.Elapsed
}
Start-Stopwatch
Get-Service | Where-Object Status -eq Running | select -F 5
Stop-Stopwatch

# Select the PDC (Primary Domain Controller) and run all AD commands against it to avoid delayed replication issues
Install-WindowsFeature -Name RSAT-AD-PowerShell -IncludeManagementTools
Import-Module ActiveDirectory
$PDC = Get-AdDomain | Select-Object -ExpandProperty PDCEmulator
# Get an AD group
$Group = (Get-ADGroup -Server $PDC -Filter "(Name -like '$ServerName*' -and Name -like '*$Share*' -and Name -like '*Full')").Name
# Add a member to an AD group
Add-ADGroupMember -Server $PDC -Identity $Group -Members $UserOrGroupSansDomain
# Select a random DC (Domain Controller)
$DCName = (Get-ADDomainController -Discover -Service ADWS).HostName.value
Set-ADComputer $ComputerName -Credential $cred -Description "$description" -Confirm:$false -Server $DCName

# Print script end time and add log entry
$ElapsedTime = (Get-Date) - $StartTime
$TotalTime = "{0:HH:mm:ss}" -f ([datetime]$ElapsedTime.Ticks)
Write-Log "Script $ScriptName completed. Total run time: $TotalTime"
Write-Host "Log file located at $ScriptLogPath" @Green

<#
# Clean up
Disconnect-VIServer -Confirm:$false
Clear-Variable -Name pass
Clear-Variable -Name RootPassword
Clear-Variable -Name Password
Clear-Variable -Name PasswordSecure
Remove-Variable -Name * -ErrorAction SilentlyContinue # This removes ALL variables including default parameter settings - Must exit PowerShell after
Get-PSSession | Remove-PSSession
Clear-Host
#>

<#
>>>>>>Links<<<<<<
>>>Forums<<<
https://forums.powershell.org/c/powershell-qa/5
https://communities.vmware.com/t5/VMware-PowerCLI-Discussions/bd-p/2805
https://www.reddit.com/r/PowerShell/
https://serverfault.com/

>>>Blogs<<<
https://devblogs.microsoft.com/powershell-community/
https://powershellisfun.com/
https://www.lucd.info/
https://thesysadminchannel.com/
https://devblogs.microsoft.com/powershell/
https://adamtheautomator.com/tag/powershell/
https://fullstackgeek.net/
https://virtuallyjason.blogspot.com/

>>>Resources<<<
https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/?view=powershell-7.4
https://learn.microsoft.com/en-us/powershell/module/activedirectory/?view=windowsserver4999-ps
https://vdc-repo.vmware.com/vmwb-repository/dcr-public/6fb85470-f6ca-4341-858d-12ffd94d975e/4bee17f3-579b-474e-b51c-898e38cc0abb/doc/index.html
https://learn.microsoft.com/en-us/powershell/scripting/learn/ps101/03-discovering-objects?view=powershell-7.2
https://learn.microsoft.com/en-us/powershell/scripting/learn/ps101/09-functions?view=powershell-7.4
https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_logical_operators?view=powershell-7.3
https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_arithmetic_operators?view=powershell-7.3
https://learn.microsoft.com/en-us/powershell/gallery/how-to/working-with-packages/manual-download?view=powershellget-2.x
https://randomnote1.github.io/powershell/manually-install-module-from-the-powershell-gallery/
https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/cimwin32-wmi-providers

>>>Modules<<<
https://www.powershellgallery.com/
https://www.powershellgallery.com/packages/PoshFunctions/2.2.10 (Includes Show-Object)

>>>Tools<<<
https://code.visualstudio.com/
https://code.visualstudio.com/docs/introvideos/configure

>>>Terminal<<<
https://apps.microsoft.com/detail/9n0dx20hk701?hl=en-us&gl=US#activetab=pivot:overviewtab
https://lazyadmin.nl/powershell/customizing-windows-terminal/
https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_profiles?view=powershell-7.4
function prompt 
{
$Time = (Get-Date).ToString("hh:mm") 
$host.ui.rawui.WindowTitle = (Get-Location)
"$Time > "
}

>>>ASCII Art<<<
https://patorjk.com/software/taag/#p=display&f=Graffiti&t=Type%20Something%20
https://textkool.com/en/ascii-art-generator?hl=default&vl=default&font=Slant&text=PowerCLI%0AScript%0ATemplate
https://www.asciiart.eu/image-to-ascii

>>>Style<<<
https://github.com/PoshCode/PowerShellPracticeAndStyle/issues/81
https://poshcode.gitbook.io/powershell-practice-and-style/style-guide/code-layout-and-formatting

#>