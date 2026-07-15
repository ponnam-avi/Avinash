####################
# This script is copied to the instance during AMI prep and placed in the directory "C:\ProgramData\Amazon\EC2-Windows\Launch\Scripts"
# due to the 16k limit on userdata passed to instance during boot sequence. All registry settings, etc are included in userdata scripts
####################
# Script parameters
[string]$AWSSecretAD = "arn:aws:secretsmanager:us-east-1:957172867324:secret:nrg-nrg-wintel-prod-aws-ad-svc-acct-L0XbFQ"
[string]$DomainShortName = "nrg"
[string]$WSUSADGroup = "WSUS-SERVERS-AWS-SG"
[string]$LAPSADGroup = "LAPS-servers"
class Logger {
	#----------------------------------------------
	[string] hidden  $cwlGroup
	[string] hidden  $cwlStream
	[string] hidden  $sequenceToken
	#----------------------------------------------
	# Log Initialization
	#----------------------------------------------
	Logger([string] $Action) {
		$this.cwlGroup = "/ps/boot/configuration/"
		$this.cwlStream	= "{0}/{1}/{2}" -f $env:COMPUTERNAME, $Action,
		(Get-Date -UFormat "%Y-%m-%d_%H.%M.%S")
		$this.sequenceToken = ""
		#------------------------------------------
		if ( !(Get-CWLLogGroup -LogGroupNamePrefix $this.cwlGroup) ) {
			New-CWLLogGroup -LogGroupName $this.cwlGroup
			Write-CWLRetentionPolicy -LogGroupName $this.cwlGroup -RetentionInDays 3
		}
		if ( !(Get-CWLLogStream -LogGroupName $this.cwlGroup -LogStreamNamePrefix $this.cwlStream) ) {
			New-CWLLogStream -LogGroupName $this.cwlGroup -LogStreamName $this.cwlStream
		}
	}
	#----------------------------------------
	[void] WriteLine([string] $msg) {
		$logEntry = New-Object -TypeName "Amazon.CloudWatchLogs.Model.InputLogEvent"
		#-----------------------------------------------------------
		$logEntry.Message = $msg
		$logEntry.Timestamp = (Get-Date).ToUniversalTime()
		if ("" -eq $this.sequenceToken) {
			# First write into empty log...
			$this.sequenceToken = Write-CWLLogEvent -LogGroupName $this.cwlGroup `
				-LogStreamName $this.cwlStream `
				-LogEvent $logEntry
		}
		else {
			# Subsequent write into the log...
			$this.sequenceToken = Write-CWLLogEvent -LogGroupName $this.cwlGroup `
				-LogStreamName $this.cwlStream `
				-SequenceToken $this.sequenceToken `
				-LogEvent $logEntry
		}
	}
}
[Logger]$log = [Logger]::new("AddMemberToADGroups")
$log.WriteLine("------------------------------")
$log.WriteLine("Log Started - V4.0")
$RunUser = $env:username
$log.WriteLine("PowerShell session user: $RunUser")
$log.WriteLine("Loading Secret <" + $AWSSecretAD + ">")
Import-Module AWSPowerShell
try { $SecretObj = (Get-SECSecretValue -SecretId $AWSSecretAD) }
catch {
	$log.WriteLine("Could not load secret <" + $AWSSecretAD + "> - terminating execution")
	return
}
[PSCustomObject]$Secret = ($SecretObj.SecretString  | ConvertFrom-Json)
$log.WriteLine("Retrieved username (from Secret): <" + $Secret.username + ">")
$password = $Secret.password | ConvertTo-SecureString -asPlainText -Force
$username = $DomainShortName.ToUpper() + "\" + $secret.username
$credential = New-Object System.Management.Automation.PSCredential($username, $password)
[string]$MachineName = $env:COMPUTERNAME
$log.WriteLine("Adding computer to AD Group: <" + $WSUSADGroup + ">")
try {
	ADD-ADGroupMember -identity $WSUSADGroup –members $MachineName$  -Credential $credential
}
catch {
	$log.WriteLine("Could not add computer to AD Group: <" + $WSUSADGroup + "> - terminating execution")
	return
}
$log.WriteLine("Adding computer to AD Group: <" + $LAPSADGroup + ">")
try {
	ADD-ADGroupMember -identity $LAPSADGroup –members $MachineName$  -Credential $credential
}
catch {
	$log.WriteLine("Could not add computer to AD Group: <" + $LAPSADGroup + "> - terminating execution")
	return
}
