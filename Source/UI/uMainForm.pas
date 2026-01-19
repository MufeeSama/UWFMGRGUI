unit uMainForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, System.UITypes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Menus, uUWFMgr, uLogger,
  uFilterFrame, uOverlayFrame, uVolumeFrame, uFileFrame, uRegistryFrame,
  uServicingFrame, uSystemConfigFrame;

type
  TMainForm = class(TForm)
    pnlNav: TPanel;
    pnlClient: TPanel;
    pnlLog: TPanel;
    memoLog: TMemo;
    btnFilter: TButton;
    btnOverlay: TButton;
    btnVolume: TButton;
    btnFile: TButton;
    btnRegistry: TButton;
    btnServicing: TButton;
    btnContextMenu: TButton;
    TrayIcon: TTrayIcon;
    PopupMenuTray: TPopupMenu;
    miShow: TMenuItem;
    N1: TMenuItem;
    miQuerySpace: TMenuItem;
    miQueryConsumption: TMenuItem;
    miCommitOverlay: TMenuItem;
    N2: TMenuItem;
    miExit: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure btnFilterClick(Sender: TObject);
    procedure btnOverlayClick(Sender: TObject);
    procedure btnVolumeClick(Sender: TObject);
    procedure btnFileClick(Sender: TObject);
    procedure btnRegistryClick(Sender: TObject);
    procedure btnServicingClick(Sender: TObject);
    procedure btnContextMenuClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure TrayIconDblClick(Sender: TObject);
    procedure miQuerySpaceClick(Sender: TObject);
    procedure miQueryConsumptionClick(Sender: TObject);
    procedure miCommitOverlayClick(Sender: TObject);
    procedure miExitClick(Sender: TObject);
  private
    { Private declarations }
    FUWFMgr: TUWFMgr;
    FFrames: array[0..6] of TFrame;
    procedure ShowFrame(Index: Integer);
    procedure OnCommandExecuted(Sender: TUWFMgr; const Cmd, Output: string; Success: Boolean);
    procedure OnLog(const LogLine: string);
    procedure WMSysCommand(var Msg: TWMSysCommand); message WM_SYSCOMMAND;
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

procedure TMainForm.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  FUWFMgr := TUWFMgr.Create;
  FUWFMgr.OnCommandExecuted := OnCommandExecuted;

  // Set up logging
  TLogger.Instance.OnLog := OnLog;

  // Initialize Frames
  FFrames[0] := TFilterFrame.Create(Self);
  TFilterFrame(FFrames[0]).SetOnCommandExecuted(OnCommandExecuted);

  FFrames[1] := TOverlayFrame.Create(Self);
  TOverlayFrame(FFrames[1]).SetOnCommandExecuted(OnCommandExecuted);

  FFrames[2] := TVolumeFrame.Create(Self);
  TVolumeFrame(FFrames[2]).SetOnCommandExecuted(OnCommandExecuted);

  FFrames[3] := TFileFrame.Create(Self);
  TFileFrame(FFrames[3]).SetOnCommandExecuted(OnCommandExecuted);

  FFrames[4] := TRegistryFrame.Create(Self);
  TRegistryFrame(FFrames[4]).SetOnCommandExecuted(OnCommandExecuted);

  FFrames[5] := TServicingFrame.Create(Self);
  TServicingFrame(FFrames[5]).SetOnCommandExecuted(OnCommandExecuted);

  FFrames[6] := TSystemConfigFrame.Create(Self);
  TSystemConfigFrame(FFrames[6]).SetOnCommandExecuted(OnCommandExecuted);

  for i := 0 to 6 do
  begin
    FFrames[i].Parent := pnlClient;
    FFrames[i].Align := alClient;
    FFrames[i].Visible := False;
  end;

  ShowFrame(0);
  TFilterFrame(FFrames[0]).Init;
end;

procedure TMainForm.OnCommandExecuted(Sender: TUWFMgr; const Cmd, Output: string; Success: Boolean);
var
  StatusMsg: string;
  NeedsReboot: Boolean;
begin
  if Success then
    StatusMsg := '成功'
  else
    StatusMsg := '失败';

  // Show Feedback Dialog
  ShowMessage(Format('命令执行状态: %s' + sLineBreak + '执行时间: %s' + sLineBreak + '----------------------------------------' + sLineBreak + '%s' + sLineBreak + '----------------------------------------' + sLineBreak + '%s', [StatusMsg, FormatDateTime('yyyy-MM-dd HH:mm:ss', Now), Cmd, Output]));

  // Reboot Detection
  NeedsReboot := Output.ToLower.Contains('restart') or Output.ToLower.Contains('reboot') or Output.Contains('重启') or Output.Contains('重新启动');

  if Success and NeedsReboot then
  begin
    if MessageDlg('检测到系统需要重启，是否立即重启？' + sLineBreak + '注意：立即重启可能导致未保存的数据丢失。', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      TLogger.Instance.Info('用户确认立即重启系统');
      // Execute shutdown command
      WinExec('shutdown /r /t 0', SW_HIDE);
    end
    else
    begin
      TLogger.Instance.Info('用户选择稍后重启');
    end;
  end;
end;

procedure TMainForm.OnLog(const LogLine: string);
begin
  TThread.Queue(nil,
    procedure
    begin
      memoLog.Lines.Add(LogLine);
    end);
end;

procedure TMainForm.ShowFrame(Index: Integer);
var
  i: Integer;
begin
  for i := 0 to 6 do
    FFrames[i].Visible := (i = Index);
end;

procedure TMainForm.btnFilterClick(Sender: TObject);
begin
  ShowFrame(0);
  TFilterFrame(FFrames[0]).Init;
end;

procedure TMainForm.btnOverlayClick(Sender: TObject);
begin
  ShowFrame(1);
  TOverlayFrame(FFrames[1]).Init;
end;

procedure TMainForm.btnVolumeClick(Sender: TObject);
begin
  ShowFrame(2);
  TVolumeFrame(FFrames[2]).Init;
end;

procedure TMainForm.btnFileClick(Sender: TObject);
begin
  ShowFrame(3);
  TFileFrame(FFrames[3]).Init;
end;

procedure TMainForm.btnRegistryClick(Sender: TObject);
begin
  ShowFrame(4);
  TRegistryFrame(FFrames[4]).Init;
end;

procedure TMainForm.btnServicingClick(Sender: TObject);
begin
  ShowFrame(5);
  TServicingFrame(FFrames[5]).Init;
end;

procedure TMainForm.btnContextMenuClick(Sender: TObject);
begin
  ShowFrame(6);
  TSystemConfigFrame(FFrames[6]).Init;
end;

procedure TMainForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := False;
end;

procedure TMainForm.WMSysCommand(var Msg: TWMSysCommand);
begin
  if Msg.CmdType = SC_CLOSE then
  begin
    Hide;
    TrayIcon.BalloonTitle := 'UWF配置工具';
    TrayIcon.BalloonHint := '程序已最小化到托盘';
    TrayIcon.BalloonFlags := bfInfo;
    TrayIcon.ShowBalloonHint;
  end
  else
    inherited;
end;

procedure TMainForm.TrayIconDblClick(Sender: TObject);
begin
  Show;
  WindowState := wsNormal;
  Application.BringToFront;
end;

procedure TMainForm.miExitClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TMainForm.miCommitOverlayClick(Sender: TObject);
begin
  if MessageDlg('确定要提交覆盖层更改吗？' + sLineBreak + '这将把当前覆盖层中的所有更改写入受保护的卷。', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    FUWFMgr.OverlayCommit;
  end;
end;

procedure TMainForm.miQuerySpaceClick(Sender: TObject);
var
  SpaceMB: Integer;
begin
  if FUWFMgr.OverlayGetAvailableSpace(SpaceMB) then
    ShowMessage(Format('当前可用空间: %d MB', [SpaceMB]))
  else
    ShowMessage('查询可用空间失败');
end;

procedure TMainForm.miQueryConsumptionClick(Sender: TObject);
var
  ConsumedMB: Integer;
begin
  if FUWFMgr.OverlayGetConsumption(ConsumedMB) then
    ShowMessage(Format('当前覆盖层消耗: %d MB', [ConsumedMB]))
  else
    ShowMessage('查询当前消耗失败');
end;

end.

