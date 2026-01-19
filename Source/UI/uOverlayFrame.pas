unit uOverlayFrame;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  uUWFMgr, uCmdHelper, uConfigParser;

type
  TOverlayFrame = class(TFrame)
    pnlControls: TPanel;
    pnlStatus: TPanel;
    pnlCurrent: TPanel;
    pnlNext: TPanel;
    lblCurrent: TLabel;
    lblNext: TLabel;
    reCurrent: TRichEdit;
    reNext: TRichEdit;
    lblSize: TLabel;
    edtSize: TEdit;
    btnSetSize: TButton;
    lblType: TLabel;
    cbType: TComboBox;
    btnSetType: TButton;
    lblWarning: TLabel;
    edtWarning: TEdit;
    btnSetWarning: TButton;
    lblCritical: TLabel;
    edtCritical: TEdit;
    btnSetCritical: TButton;
    btnSetPassthrough: TButton;
    btnSetPersistent: TButton;
    btnSetRomMode: TButton;
    btnResetPersistentState: TButton;
    btnCommit: TButton;
    btnGetConfig: TButton;
    btnGetAvailableSpace: TButton;
    btnGetConsumption: TButton;
    procedure btnSetSizeClick(Sender: TObject);
    procedure btnSetTypeClick(Sender: TObject);
    procedure btnSetWarningClick(Sender: TObject);
    procedure btnSetCriticalClick(Sender: TObject);
    procedure btnSetPassthroughClick(Sender: TObject);
    procedure btnSetPersistentClick(Sender: TObject);
    procedure btnSetRomModeClick(Sender: TObject);
    procedure btnResetPersistentStateClick(Sender: TObject);
    procedure btnCommitClick(Sender: TObject);
    procedure btnGetConfigClick(Sender: TObject);
    procedure btnGetAvailableSpaceClick(Sender: TObject);
    procedure btnGetConsumptionClick(Sender: TObject);
  private
    FUWFMgr: TUWFMgr;
    function ConfirmCommand(const Cmd: string): Boolean;
    procedure RefreshConfig;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetOnCommandExecuted(AEvent: TOnCommandExecuted);
    procedure Init;
  end;

implementation

{$R *.dfm}

procedure TOverlayFrame.SetOnCommandExecuted(AEvent: TOnCommandExecuted);
begin
  FUWFMgr.OnCommandExecuted := AEvent;
end;

constructor TOverlayFrame.Create(AOwner: TComponent);
begin
  inherited;
  FUWFMgr := TUWFMgr.Create;
end;

destructor TOverlayFrame.Destroy;
begin
  FUWFMgr.Free;
  inherited;
end;

function TOverlayFrame.ConfirmCommand(const Cmd: string): Boolean;
var
  Doc: TCmdDoc;
begin
  Doc := TCmdHelper.GetCmdDoc(Cmd);
  Result := MessageDlg(TCmdHelper.FormatDocForDisplay(Doc) + sLineBreak + sLineBreak + '是否继续执行?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes;
end;

procedure TOverlayFrame.Init;
begin
  RefreshConfig;
end;

procedure TOverlayFrame.RefreshConfig;
var
  Output: string;
  Current, Next: string;
begin
  if FUWFMgr.OverlayGetConfig(Output) then
  begin
    TConfigParser.SplitOutput(Output, Current, Next);
    reCurrent.Lines.Text := Current;
    reNext.Lines.Text := Next;
    
    TConfigParser.HighlightText(reCurrent);
    TConfigParser.HighlightText(reNext);
  end;
end;

procedure TOverlayFrame.btnSetSizeClick(Sender: TObject);
begin
  if ConfirmCommand('overlay set-size') then
  begin
    FUWFMgr.OverlaySetSize(StrToIntDef(edtSize.Text, 1024));
    RefreshConfig;
  end;
end;

procedure TOverlayFrame.btnSetTypeClick(Sender: TObject);
begin
  if ConfirmCommand('overlay set-type') then
  begin
    FUWFMgr.OverlaySetType(cbType.ItemIndex = 1); // 0=RAM, 1=Disk
    RefreshConfig;
  end;
end;

procedure TOverlayFrame.btnSetWarningClick(Sender: TObject);
begin
  if ConfirmCommand('overlay set-warningthreshold') then
  begin
    FUWFMgr.OverlaySetWarningThreshold(StrToIntDef(edtWarning.Text, 512));
    RefreshConfig;
  end;
end;

procedure TOverlayFrame.btnSetCriticalClick(Sender: TObject);
begin
  if ConfirmCommand('overlay set-criticalthreshold') then
  begin
    FUWFMgr.OverlaySetCriticalThreshold(StrToIntDef(edtCritical.Text, 1024));
    RefreshConfig;
  end;
end;

procedure TOverlayFrame.btnSetPassthroughClick(Sender: TObject);
begin
  case MessageDlg('功能描述：设置可用空间直通功能。当启用时，系统在磁盘空间不足的情况下可以直接向受保护卷写入数据，绕过覆盖层限制。' + sLineBreak +
       '功能详解：可用空间直通功能是一种容错机制，当覆盖层接近满载或系统检测到磁盘空间不足时，启用此功能可以让系统直接向受保护卷写入关键数据，避免应用程序崩溃或系统不稳定。但是，启用此功能会降低系统保护级别，因为部分写入数据将绕过 UWF 直接写入磁盘。' + sLineBreak + sLineBreak +
       '设置可用空间直通 (Passthrough):' + sLineBreak + 'Yes = 启用 (On)' + sLineBreak + 'No = 禁用 (Off)', 
       mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
    mrYes: 
      if ConfirmCommand('overlay set-passthrough on') then
      begin
        FUWFMgr.OverlaySetPassthrough(True);
        RefreshConfig;
      end;
    mrNo:
      if ConfirmCommand('overlay set-passthrough off') then
      begin
        FUWFMgr.OverlaySetPassthrough(False);
        RefreshConfig;
      end;
  end;
end;

procedure TOverlayFrame.btnSetPersistentClick(Sender: TObject);
begin
  case MessageDlg('功能描述：将覆盖设置为持久覆盖（Persistent Overlay）。持久覆盖允许覆盖层中的数据在系统重启后保留，而不是被重置。' + sLineBreak +
       '功能详解：当启用持久覆盖时，覆盖层中的数据在重启后不会丢失。这要求覆盖类型必须设置为 Disk。此功能对于需要在保护模式下保留特定状态或数据的场景非常有用，但需要注意管理覆盖层空间，以免其无限增长。' + sLineBreak + sLineBreak +
       '设置持久覆盖 (Persistent Overlay):' + sLineBreak + 'Yes = 启用 (On)' + sLineBreak + 'No = 禁用 (Off)', 
       mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
    mrYes: 
      if ConfirmCommand('overlay set-persistent on') then
      begin
        FUWFMgr.OverlaySetPersistent(True);
        RefreshConfig;
      end;
    mrNo:
      if ConfirmCommand('overlay set-persistent off') then
      begin
        FUWFMgr.OverlaySetPersistent(False);
        RefreshConfig;
      end;
  end;
end;

procedure TOverlayFrame.btnSetRomModeClick(Sender: TObject);
begin
  case MessageDlg('功能描述：启用或禁用只读媒体模式（ROM Mode）。' + sLineBreak +
       '功能详解：只读媒体模式允许 UWF 保护位于只读媒体（如闪存、SD卡）上的卷。在此模式下，所有写入操作都会重定向到覆盖层，且不会尝试写回物理介质，这有助于延长闪存设备的寿命。' + sLineBreak + sLineBreak +
       '设置只读媒体模式 (ROM Mode):' + sLineBreak + 'Yes = 启用 (On)' + sLineBreak + 'No = 禁用 (Off)', 
       mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
    mrYes: 
      if ConfirmCommand('overlay set-rom-mode on') then
      begin
        FUWFMgr.OverlaySetRomMode(True);
        RefreshConfig;
      end;
    mrNo:
      if ConfirmCommand('overlay set-rom-mode off') then
      begin
        FUWFMgr.OverlaySetRomMode(False);
        RefreshConfig;
      end;
  end;
end;

procedure TOverlayFrame.btnResetPersistentStateClick(Sender: TObject);
begin
  case MessageDlg('功能描述：设置在下次启动时如何处理持久覆盖。持久覆盖允许在系统重启后保留部分写入数据。' + sLineBreak +
       '功能详解：持久覆盖功能允许在系统重启后保留特定的写入数据，这对于需要在重启后保存某些配置或数据的场景很有用。none 选项将在下次启动时清除所有持久覆盖数据，rollback 选项将尝试恢复到上次正常状态。' + sLineBreak + sLineBreak +
       '重置持久状态 (Reset Persistent State):' + sLineBreak + 'Yes = 仅重置 (None)' + sLineBreak + 'No = 回滚 (Rollback)', 
       mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
    mrYes: 
      if ConfirmCommand('overlay reset-persistentstate none') then
      begin
        FUWFMgr.OverlayResetPersistentState(False);
        RefreshConfig;
      end;
    mrNo:
      if ConfirmCommand('overlay reset-persistentstate rollback') then
      begin
        FUWFMgr.OverlayResetPersistentState(True);
        RefreshConfig;
      end;
  end;
end;

procedure TOverlayFrame.btnCommitClick(Sender: TObject);
begin
  if ConfirmCommand('overlay commit') then
  begin
    FUWFMgr.OverlayCommit;
    RefreshConfig;
  end;
end;

procedure TOverlayFrame.btnGetConfigClick(Sender: TObject);
begin
  RefreshConfig;
end;

procedure TOverlayFrame.btnGetAvailableSpaceClick(Sender: TObject);
var
  SpaceMB: Integer;
begin
  if FUWFMgr.OverlayGetAvailableSpace(SpaceMB) then
    ShowMessage(Format('当前可用空间: %d MB', [SpaceMB]))
  else
    ShowMessage('查询可用空间失败');
end;

procedure TOverlayFrame.btnGetConsumptionClick(Sender: TObject);
var
  ConsumedMB: Integer;
begin
  if FUWFMgr.OverlayGetConsumption(ConsumedMB) then
    ShowMessage(Format('当前覆盖层消耗: %d MB', [ConsumedMB]))
  else
    ShowMessage('查询当前消耗失败');
end;

end.
