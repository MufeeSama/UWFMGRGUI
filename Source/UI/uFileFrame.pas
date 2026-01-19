unit uFileFrame;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  uUWFMgr, uCmdHelper, uConfigParser;

type
  TFileFrame = class(TFrame)
    pnlControls: TPanel;
    pnlStatus: TPanel;
    pnlCurrent: TPanel;
    pnlNext: TPanel;
    lblCurrent: TLabel;
    lblNext: TLabel;
    reCurrent: TRichEdit;
    reNext: TRichEdit;
    lblPath: TLabel;
    edtPath: TEdit;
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

procedure TFileFrame.SetOnCommandExecuted(AEvent: TOnCommandExecuted);
begin
  FUWFMgr.OnCommandExecuted := AEvent;
end;

constructor TFileFrame.Create(AOwner: TComponent);
begin
  inherited;
  FUWFMgr := TUWFMgr.Create;
end;

destructor TFileFrame.Destroy;
begin
  FUWFMgr.Free;
  inherited;
end;

function TFileFrame.ConfirmCommand(const Cmd: string): Boolean;
var
  Doc: TCmdDoc;
begin
  Doc := TCmdHelper.GetCmdDoc(Cmd);
  Result := MessageDlg(TCmdHelper.FormatDocForDisplay(Doc) + sLineBreak + sLineBreak + '是否继续执行?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes;
end;

procedure TFileFrame.Init;
begin
  RefreshConfig;
end;

procedure TFileFrame.RefreshConfig;
var
  Output: string;
  Current, Next: string;
begin
  if FUWFMgr.FileGetExclusions('', Output) then
  begin
    TConfigParser.SplitOutput(Output, Current, Next);
    reCurrent.Lines.Text := Current;
    reNext.Lines.Text := Next;
    
    TConfigParser.HighlightText(reCurrent);
    TConfigParser.HighlightText(reNext);
  end;
end;

procedure TFileFrame.btnAddClick(Sender: TObject);
begin
  if Trim(edtPath.Text) = '' then
  begin
    ShowMessage('请输入文件或文件夹路径');
    edtPath.SetFocus;
    Exit;
  end;

  if ConfirmCommand('file add-exclusion') then
  begin
    FUWFMgr.FileAddExclusion(edtPath.Text);
    RefreshConfig;
  end;
end;

procedure TFileFrame.btnRemoveClick(Sender: TObject);
begin
  if Trim(edtPath.Text) = '' then
  begin
    ShowMessage('请输入文件或文件夹路径');
    edtPath.SetFocus;
    Exit;
  end;

  if ConfirmCommand('file remove-exclusion') then
  begin
    FUWFMgr.FileRemoveExclusion(edtPath.Text);
    RefreshConfig;
  end;
end;

procedure TFileFrame.btnCommitClick(Sender: TObject);
begin
  if Trim(edtPath.Text) = '' then
  begin
    ShowMessage('请输入文件或文件夹路径');
    edtPath.SetFocus;
    Exit;
  end;

  if ConfirmCommand('file commit') then
  begin
    FUWFMgr.FileCommit(edtPath.Text);
    RefreshConfig;
  end;
end;

procedure TFileFrame.btnCommitDeleteClick(Sender: TObject);
begin
  if Trim(edtPath.Text) = '' then
  begin
    ShowMessage('请输入文件或文件夹路径');
    edtPath.SetFocus;
    Exit;
  end;

  if ConfirmCommand('file commit-delete') then
  begin
    FUWFMgr.FileCommitDelete(edtPath.Text);
    RefreshConfig;
  end;
end;

procedure TFileFrame.btnGetExclusionsClick(Sender: TObject);
begin
  RefreshConfig;
end;

end.
