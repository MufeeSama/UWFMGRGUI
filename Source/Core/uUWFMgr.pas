unit uUWFMgr;

interface

uses
  System.SysUtils, System.Classes, System.StrUtils, Winapi.Windows,
  System.RegularExpressions, uLogger;

type
  TUWFMgr = class;

  TOnCommandExecuted = procedure(Sender: TUWFMgr; const Cmd, Output: string; Success: Boolean) of object;

  TUWFMgr = class
  private
    FOnCommandExecuted: TOnCommandExecuted;
  public
    property OnCommandExecuted: TOnCommandExecuted read FOnCommandExecuted write FOnCommandExecuted;

    // Filter
    function FilterEnable: Boolean;
    function FilterDisable: Boolean;
    function FilterEnableHORM: Boolean;
    function FilterDisableHORM: Boolean;
    function FilterResetSettings: Boolean;

    // Overlay
    function OverlaySetSize(SizeMB: Integer): Boolean;
    function OverlaySetType(IsDisk: Boolean): Boolean;
    function OverlaySetPassthrough(Enabled: Boolean): Boolean;
    function OverlaySetPersistent(Enabled: Boolean): Boolean;
    function OverlaySetRomMode(Enabled: Boolean): Boolean;
    function OverlayResetPersistentState(Rollback: Boolean): Boolean;
    function OverlaySetWarningThreshold(SizeMB: Integer): Boolean;
    function OverlaySetCriticalThreshold(SizeMB: Integer): Boolean;
    function OverlayCommit: Boolean;
    function OverlayGetConfig(out Output: string): Boolean;
    function OverlayGetAvailableSpace(out SpaceMB: Integer): Boolean;
    function OverlayGetConsumption(out ConsumedMB: Integer): Boolean;

    // Volume
    function VolumeProtect(const VolumeName: string): Boolean;
    function VolumeUnprotect(const VolumeName: string): Boolean;
    function VolumeCreateSwapfile(const VolumeName: string): Boolean;
    function VolumeGetConfig(const VolumeName: string; out Output: string): Boolean;

    // File
    function FileAddExclusion(const Path: string): Boolean;
    function FileRemoveExclusion(const Path: string): Boolean;
    function FileGetExclusions(const VolumeName: string; out Output: string): Boolean;
    function FileCommit(const Path: string): Boolean;
    function FileCommitDelete(const Path: string): Boolean;

    // Registry
    function RegistryAddExclusion(const Key: string): Boolean;
    function RegistryRemoveExclusion(const Key: string): Boolean;
    function RegistryGetExclusions(out Output: string): Boolean;
    function RegistryCommit(const Key, Value: string): Boolean;
    function RegistryCommitDelete(const Key, Value: string): Boolean;

    // Servicing
    function ServicingEnable: Boolean;
    function ServicingDisable: Boolean;
    function ServicingUpdateWindows: Boolean;
    function ServicingGetConfig(out Output: string): Boolean;

    // Global
    function GetConfig(out Output: string): Boolean;
    function ExecuteCmd(const Args: string; out Output: string): Boolean;
  end;

implementation

{ TUWFMgr }

function TUWFMgr.ExecuteCmd(const Args: string; out Output: string): Boolean;
var
  SA: TSecurityAttributes;
  SI: TStartupInfo;
  PI: TProcessInformation;
  StdOutPipeRead, StdOutPipeWrite: THandle;
  Buffer: array[0..4095] of Byte;
  BytesRead: DWORD;
  CmdLine: string;
  Handle: Boolean;
  UWFPath: string;
  Stream: TMemoryStream;
  StringList: TStringList;
begin
  Output := '';

  // Try to locate uwfmgr.exe
  if FileExists('C:\Windows\SysNative\uwfmgr.exe') then
    UWFPath := 'C:\Windows\SysNative\uwfmgr.exe'
  else if FileExists('C:\Windows\System32\uwfmgr.exe') then
    UWFPath := 'C:\Windows\System32\uwfmgr.exe'
  else
    UWFPath := 'uwfmgr.exe'; // Hope it's in PATH

  TLogger.Instance.Command(UWFPath + ' ' + Args);

  SA.nLength := SizeOf(SA);
  SA.bInheritHandle := True;
  SA.lpSecurityDescriptor := nil;

  if not CreatePipe(StdOutPipeRead, StdOutPipeWrite, @SA, 0) then
  begin
    Output := 'CreatePipe failed: ' + SysErrorMessage(GetLastError);
    TLogger.Instance.Error('Command Failed: ' + Output);
    Exit(False);
  end;

  Stream := TMemoryStream.Create;
  try
    FillChar(SI, SizeOf(SI), 0);
    SI.cb := SizeOf(SI);
    SI.dwFlags := STARTF_USESHOWWINDOW or STARTF_USESTDHANDLES;
    SI.wShowWindow := SW_HIDE;
    SI.hStdInput := GetStdHandle(STD_INPUT_HANDLE); // No input needed
    SI.hStdOutput := StdOutPipeWrite;
    SI.hStdError := StdOutPipeWrite; // Combine StdErr with StdOut

    CmdLine := UWFPath + ' ' + Args;
    UniqueString(CmdLine);

    Handle := CreateProcess(nil, PChar(CmdLine), nil, nil, True, 0, nil, nil, SI, PI);

    CloseHandle(StdOutPipeWrite); // Close write end in this process

    if Handle then
    try
      while ReadFile(StdOutPipeRead, Buffer, SizeOf(Buffer), BytesRead, nil) do
      begin
        if BytesRead > 0 then
          Stream.Write(Buffer, BytesRead);
      end;
      WaitForSingleObject(PI.hProcess, INFINITE);
      GetExitCodeProcess(PI.hProcess, BytesRead);
      Result := (BytesRead = 0);
    finally
      CloseHandle(PI.hThread);
      CloseHandle(PI.hProcess);
    end
    else
    begin
      Result := False;
      Output := 'Failed to execute command: ' + SysErrorMessage(GetLastError);
    end;

    if Stream.Size > 0 then
    begin
      Stream.Position := 0;
      StringList := TStringList.Create;
      try
        // Try Unicode (UTF-16 LE) as uwfmgr usually outputs this
        try
          Stream.Position := 0;
          StringList.LoadFromStream(Stream, TEncoding.Unicode);
          Output := StringList.Text;
          Output := TRegEx.Replace(Output, '^\s*$' + sLineBreak, '', [roMultiLine]);
        except
          // Fallback to Default
          Stream.Position := 0;
          StringList.LoadFromStream(Stream, TEncoding.Default);
          Output := StringList.Text;
        end;
      finally
        StringList.Free;
      end;
    end;

  finally
    CloseHandle(StdOutPipeRead);
    Stream.Free;
  end;

  if Result then
    TLogger.Instance.Info('Command Success')
  else
    TLogger.Instance.Error('Command Failed: ' + Output);

  if Assigned(FOnCommandExecuted) and (not ContainsText(Args, 'get-')) then
    FOnCommandExecuted(Self, UWFPath + ' ' + Args, Output, Result);
end;

function TUWFMgr.FilterDisable: Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('filter disable', Output);
end;

function TUWFMgr.FilterDisableHORM: Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('filter disable-HORM', Output);
end;

function TUWFMgr.FilterEnable: Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('filter enable', Output);
end;

function TUWFMgr.FilterEnableHORM: Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('filter enable-HORM', Output);
end;

function TUWFMgr.FilterResetSettings: Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('filter reset-settings', Output);
end;

function TUWFMgr.GetConfig(out Output: string): Boolean;
begin
  Result := ExecuteCmd('get-config', Output);
end;

function TUWFMgr.OverlayCommit: Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('overlay commit', Output);
end;

function TUWFMgr.OverlayGetAvailableSpace(out SpaceMB: Integer): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('overlay get-availablespace', Output);
  if Result then
    SpaceMB := StrToIntDef(Trim(Output), -1);
end;

function TUWFMgr.OverlayGetConfig(out Output: string): Boolean;
begin
  Result := ExecuteCmd('overlay get-config', Output);
end;

function TUWFMgr.OverlayGetConsumption(out ConsumedMB: Integer): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('overlay get-consumption', Output);
  if Result then
    ConsumedMB := StrToIntDef(Trim(Output), -1);
end;

function TUWFMgr.OverlayResetPersistentState(Rollback: Boolean): Boolean;
var
  Param: string;
  Output: string;
begin
  if Rollback then
    Param := 'rollback'
  else
    Param := 'none';
  Result := ExecuteCmd('overlay reset-persistentstate ' + Param, Output);
end;

function TUWFMgr.OverlaySetCriticalThreshold(SizeMB: Integer): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('overlay set-criticalthreshold ' + IntToStr(SizeMB), Output);
end;

function TUWFMgr.OverlaySetPassthrough(Enabled: Boolean): Boolean;
var
  Param: string;
  Output: string;
begin
  if Enabled then
    Param := 'on'
  else
    Param := 'off';
  Result := ExecuteCmd('overlay set-passthrough ' + Param, Output);
end;

function TUWFMgr.OverlaySetPersistent(Enabled: Boolean): Boolean;
var
  Param: string;
  Output: string;
begin
  if Enabled then
    Param := 'on'
  else
    Param := 'off';
  Result := ExecuteCmd('overlay set-persistent ' + Param, Output);
end;

function TUWFMgr.OverlaySetRomMode(Enabled: Boolean): Boolean;
var
  Param: string;
  Output: string;
begin
  if Enabled then
    Param := 'on'
  else
    Param := 'off';
  Result := ExecuteCmd('overlay set-rom-mode ' + Param, Output);
end;

function TUWFMgr.OverlaySetSize(SizeMB: Integer): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('overlay set-size ' + IntToStr(SizeMB), Output);
end;

function TUWFMgr.OverlaySetType(IsDisk: Boolean): Boolean;
var
  Param: string;
  Output: string;
begin
  if IsDisk then
    Param := 'Disk'
  else
    Param := 'RAM';
  Result := ExecuteCmd('overlay set-type ' + Param, Output);
end;

function TUWFMgr.OverlaySetWarningThreshold(SizeMB: Integer): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('overlay set-warningthreshold ' + IntToStr(SizeMB), Output);
end;

function TUWFMgr.FileAddExclusion(const Path: string): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('file add-exclusion "' + Path + '"', Output);
end;

function TUWFMgr.FileCommit(const Path: string): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('file commit "' + Path + '"', Output);
end;

function TUWFMgr.FileCommitDelete(const Path: string): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('file commit-delete "' + Path + '"', Output);
end;

function TUWFMgr.FileGetExclusions(const VolumeName: string; out Output: string): Boolean;
var
  Arg: string;
begin
  if VolumeName = '' then
    Arg := 'all'
  else
    Arg := VolumeName;
  Result := ExecuteCmd('file get-exclusions ' + Arg, Output);
end;

function TUWFMgr.FileRemoveExclusion(const Path: string): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('file remove-exclusion "' + Path + '"', Output);
end;

function TUWFMgr.RegistryAddExclusion(const Key: string): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('registry add-exclusion "' + Key + '"', Output);
end;

function TUWFMgr.RegistryCommit(const Key, Value: string): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('registry commit "' + Key + '" "' + Value + '"', Output);
end;

function TUWFMgr.RegistryCommitDelete(const Key, Value: string): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('registry commit-delete "' + Key + '" "' + Value + '"', Output);
end;

function TUWFMgr.RegistryGetExclusions(out Output: string): Boolean;
begin
  Result := ExecuteCmd('registry get-exclusions', Output);
end;

function TUWFMgr.RegistryRemoveExclusion(const Key: string): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('registry remove-exclusion "' + Key + '"', Output);
end;

function TUWFMgr.ServicingDisable: Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('servicing disable', Output);
end;

function TUWFMgr.ServicingEnable: Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('servicing enable', Output);
end;

function TUWFMgr.ServicingGetConfig(out Output: string): Boolean;
begin
  Result := ExecuteCmd('servicing get-config', Output);
end;

function TUWFMgr.ServicingUpdateWindows: Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('servicing update-windows', Output);
end;

function TUWFMgr.VolumeCreateSwapfile(const VolumeName: string): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('volume create-swapfile ' + VolumeName, Output);
end;

function TUWFMgr.VolumeGetConfig(const VolumeName: string; out Output: string): Boolean;
var
  Arg: string;
begin
  if VolumeName = '' then
    Arg := 'all'
  else
    Arg := VolumeName;
  Result := ExecuteCmd('volume get-config ' + Arg, Output);
end;

function TUWFMgr.VolumeProtect(const VolumeName: string): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('volume protect ' + VolumeName, Output);
end;

function TUWFMgr.VolumeUnprotect(const VolumeName: string): Boolean;
var
  Output: string;
begin
  Result := ExecuteCmd('volume unprotect ' + VolumeName, Output);
end;

end.

