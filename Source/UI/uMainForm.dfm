object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'UWF'#37197#32622#24037#20855
  ClientHeight = 600
  ClientWidth = 950
  Color = clBtnFace
  DoubleBuffered = True
  Font.Charset = GB2312_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  TextHeight = 17
  object pnlNav: TPanel
    Left = 0
    Top = 0
    Width = 150
    Height = 450
    Align = alLeft
    TabOrder = 0
    object btnFilter: TButton
      Left = 10
      Top = 10
      Width = 130
      Height = 36
      Caption = #36807#28388#22120#35774#32622
      TabOrder = 0
      OnClick = btnFilterClick
    end
    object btnOverlay: TButton
      Left = 10
      Top = 52
      Width = 130
      Height = 36
      Caption = #35206#30422#23618#35774#32622
      TabOrder = 1
      OnClick = btnOverlayClick
    end
    object btnVolume: TButton
      Left = 10
      Top = 94
      Width = 130
      Height = 36
      Caption = #21367#20445#25252#31649#29702
      TabOrder = 2
      OnClick = btnVolumeClick
    end
    object btnFile: TButton
      Left = 10
      Top = 136
      Width = 130
      Height = 36
      Caption = #25991#20214#25490#38500#31649#29702
      TabOrder = 3
      OnClick = btnFileClick
    end
    object btnRegistry: TButton
      Left = 10
      Top = 178
      Width = 130
      Height = 36
      Caption = #27880#20876#34920#25490#38500#31649#29702
      TabOrder = 4
      OnClick = btnRegistryClick
    end
    object btnServicing: TButton
      Left = 10
      Top = 220
      Width = 130
      Height = 36
      Caption = #26381#21153#27169#24335#31649#29702
      TabOrder = 5
      OnClick = btnServicingClick
    end
    object btnContextMenu: TButton
      Left = 10
      Top = 262
      Width = 130
      Height = 36
      Caption = #31995#32479#35774#32622
      TabOrder = 6
      OnClick = btnContextMenuClick
    end
  end
  object pnlClient: TPanel
    Left = 150
    Top = 0
    Width = 800
    Height = 450
    Align = alClient
    TabOrder = 1
  end
  object pnlLog: TPanel
    Left = 0
    Top = 450
    Width = 950
    Height = 150
    Align = alBottom
    TabOrder = 2
    object memoLog: TMemo
      Left = 1
      Top = 1
      Width = 948
      Height = 148
      Align = alClient
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ScrollBars = ssVertical
      TabOrder = 0
    end
  end
  object TrayIcon: TTrayIcon
    Animate = True
    AnimateInterval = 500
    BalloonTimeout = 1500
    PopupMenu = PopupMenuTray
    Visible = True
    OnDblClick = TrayIconDblClick
    Left = 200
    Top = 240
  end
  object PopupMenuTray: TPopupMenu
    AutoHotkeys = maManual
    Left = 280
    Top = 240
    object miShow: TMenuItem
      Caption = #26174#31034#20027#30028#38754
      OnClick = TrayIconDblClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object miQuerySpace: TMenuItem
      Caption = #26597#35810#21487#29992#31354#38388
      OnClick = miQuerySpaceClick
    end
    object miQueryConsumption: TMenuItem
      Caption = #26597#35810#24403#21069#28040#32791
      OnClick = miQueryConsumptionClick
    end
    object miCommitOverlay: TMenuItem
      Caption = #25552#20132#35206#30422#23618#26356#25913
      OnClick = miCommitOverlayClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object miExit: TMenuItem
      Caption = #36864#20986
      OnClick = miExitClick
    end
  end
end
