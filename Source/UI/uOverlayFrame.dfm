object OverlayFrame: TOverlayFrame
  Left = 0
  Top = 0
  Width = 800
  Height = 600
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object pnlControls: TPanel
    Left = 0
    Top = 0
    Width = 800
    Height = 220
    Align = alTop
    TabOrder = 0
    object lblSize: TLabel
      Left = 24
      Top = 24
      Width = 66
      Height = 17
      Caption = #22823#23567' (MB):'
    end
    object lblType: TLabel
      Left = 24
      Top = 64
      Width = 35
      Height = 17
      Caption = #31867#22411':'
    end
    object lblWarning: TLabel
      Left = 24
      Top = 104
      Width = 98
      Height = 17
      Caption = #35686#21578#38408#20540' (MB):'
    end
    object lblCritical: TLabel
      Left = 24
      Top = 144
      Width = 98
      Height = 17
      Caption = #20005#37325#38408#20540' (MB):'
    end
    object edtSize: TEdit
      Left = 123
      Top = 19
      Width = 121
      Height = 25
      NumbersOnly = True
      TabOrder = 0
      Text = '1024'
    end
    object btnSetSize: TButton
      Left = 250
      Top = 19
      Width = 75
      Height = 25
      Caption = #35774#32622#22823#23567
      TabOrder = 1
      OnClick = btnSetSizeClick
    end
    object cbType: TComboBox
      Left = 120
      Top = 61
      Width = 121
      Height = 25
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 2
      Text = 'RAM'
      Items.Strings = (
        'RAM'
        'Disk')
    end
    object btnSetType: TButton
      Left = 250
      Top = 59
      Width = 75
      Height = 25
      Caption = #35774#32622#31867#22411
      TabOrder = 3
      OnClick = btnSetTypeClick
    end
    object edtWarning: TEdit
      Left = 120
      Top = 101
      Width = 121
      Height = 25
      NumbersOnly = True
      TabOrder = 4
      Text = '768'
    end
    object btnSetWarning: TButton
      Left = 250
      Top = 99
      Width = 75
      Height = 25
      Caption = #35774#32622#35686#21578
      TabOrder = 5
      OnClick = btnSetWarningClick
    end
    object edtCritical: TEdit
      Left = 120
      Top = 141
      Width = 121
      Height = 25
      NumbersOnly = True
      TabOrder = 6
      Text = '924'
    end
    object btnSetCritical: TButton
      Left = 250
      Top = 139
      Width = 75
      Height = 25
      Caption = #35774#32622#20005#37325
      TabOrder = 7
      OnClick = btnSetCriticalClick
    end
    object btnSetPassthrough: TButton
      Left = 350
      Top = 19
      Width = 120
      Height = 25
      Caption = #35774#32622#30452#36890#27169#24335
      TabOrder = 8
      OnClick = btnSetPassthroughClick
    end
    object btnSetPersistent: TButton
      Left = 350
      Top = 59
      Width = 120
      Height = 25
      Caption = #35774#32622#25345#20037#35206#30422
      TabOrder = 9
      OnClick = btnSetPersistentClick
    end
    object btnSetRomMode: TButton
      Left = 350
      Top = 99
      Width = 120
      Height = 25
      Caption = #35774#32622#21482#35835#27169#24335
      TabOrder = 10
      OnClick = btnSetRomModeClick
    end
    object btnResetPersistentState: TButton
      Left = 350
      Top = 139
      Width = 120
      Height = 25
      Caption = #37325#32622#25345#20037#29366#24577
      TabOrder = 11
      OnClick = btnResetPersistentStateClick
    end
    object btnCommit: TButton
      Left = 24
      Top = 180
      Width = 120
      Height = 25
      Caption = #25552#20132#35206#30422#23618#26356#25913
      TabOrder = 12
      OnClick = btnCommitClick
    end
    object btnGetConfig: TButton
      Left = 160
      Top = 180
      Width = 120
      Height = 25
      Caption = #33719#21462#37197#32622
      TabOrder = 13
      OnClick = btnGetConfigClick
    end
    object btnGetAvailableSpace: TButton
      Left = 300
      Top = 180
      Width = 120
      Height = 25
      Caption = #26597#35810#21487#29992#31354#38388
      TabOrder = 14
      OnClick = btnGetAvailableSpaceClick
    end
    object btnGetConsumption: TButton
      Left = 440
      Top = 180
      Width = 120
      Height = 25
      Caption = #26597#35810#24403#21069#28040#32791
      TabOrder = 15
      OnClick = btnGetConsumptionClick
    end
  end
  object pnlStatus: TPanel
    Left = 0
    Top = 220
    Width = 800
    Height = 380
    Align = alClient
    Caption = 'pnlStatus'
    TabOrder = 1
    object pnlCurrent: TPanel
      Left = 1
      Top = 1
      Width = 399
      Height = 378
      Align = alLeft
      TabOrder = 0
      object lblCurrent: TLabel
        Left = 1
        Top = 1
        Width = 397
        Height = 20
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = #24403#21069#20250#35805#35774#32622
      end
      object reCurrent: TRichEdit
        Left = 1
        Top = 21
        Width = 397
        Height = 356
        Align = alClient
        Font.Charset = GB2312_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Lines.Strings = (
          'Current Session Settings')
        ParentFont = False
        ReadOnly = True
        ScrollBars = ssBoth
        TabOrder = 0
      end
    end
    object pnlNext: TPanel
      Left = 400
      Top = 1
      Width = 399
      Height = 378
      Align = alClient
      TabOrder = 1
      object lblNext: TLabel
        Left = 1
        Top = 1
        Width = 397
        Height = 20
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = #19979#27425#20250#35805#35774#32622
      end
      object reNext: TRichEdit
        Left = 1
        Top = 21
        Width = 397
        Height = 356
        Align = alClient
        Font.Charset = GB2312_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Lines.Strings = (
          'Next Session Settings')
        ParentFont = False
        ReadOnly = True
        ScrollBars = ssBoth
        TabOrder = 0
      end
    end
  end
end
