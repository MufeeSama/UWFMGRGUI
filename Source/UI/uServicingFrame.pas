unit uServicingFrame;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  uUWFMgr, uCmdHelper, uConfigParser;

type
  TServicingFrame = class(TFrame)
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
    btnUpdate: TButton;
    btnGetConfig: TButton;
    procedure btnEnableClick(Sender: TObject);
    procedure btnDisableClick(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
    procedure btnGetConfigClick(Sender: TObject);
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

procedure TServicingFrame.SetOnCommandExecuted(AEvent: TOnCommandExecuted);
begin
  FUWFMgr.OnCommandExecuted := AEvent;
end;

constructor TServicingFrame.Create(AOwner: TComponent);
begin
  inherited;
  FUWFMgr := TUWFMgr.Create;
end;

destructor TServicingFrame.Destroy;
begin
  FUWFMgr.Free;
  inherited;
end;

function TServicingFrame.ConfirmCommand(const Cmd: string): Boolean;
var
  Doc: TCmdDoc;
begin
  Doc := TCmdHelper.GetCmdDoc(Cmd);
  Result := MessageDlg(TCmdHelper.FormatDocForDisplay(Doc) + sLineBreak + sLineBreak + 'ÊÇ·ñ¼ÌÐøÖ´ÐÐ?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes;
end;

procedure TServicingFrame.Init;
begin
  RefreshConfig;
end;

procedure TServicingFrame.RefreshConfig;
var
  Output: string;
  Current, Next: string;
begin
  if FUWFMgr.ServicingGetConfig(Output) then
  begin
    TConfigParser.SplitOutput(Output, Current, Next);
    reCurrent.Lines.Text := Current;
    reNext.Lines.Text := Next;
    
    TConfigParser.HighlightText(reCurrent);
    TConfigParser.HighlightText(reNext);
  end;
end;

procedure TServicingFrame.btnEnableClick(Sender: TObject);
begin
  if ConfirmCommand('servicing enable') then
  begin
    FUWFMgr.ServicingEnable;
    RefreshConfig;
  end;
end;

procedure TServicingFrame.btnDisableClick(Sender: TObject);
begin
  if ConfirmCommand('servicing disable') then
  begin
    FUWFMgr.ServicingDisable;
    RefreshConfig;
  end;
end;

procedure TServicingFrame.btnUpdateClick(Sender: TObject);
begin
  if ConfirmCommand('servicing update-windows') then
  begin
    FUWFMgr.ServicingUpdateWindows;
    RefreshConfig;
  end;
end;

procedure TServicingFrame.btnGetConfigClick(Sender: TObject);
begin
  RefreshConfig;
end;

end.
