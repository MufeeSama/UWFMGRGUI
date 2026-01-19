object VolumeFrame: TVolumeFrame
  Left = 0
  Top = 0
  Width = 979
  Height = 599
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
    Width = 979
    Height = 100
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 800
    object lblVolume: TLabel
      Left = 24
      Top = 24
      Width = 78
      Height = 17
      Caption = #21367#26631' ('#22914' C:):'
    end
    object cbVolume: TComboBox
      Left = 108
      Top = 21
      Width = 133
      Height = 25
      Style = csDropDownList
      TabOrder = 0
    end
    object btnProtect: TButton
      Left = 250
      Top = 19
      Width = 90
      Height = 25
      Caption = #20445#25252#21367
      TabOrder = 1
      OnClick = btnProtectClick
    end
    object btnUnprotect: TButton
      Left = 350
      Top = 19
      Width = 90
      Height = 25
      Caption = #21462#28040#20445#25252
      TabOrder = 2
      OnClick = btnUnprotectClick
    end
    object btnCreateSwap: TButton
      Left = 24
      Top = 60
      Width = 120
      Height = 25
      Caption = #21019#24314#20132#25442#25991#20214
      TabOrder = 3
      OnClick = btnCreateSwapClick
    end
    object btnGetConfig: TButton
      Left = 160
      Top = 60
      Width = 120
      Height = 25
      Caption = #33719#21462#21367#37197#32622
      TabOrder = 4
      OnClick = btnGetConfigClick
    end
    object chkAllVolumes: TCheckBox
      Left = 300
      Top = 64
      Width = 97
      Height = 17
      Caption = #20840#37096#21367
      TabOrder = 5
    end
  end
  object pnlStatus: TPanel
    Left = 0
    Top = 100
    Width = 979
    Height = 499
    Align = alClient
    Caption = 'pnlStatus'
    TabOrder = 1
    ExplicitWidth = 800
    ExplicitHeight = 500
    object pnlCurrent: TPanel
      Left = 1
      Top = 1
      Width = 399
      Height = 497
      Align = alLeft
      TabOrder = 0
      ExplicitHeight = 498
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
        Height = 475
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
        ExplicitHeight = 476
      end
    end
    object pnlNext: TPanel
      Left = 400
      Top = 1
      Width = 578
      Height = 497
      Align = alClient
      TabOrder = 1
      ExplicitWidth = 399
      ExplicitHeight = 498
      object lblNext: TLabel
        Left = 1
        Top = 1
        Width = 576
        Height = 20
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = #19979#27425#20250#35805#35774#32622
        ExplicitWidth = 397
      end
      object reNext: TRichEdit
        Left = 1
        Top = 21
        Width = 576
        Height = 475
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
        ExplicitWidth = 397
        ExplicitHeight = 476
      end
    end
  end
end
