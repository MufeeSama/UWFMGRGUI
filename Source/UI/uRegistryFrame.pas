unit uRegistryFrame;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  uUWFMgr, uCmdHelper, uConfigParser;

type
  TRegistryFrame = class(TFrame)
    pnlControls: TPanel;
    pnlStatus: TPanel;
    pnlCurrent: TPanel;
    pnlNext: TPanel;
    lblCurrent: TLabel;
    lblNext: TLabel;
    reCurrent: TRichEdit;
    reNext: TRichEdit;
    lblKey: TLabel;
    edtKey: TEdit;
    lblValue: TLabel;
    edtValue: TEdit;
    btnAdd: TButton;
    btnRemove: TButton;
    btnCommit: TButton;
    btnCommitDelete: TButton;
    btnGetExclusions: TButton;
    procedure btnAddClick(Sender: TObject);
    procedure btnRemoveClick(Sender: TObject);
    procedure btnCommitClick(Sender: TObject);
    procedure btnCommitDeleteClick(Sender: TObject);
    procedure btnGetExclusionsClick(Sender: TObject);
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

procedure TRegistryFrame.SetOnCommandExecuted(AEvent: TOnCommandExecuted);
begin
  FUWFMgr.OnCommandExecuted := AEvent;
end;

constructor TRegistryFrame.Create(AOwner: TComponent);
begin
  inherited;
  FUWFMgr := TUWFMgr.Create;
end;

destructor TRegistryFrame.Destroy;
begin
  FUWFMgr.Free;
  inherited;
end;

function TRegistryFrame.ConfirmCommand(const Cmd: string): Boolean;
var
  Doc: TCmdDoc;
begin
  Doc := TCmdHelper.GetCmdDoc(Cmd);
  Result := MessageDlg(TCmdHelper.FormatDocForDisplay(Doc) + sLineBreak + sLineBreak + 'ÊÇ·ñ¼ÌÐøÖ´ÐÐ?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes;
end;

procedure TRegistryFrame.Init;
begin
  RefreshConfig;
end;

procedure TRegistryFrame.RefreshConfig;
var
  Output: string;
  Current, Next: string;
begin
  if FUWFMgr.RegistryGetExclusions(Output) then
  begin
    TConfigParser.SplitOutput(Output, Current, Next);
    reCurrent.Lines.Text := Current;
    reNext.Lines.Text := Next;
    
    TConfigParser.HighlightText(reCurrent);
    TConfigParser.HighlightText(reNext);
  end;
end;

procedure TRegistryFrame.btnAddClick(Sender: TObject);
begin
  if Trim(edtKey.Text) = '' then
  begin
    ShowMessage('ÇëÊäÈë×¢²á±í¼üÂ·¾¶');
    edtKey.SetFocus;
    Exit;
  end;

  if ConfirmCommand('registry add-exclusion') then
  begin
    FUWFMgr.RegistryAddExclusion(edtKey.Text);
    RefreshConfig;
  end;
end;

procedure TRegistryFrame.btnRemoveClick(Sender: TObject);
begin
  if Trim(edtKey.Text) = '' then
  begin
    ShowMessage('ÇëÊäÈë×¢²á±í¼üÂ·¾¶');
    edtKey.SetFocus;
    Exit;
  end;

  if ConfirmCommand('registry remove-exclusion') then
  begin
    FUWFMgr.RegistryRemoveExclusion(edtKey.Text);
    RefreshConfig;
  end;
end;

procedure TRegistryFrame.btnCommitClick(Sender: TObject);
begin
  if Trim(edtKey.Text) = '' then
  begin
    ShowMessage('ÇëÊäÈë×¢²á±í¼üÂ·¾¶');
    edtKey.SetFocus;
    Exit;
  end;

  if ConfirmCommand('registry commit') then
  begin
    FUWFMgr.RegistryCommit(edtKey.Text, edtValue.Text);
    RefreshConfig;
  end;
end;

procedure TRegistryFrame.btnCommitDeleteClick(Sender: TObject);
begin
  if Trim(edtKey.Text) = '' then
  begin
    ShowMessage('ÇëÊäÈë×¢²á±í¼üÂ·¾¶');
    edtKey.SetFocus;
    Exit;
  end;

  if ConfirmCommand('registry commit-delete') then
  begin
    FUWFMgr.RegistryCommitDelete(edtKey.Text, edtValue.Text);
    RefreshConfig;
  end;
end;

procedure TRegistryFrame.btnGetExclusionsClick(Sender: TObject);
begin
  RefreshConfig;
end;

end.
