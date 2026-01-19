unit uContextMenuMgr;

interface

uses
  System.SysUtils, System.Classes, System.Win.Registry, Winapi.Windows;

type
  TTargetType = (ttFile, ttFolder, ttDrive);

  TContextMenuMgr = class
  private
    class function GetRootKey(Target: TTargetType): string;
    class function GetUwfmgrPath: string;
  public
    class procedure RegisterCommand(Target: TTargetType; const CmdName, MenuText, UwfmgrArgs: string);
    class procedure UnregisterCommand(Target: TTargetType; const CmdName: string);
    class function IsRegistered(Target: TTargetType; const CmdName: string): Boolean;
  end;

implementation

{ TContextMenuMgr }

class function TContextMenuMgr.GetRootKey(Target: TTargetType): string;
begin
  case Target of
    ttFile:
      Result := '*\shell';
    ttFolder:
      Result := 'Directory\shell';
    ttDrive:
      Result := 'Drive\shell';
  else
    Result := '';
  end;
end;

class function TContextMenuMgr.GetUwfmgrPath: string;
begin
  // Assume uwfmgr.exe is in System32/SysNative.
  // The PowerShell command will handle path resolution or use absolute path if we want to be safe.
  // Using just 'uwfmgr.exe' relies on PATH.
  // Let's use 'uwfmgr.exe' for simplicity as it should be in PATH.
  Result := 'uwfmgr.exe';
end;

class procedure TContextMenuMgr.RegisterCommand(Target: TTargetType; const CmdName, MenuText, UwfmgrArgs: string);
var
  Reg: TRegistry;
  KeyPath: string;
  Command: string;
  Args: string;
begin
  Reg := TRegistry.Create(KEY_WRITE);
  try
    Reg.RootKey := HKEY_CLASSES_ROOT;
    KeyPath := GetRootKey(Target) + '\' + CmdName;

    if Reg.OpenKey(KeyPath, True) then
    begin
      // Set Menu Text
      Reg.WriteString('', MenuText);
      // Set Shield Icon
      Reg.WriteString('HasLUAShield', '');
      // Set Icon to uwfmgr.exe itself (or shell32/imageres)
//      Reg.WriteString('Icon', 'imageres.dll,-102');
//      Reg.WriteString('Icon', Format('%s,-1', [ParamStr(0)]));
      // Let's use imageres.dll,-102 which is a shield-like icon or generic settings
      // Or just rely on HasLUAShield which usually adds a shield overlay on Vista+

      Reg.CloseKey;
    end;

    // Set Command
    if Reg.OpenKey(KeyPath + '\command', True) then
    begin
      Args := Format('''-NoExit'', ''-Command'', ''& { $t=''''%%1''''; $t=$t.TrimEnd(''''\''''); Write-Host ''''Target: $t''''; & ''''%s'''' %s $t }''', 
        [GetUwfmgrPath, UwfmgrArgs]);
        
      Command := Format('powershell.exe -WindowStyle Hidden -Command "Start-Process ''powershell.exe'' -ArgumentList %s -Verb RunAs"', [Args]);

      Reg.WriteString('', Command);
      Reg.CloseKey;
    end;
  finally
    Reg.Free;
  end;
end;

class procedure TContextMenuMgr.UnregisterCommand(Target: TTargetType; const CmdName: string);
var
  Reg: TRegistry;
  KeyPath: string;
begin
  Reg := TRegistry.Create;
  try
    Reg.RootKey := HKEY_CLASSES_ROOT;
    KeyPath := GetRootKey(Target) + '\' + CmdName;

    if Reg.KeyExists(KeyPath) then
    begin
      Reg.DeleteKey(KeyPath);
    end;
  finally
    Reg.Free;
  end;
end;

class function TContextMenuMgr.IsRegistered(Target: TTargetType; const CmdName: string): Boolean;
var
  Reg: TRegistry;
  KeyPath: string;
begin
  Reg := TRegistry.Create(KEY_READ);
  try
    Reg.RootKey := HKEY_CLASSES_ROOT;
    KeyPath := GetRootKey(Target) + '\' + CmdName;
    Result := Reg.KeyExists(KeyPath);
  finally
    Reg.Free;
  end;
end;

end.

