unit uLogger;

interface

uses
  System.SysUtils, System.Classes, System.IOUtils, System.SyncObjs;

type
  TLogLevel = (llInfo, llError, llCommand);
  
  TLogEvent = procedure(const LogLine: string) of object;

  TLogger = class
  private
    FLogFile: string;
    FSessionID: string;
    FOnLog: TLogEvent;
    constructor Create;
  private
    class var FInstance: TLogger;
    class var FLock: TCriticalSection;
  public
    class constructor CreateClass;
    class destructor DestroyClass;
    class function Instance: TLogger;
    
    property OnLog: TLogEvent read FOnLog write FOnLog;

    procedure Log(Level: TLogLevel; const Msg: string);
    procedure Info(const Msg: string);
    procedure Error(const Msg: string);
    procedure Command(const Msg: string);
  end;

implementation

{ TLogger }

class constructor TLogger.CreateClass;
begin
  FLock := TCriticalSection.Create;
end;

class destructor TLogger.DestroyClass;
begin
  FLock.Free;
  FInstance.Free;
end;

constructor TLogger.Create;
var
  LogDir: string;
begin
  LogDir := TPath.Combine(ExtractFilePath(ParamStr(0)), 'Logs');
  if not TDirectory.Exists(LogDir) then
    TDirectory.CreateDirectory(LogDir);
  
  FLogFile := TPath.Combine(LogDir, Format('UWFMgr_%s.log', [FormatDateTime('yyyyMMdd', Now)]));
  FSessionID := TGUID.NewGuid.ToString.Replace('{', '').Replace('}', '');
end;

class function TLogger.Instance: TLogger;
begin
  if FInstance = nil then
  begin
    FLock.Enter;
    try
      if FInstance = nil then
        FInstance := TLogger.Create;
    finally
      FLock.Leave;
    end;
  end;
  Result := FInstance;
end;

procedure TLogger.Log(Level: TLogLevel; const Msg: string);
var
  LevelStr: string;
  LogLine: string;
begin
  case Level of
    llInfo: LevelStr := '[INFO]';
    llError: LevelStr := '[ERROR]';
    llCommand: LevelStr := '[CMD]';
  end;
  
  LogLine := Format('%s [%s] %s %s', [FormatDateTime('yyyy-MM-dd HH:mm:ss.zzz', Now), FSessionID, LevelStr, Msg]);
  
  FLock.Enter;
  try
    TFile.AppendAllText(FLogFile, LogLine + sLineBreak);
  finally
    FLock.Leave;
  end;
  
  if Assigned(FOnLog) then
    FOnLog(LogLine);
end;

procedure TLogger.Info(const Msg: string);
begin
  Log(llInfo, Msg);
end;

procedure TLogger.Error(const Msg: string);
begin
  Log(llError, Msg);
end;

procedure TLogger.Command(const Msg: string);
begin
  Log(llCommand, Msg);
end;

end.
