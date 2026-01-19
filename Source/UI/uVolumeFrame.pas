unit uVolumeFrame;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  uUWFMgr, uCmdHelper, uConfigParser;

type
  TVolumeFrame = class(TFrame)
    pnlControls: TPanel;
    pnlStatus: TPanel;
    pnlCurrent: TPanel;
    pnlNext: TPanel;
    lblCurrent: TLabel;
    lblNext: TLabel;
    reCurrent: TRichEdit;
    reNext: TRichEdit;
    lblVolume: TLabel;
    cbVolume: TComboBox;
    btnProtect: TButton;
    btnUnprotect: TButton;
    btnCreateSwap: TButton;
    btnGetConfig: TButton;
    chkAllVolumes: TCheckBox;
    procedure btnProtectClick(Sender: TObject);
    procedure btnUnprotectClick(Sender: TObject);
    procedure btnCreateSwapClick(Sender: TObject);
    procedure btnGetConfigClick(Sender: TObject);
  private
    FUWFMgr: TUWFMgr;
    function ConfirmCommand(const Cmd: string): Boolean;
    procedure RefreshConfig;
    procedure LoadDrives;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetOnCommandExecuted(AEvent: TOnCommandExecuted);
    procedure Init;
  end;

implementation

{$R *.dfm}

procedure TVolumeFrame.SetOnCommandExecuted(AEvent: TOnCommandExecuted);
begin
  FUWFMgr.OnCommandExecuted := AEvent;
end;

constructor TVolumeFrame.Create(AOwner: TComponent);
begin
  inherited;
  FUWFMgr := TUWFMgr.Create;
end;

destructor TVolumeFrame.Destroy;
begin
  FUWFMgr.Free;
  inherited;
end;

function TVolumeFrame.ConfirmCommand(const Cmd: string): Boolean;
var
  Doc: TCmdDoc;
begin
  Doc := TCmdHelper.GetCmdDoc(Cmd);
  Result := MessageDlg(TCmdHelper.FormatDocForDisplay(Doc) + sLineBreak + sLineBreak + 'ÊÇ·ñ¼ÌÐøÖ´ÐÐ?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes;
end;

procedure TVolumeFrame.Init;
begin
  LoadDrives;
  RefreshConfig;
end;

procedure TVolumeFrame.LoadDrives;
var
  DriveBuffer: array[0..255] of Char;
  DrivePtr: PChar;
begin
  cbVolume.Items.BeginUpdate;
  try
    cbVolume.Items.Clear;
    if GetLogicalDriveStrings(SizeOf(DriveBuffer), DriveBuffer) > 0 then
    begin
      DrivePtr := DriveBuffer;
      while DrivePtr^ <> #0 do
      begin
        if GetDriveType(DrivePtr) = DRIVE_FIXED then
        begin
          // Remove backslash (e.g., 'C:\' -> 'C:')
          cbVolume.Items.Add(ExcludeTrailingPathDelimiter(DrivePtr));
        end;
        Inc(DrivePtr, StrLen(DrivePtr) + 1);
      end;
    end;
    
    // Add C: if not exists (fallback)
    if cbVolume.Items.IndexOf('C:') = -1 then
      cbVolume.Items.Add('C:');
      
    // Select C: by default if exists, otherwise first item
    if cbVolume.Items.IndexOf('C:') <> -1 then
      cbVolume.ItemIndex := cbVolume.Items.IndexOf('C:')
    else if cbVolume.Items.Count > 0 then
      cbVolume.ItemIndex := 0;
  finally
    cbVolume.Items.EndUpdate;
  end;
end;

procedure TVolumeFrame.RefreshConfig;
var
  Output: string;
  Current, Next: string;
  VolumeName: string;
begin
  if chkAllVolumes.Checked then
    VolumeName := 'all'
  else
    VolumeName := cbVolume.Text;

  if FUWFMgr.VolumeGetConfig(VolumeName, Output) then
  begin
    TConfigParser.SplitOutput(Output, Current, Next);
    reCurrent.Lines.Text := Current;
    reNext.Lines.Text := Next;
    
    TConfigParser.HighlightText(reCurrent);
    TConfigParser.HighlightText(reNext);
  end;
end;

procedure TVolumeFrame.btnProtectClick(Sender: TObject);
begin
  if ConfirmCommand('volume protect') then
  begin
    FUWFMgr.VolumeProtect(cbVolume.Text);
    RefreshConfig;
  end;
end;

procedure TVolumeFrame.btnUnprotectClick(Sender: TObject);
begin
  if ConfirmCommand('volume unprotect') then
  begin
    FUWFMgr.VolumeUnprotect(cbVolume.Text);
    RefreshConfig;
  end;
end;

procedure TVolumeFrame.btnCreateSwapClick(Sender: TObject);
begin
  if ConfirmCommand('volume create-swapfile') then
  begin
    FUWFMgr.VolumeCreateSwapfile(cbVolume.Text);
    RefreshConfig;
  end;
end;

procedure TVolumeFrame.btnGetConfigClick(Sender: TObject);
begin
  RefreshConfig;
end;

end.
