$ErrorActionPreference = 'Stop';
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url        = 'https://global.synologydownload.com/download/Utility/NoteStationClient/2.2.5-804/Windows/i686/synology-note-station-client-2.2.5-804-win-x86-Setup.exe'
$url64      = 'https://global.synologydownload.com/download/Utility/NoteStationClient/2.2.5-804/Windows/x86_64/synology-note-station-client-2.2.5-804-win-x64-Setup.exe'
$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  unzipLocation = $toolsDir
  fileType      = 'exe'
  url           = $url
  url64bit      = $url64

  softwareName  = 'Synology Note Station Client*'

  checksum      = '8560d129f6e58831f6f7379b5e7031fc'
  checksumType  = 'md5'
  checksum64    = '4db9923529cbc33fe155beccd804e503'
  checksumType64= 'md5'

  silentArgs   = '/S'
  validExitCodes= @(0)
}

Install-ChocolateyPackage @packageArgs
