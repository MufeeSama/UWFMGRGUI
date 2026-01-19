unit uFilterFrame;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  uUWFMgr, uCmdHelper, uConfigParser;

type
  TFilterFrame = class(TFrame)
    pnlControls: TPanel;
    pnlStatus: TPanel;
    pnlCurrent: TPanel;
    pnlNext: TPanel;
    lblCurrent: TLabel;
    lblNext: TLabel;
    reCurrent: TRichEdit;
    reNext: TRichEdit;
    btnEnable: TButton;
    btnDisable: TButton;
    btnEnableHORM: TButton;
    btnDisableHORM: TButton;
    btnReset: TButton;
    procedure btnEnableClick(Sender: TObject);
    procedure btnDisableClick(Sender: TObject);
    procedure btnEnableHORMClick(Sender: TObject);
    procedure btnDisableHORMClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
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

procedure TFilterFrame.SetOnCommandExecuted(AEvent: TOnCommandExecuted);
begin
  FUWFMgr.OnCommandExecuted := AEvent;
end;

constructor TFilterFrame.Create(AOwner: TComponent);
begin
  inherited;
  FUWFMgr := TUWFMgr.Create;
end;

destructor TFilterFrame.Destroy;
begin
  FUWFMgr.Free;
  inherited;
end;

function TFilterFrame.ConfirmCommand(const Cmd: string): Boolean;
var
  Doc: TCmdDoc;
begin
  Doc := TCmdHelper.GetCmdDoc(Cmd);
  Result := MessageDlg(TCmdHelper.FormatDocForDisplay(Doc) + sLineBreak + sLineBreak + 'ÊÇ·ñ¼ÌÐøÖ´ÐÐ?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes;
end;

procedure TFilterFrame.Init;
begin
  RefreshConfig;
end;

procedure TFilterFrame.RefreshConfig;
var
  Output: string;
  Current, Next: string;
begin
  if FUWFMgr.GetConfig(Output) then
  begin
    TConfigParser.SplitOutput(Output, Current, Next);
    reCurrent.Lines.Text := Current;
    reNext.Lines.Text := Next;
    
    TConfigParser.HighlightText(reCurrent);
    TConfigParser.HighlightText(reNext);
  end;
end;

procedure TFilterFrame.btnEnableClick(Sender: TObject);
begin
  if ConfirmCommand('filter enable') then
  begin
    FUWFMgr.FilterEnable;
    RefreshConfig;
  end;
end;

procedure TFilterFrame.btnDisableClick(Sender: TObject);
begin
  if ConfirmCommand('filter disable') then
  begin
    FUWFMgr.FilterDisable;
    RefreshConfig;
  end;
end;

procedure TFilterFrame.btnEnableHORMClick(Sender: TObject);
begin
  if ConfirmCommand('filter enable-HORM') then
  begin
    FUWFMgr.FilterEnableHORM;
    RefreshConfig;
  end;
end;

procedure TFilterFrame.btnDisableHORMClick(Sender: TObject);
begin
  if ConfirmCommand('filter disable-HORM') then
  begin
    FUWFMgr.FilterDisableHORM;
    RefreshConfig;
  end;
end;

procedure TFilterFrame.btnResetClick(Sender: TObject);
begin
  if ConfirmCommand('filter reset-settings') then
  begin
    FUWFMgr.FilterResetSettings;
    RefreshConfig;
  end;
end;

end.
