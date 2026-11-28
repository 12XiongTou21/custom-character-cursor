$ErrorActionPreference = 'Stop'
$key = 'HKCU:\Control Panel\Cursors'
@('Arrow', 'Help', 'AppStarting', 'Wait', 'Crosshair', 'IBeam', 'NWPen', 'No', 'SizeNS', 'SizeWE', 'SizeNWSE', 'SizeNESW', 'SizeAll', 'UpArrow', 'Hand') | ForEach-Object { Remove-ItemProperty -Path $key -Name $_ -ErrorAction SilentlyContinue }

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
Write-Host 'Default cursor values restored.'
