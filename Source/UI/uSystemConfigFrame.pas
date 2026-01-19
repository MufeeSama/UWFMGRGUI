unit uSystemConfigFrame;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  uUWFMgr, uContextMenuMgr;

type
  TSystemConfigFrame = class(TFrame)
    pnlControls: TPanel;
    grpFile: TGroupBox;
    chkFileAddExclusion: TCheckBox;
    chkFileRemoveExclusion: TCheckBox;
    chkFileCommit: TCheckBox;
    chkFileCommitDelete: TCheckBox;
    grpFolder: TGroupBox;
    chkFolderAddExclusion: TCheckBox;
    chkFolderRemoveExclusion: TCheckBox;
    grpDrive: TGroupBox;
    chkDriveProtect: TCheckBox;
    chkDriveUnprotect: TCheckBox;
    btnApply: TButton;
    btnClear: TButton;
    memoInfo: TMemo;
    procedure btnApplyClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
  private
    FUWFMgr: TUWFMgr;
    procedure RegisterOrUnregister(Target: TTargetType; CheckBox: TCheckBox; const CmdName, MenuText, Args: string);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetOnCommandExecuted(AEvent: TOnCommandExecuted);
    procedure Init;
  end;

implementation

{$R *.dfm}

{ TContextMenuFrame }

constructor TSystemConfigFrame.Create(AOwner: TComponent);
begin
  inherited;
  FUWFMgr := TUWFMgr.Create;
end;

destructor TSystemConfigFrame.Destroy;
begin
  FUWFMgr.Free;
  inherited;
end;

procedure TSystemConfigFrame.SetOnCommandExecuted(AEvent: TOnCommandExecuted);
begin
  FUWFMgr.OnCommandExecuted := AEvent;
end;

procedure TSystemConfigFrame.Init;
begin
  // Initialize Checkbox states based on Registry
  chkFileAddExclusion.Checked := TContextMenuMgr.IsRegistered(ttFile, 'UWF_FileAddExclusion');
  chkFileRemoveExclusion.Checked := TContextMenuMgr.IsRegistered(ttFile, 'UWF_FileRemoveExclusion');
  chkFileCommit.Checked := TContextMenuMgr.IsRegistered(ttFile, 'UWF_FileCommit');
  chkFileCommitDelete.Checked := TContextMenuMgr.IsRegistered(ttFile, 'UWF_FileCommitDelete');
  
  chkFolderAddExclusion.Checked := TContextMenuMgr.IsRegistered(ttFolder, 'UWF_DirAddExclusion');
  chkFolderRemoveExclusion.Checked := TContextMenuMgr.IsRegistered(ttFolder, 'UWF_DirRemoveExclusion');
  
  chkDriveProtect.Checked := TContextMenuMgr.IsRegistered(ttDrive, 'UWF_VolProtect');
  chkDriveUnprotect.Checked := TContextMenuMgr.IsRegistered(ttDrive, 'UWF_VolUnprotect');
end;

procedure TSystemConfigFrame.RegisterOrUnregister(Target: TTargetType; CheckBox: TCheckBox; const CmdName, MenuText, Args: string);
begin
  if CheckBox.Checked then
    TContextMenuMgr.RegisterCommand(Target, CmdName, MenuText, Args)
  else
    TContextMenuMgr.UnregisterCommand(Target, CmdName);
end;

procedure TSystemConfigFrame.btnApplyClick(Sender: TObject);
begin
  try
    // File
    RegisterOrUnregister(ttFile, chkFileAddExclusion, 'UWF_FileAddExclusion', '添加到 UWF 排除项', 'file add-exclusion');
    RegisterOrUnregister(ttFile, chkFileRemoveExclusion, 'UWF_FileRemoveExclusion', '移出 UWF 排除项', 'file remove-exclusion');
    RegisterOrUnregister(ttFile, chkFileCommit, 'UWF_FileCommit', '提交文件更改到 UWF', 'file commit');
    RegisterOrUnregister(ttFile, chkFileCommitDelete, 'UWF_FileCommitDelete', '删除文件并提交到 UWF', 'file commit-delete');
    
    // Folder
    RegisterOrUnregister(ttFolder, chkFolderAddExclusion, 'UWF_DirAddExclusion', '添加到 UWF 排除项', 'file add-exclusion');
    RegisterOrUnregister(ttFolder, chkFolderRemoveExclusion, 'UWF_DirRemoveExclusion', '移出 UWF 排除项', 'file remove-exclusion');
    
    // Drive
    RegisterOrUnregister(ttDrive, chkDriveProtect, 'UWF_VolProtect', '开启 UWF 保护', 'volume protect');
    RegisterOrUnregister(ttDrive, chkDriveUnprotect, 'UWF_VolUnprotect', '取消 UWF 保护', 'volume unprotect');
    
    ShowMessage('配置已成功应用！');
    Init; // Refresh states (though they shouldn't change unless write failed)
  except
    on E: Exception do
      ShowMessage('应用配置失败: ' + E.Message);
  end;
end;

procedure TSystemConfigFrame.btnClearClick(Sender: TObject);
begin
  if MessageDlg('确定要清除所有由本工具添加的右键菜单项吗？', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    try
      // Uncheck all
      chkFileAddExclusion.Checked := False;
      chkFileRemoveExclusion.Checked := False;
      chkFileCommit.Checked := False;
      chkFileCommitDelete.Checked := False;
      chkFolderAddExclusion.Checked := False;
      chkFolderRemoveExclusion.Checked := False;
      chkDriveProtect.Checked := False;
      chkDriveUnprotect.Checked := False;
      
      // Apply (which will unregister because unchecked)
      btnApplyClick(Sender);
    except
      on E: Exception do
        ShowMessage('清除失败: ' + E.Message);
    end;
  end;
end;

end.
