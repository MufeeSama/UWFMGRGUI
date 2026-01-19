unit uBatchEngine;

interface

uses
  System.Classes, System.SysUtils, uUWFMgr, uLogger;

type
  TBatchProgressEvent = procedure(Sender: TObject; Current, Total: Integer; const CurrentCmd: string) of object;
  TBatchCommandFinishEvent = procedure(Sender: TObject; const Cmd, Output: string; Success: Boolean; var Stop: Boolean) of object;

  TBatchEngine = class
  private
    FUWFMgr: TUWFMgr;
    FOnProgress: TBatchProgressEvent;
    FOnCommandFinish: TBatchCommandFinishEvent;
  public
    constructor Create;
    destructor Destroy; override;
    procedure ExecuteBatch(Commands: TStrings; StopOnError: Boolean = True);
    
    property OnProgress: TBatchProgressEvent read FOnProgress write FOnProgress;
    property OnCommandFinish: TBatchCommandFinishEvent read FOnCommandFinish write FOnCommandFinish;
  end;

implementation

{ TBatchEngine }

constructor TBatchEngine.Create;
begin
  FUWFMgr := TUWFMgr.Create;
end;

destructor TBatchEngine.Destroy;
begin
  FUWFMgr.Free;
  inherited;
end;

procedure TBatchEngine.ExecuteBatch(Commands: TStrings; StopOnError: Boolean);
var
  i: Integer;
  Cmd: string;
  Output: string;
  Success: Boolean;
  Stop: Boolean;
begin
  Stop := False;
  for i := 0 to Commands.Count - 1 do
  begin
    Cmd := Trim(Commands[i]);
    if (Cmd = '') or (Cmd.StartsWith(';')) or (Cmd.StartsWith('#')) then
      Continue;

    if Assigned(FOnProgress) then
      FOnProgress(Self, i + 1, Commands.Count, Cmd);

    // Remove 'uwfmgr.exe ' or 'uwfmgr ' if present
    if Cmd.ToLower.StartsWith('uwfmgr.exe ') then
      Cmd := Copy(Cmd, 12, Length(Cmd))
    else if Cmd.ToLower.StartsWith('uwfmgr ') then
      Cmd := Copy(Cmd, 8, Length(Cmd));

    Success := FUWFMgr.ExecuteCmd(Cmd, Output);

    if Assigned(FOnCommandFinish) then
      FOnCommandFinish(Self, Cmd, Output, Success, Stop);

    if Stop then Break;
    if not Success and StopOnError then Break;
  end;
end;

end.
