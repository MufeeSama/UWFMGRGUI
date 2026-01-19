program UWFMgrGUI;

{$R *.dres}

uses
  Vcl.Forms,
  uMainForm in 'Source\UI\uMainForm.pas' {MainForm},
  uUWFMgr in 'Source\Core\uUWFMgr.pas',
  uLogger in 'Source\Core\uLogger.pas',
  uBatchEngine in 'Source\Core\uBatchEngine.pas',
  uFilterFrame in 'Source\UI\uFilterFrame.pas' {FilterFrame: TFrame},
  uOverlayFrame in 'Source\UI\uOverlayFrame.pas' {OverlayFrame: TFrame},
  uVolumeFrame in 'Source\UI\uVolumeFrame.pas' {VolumeFrame: TFrame},
  uFileFrame in 'Source\UI\uFileFrame.pas' {FileFrame: TFrame},
  uRegistryFrame in 'Source\UI\uRegistryFrame.pas' {RegistryFrame: TFrame},
  uServicingFrame in 'Source\UI\uServicingFrame.pas' {ServicingFrame: TFrame},
  uSystemConfigFrame in 'Source\UI\uSystemConfigFrame.pas' {SystemConfigFrame: TFrame},
  uContextMenuMgr in 'Source\Core\uContextMenuMgr.pas',
  uCmdHelper in 'Source\Core\uCmdHelper.pas',
  Vcl.Themes,
  Vcl.Styles,
  uConfigParser in 'Source\Core\uConfigParser.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'UWF≈‰÷√π§æﬂ';
  TStyleManager.TrySetStyle('Radiant');
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
