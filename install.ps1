$ErrorActionPreference = 'Stop'
$key = 'HKCU:\Control Panel\Cursors'
Set-ItemProperty -Path $key -Name 'Arrow' -Value (Join-Path $PSScriptRoot 'Arrow.cur')
Set-ItemProperty -Path $key -Name 'Help' -Value (Join-Path $PSScriptRoot 'Help.cur')
Set-ItemProperty -Path $key -Name 'AppStarting' -Value (Join-Path $PSScriptRoot 'AppStarting.cur')
Set-ItemProperty -Path $key -Name 'Wait' -Value (Join-Path $PSScriptRoot 'Wait.cur')
Set-ItemProperty -Path $key -Name 'Crosshair' -Value (Join-Path $PSScriptRoot 'Crosshair.cur')
Set-ItemProperty -Path $key -Name 'IBeam' -Value (Join-Path $PSScriptRoot 'IBeam.cur')
Set-ItemProperty -Path $key -Name 'NWPen' -Value (Join-Path $PSScriptRoot 'NWPen.cur')
Set-ItemProperty -Path $key -Name 'No' -Value (Join-Path $PSScriptRoot 'No.cur')
Set-ItemProperty -Path $key -Name 'SizeNS' -Value (Join-Path $PSScriptRoot 'SizeNS.cur')
Set-ItemProperty -Path $key -Name 'SizeWE' -Value (Join-Path $PSScriptRoot 'SizeWE.cur')
Set-ItemProperty -Path $key -Name 'SizeNWSE' -Value (Join-Path $PSScriptRoot 'SizeNWSE.cur')
Set-ItemProperty -Path $key -Name 'SizeNESW' -Value (Join-Path $PSScriptRoot 'SizeNESW.cur')
Set-ItemProperty -Path $key -Name 'SizeAll' -Value (Join-Path $PSScriptRoot 'SizeAll.cur')
Set-ItemProperty -Path $key -Name 'UpArrow' -Value (Join-Path $PSScriptRoot 'UpArrow.cur')
Set-ItemProperty -Path $key -Name 'Hand' -Value (Join-Path $PSScriptRoot 'Hand.cur')

if (-not ('CursorReload' -as [type])) {
  Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class CursorReload {
  [DllImport("user32.dll", EntryPoint="SystemParametersInfoW", SetLastError=true)]
  public static extern bool Apply(uint action, uint parameter, IntPtr data, uint flags);
}
'@
}
if (-not [CursorReload]::Apply(0x57, 0, [IntPtr]::Zero, 2)) { throw 'Cursor refresh failed.' }
Write-Host 'Cursor theme installed.'
