object SystemConfigFrame: TSystemConfigFrame
  Left = 0
  Top = 0
  Width = 800
  Height = 562
  TabOrder = 0
  object pnlControls: TPanel
    Left = 0
    Top = 0
    Width = 800
    Height = 562
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 3
    ExplicitTop = -32
    ExplicitHeight = 600
    object grpFile: TGroupBox
      Left = 24
      Top = 24
      Width = 230
      Height = 150
      Caption = #25991#20214' (Files)'
      TabOrder = 0
      object chkFileAddExclusion: TCheckBox
        Left = 16
        Top = 24
        Width = 200
        Height = 17
        Caption = #28155#21152#21040' UWF '#25490#38500#39033
        TabOrder = 0
      end
      object chkFileRemoveExclusion: TCheckBox
        Left = 16
        Top = 48
        Width = 200
        Height = 17
        Caption = #31227#20986' UWF '#25490#38500#39033
        TabOrder = 1
      end
      object chkFileCommit: TCheckBox
        Left = 16
        Top = 72
        Width = 200
        Height = 17
        Caption = #25552#20132#25991#20214#26356#25913#21040' UWF'
        TabOrder = 2
      end
      object chkFileCommitDelete: TCheckBox
        Left = 16
        Top = 96
        Width = 200
        Height = 17
        Caption = #21024#38500#25991#20214#24182#25552#20132#21040' UWF'
        TabOrder = 3
      end
    end
    object grpFolder: TGroupBox
      Left = 270
      Top = 24
      Width = 230
      Height = 150
      Caption = #25991#20214#22841' (Folders)'
      TabOrder = 1
      object chkFolderAddExclusion: TCheckBox
        Left = 16
        Top = 24
        Width = 200
        Height = 17
        Caption = #28155#21152#21040' UWF '#25490#38500#39033
        TabOrder = 0
      end
      object chkFolderRemoveExclusion: TCheckBox
        Left = 16
        Top = 48
        Width = 200
        Height = 17
        Caption = #31227#20986' UWF '#25490#38500#39033
        TabOrder = 1
      end
    end
    object grpDrive: TGroupBox
      Left = 516
      Top = 24
      Width = 230
      Height = 150
      Caption = #30913#30424' (Drives)'
      TabOrder = 2
      object chkDriveProtect: TCheckBox
        Left = 16
        Top = 24
        Width = 200
        Height = 17
        Caption = #24320#21551' UWF '#20445#25252
        TabOrder = 0
      end
      object chkDriveUnprotect: TCheckBox
        Left = 16
        Top = 56
        Width = 200
        Height = 17
        Caption = #21462#28040' UWF '#20445#25252
        TabOrder = 1
      end
    end
    object btnApply: TButton
      Left = 24
      Top = 200
      Width = 150
      Height = 35
      Caption = #27880#20876#21491#38190#33756#21333
      TabOrder = 3
      OnClick = btnApplyClick
    end
    object btnClear: TButton
      Left = 200
      Top = 200
      Width = 150
      Height = 35
      Caption = #28165#38500#25152#26377#21491#38190#33756#21333
      TabOrder = 4
      OnClick = btnClearClick
    end
    object memoInfo: TMemo
      Left = 24
      Top = 260
      Width = 722
      Height = 141
      Lines.Strings = (
        #35828#26126#65306
        '1. '#21246#36873#30456#24212#30340#36873#39033#24182#28857#20987#8220#24212#29992#37197#32622#8221#21363#21487#23558#21629#20196#28155#21152#21040#21491#38190#33756#21333#12290
        '2. '#25152#26377#21491#38190#33756#21333#21629#20196#25191#34892#26102#37117#20250#35831#27714#31649#29702#21592#26435#38480#65288'UAC'#65289#12290
        '3. '#8220#21024#38500#25991#20214#24182#25552#20132#21040' UWF'#8221#21629#20196#29992#20110#22312#20445#25252#27169#24335#19979#27704#20037#21024#38500#25991#20214#12290
        '4. '#28857#20987#8220#19968#38190#28165#38500#25152#26377#8221#23558#21024#38500#26412#24037#20855#28155#21152#30340#25152#26377#21491#38190#33756#21333#39033#12290)
      ReadOnly = True
      TabOrder = 5
    end
  end
end
