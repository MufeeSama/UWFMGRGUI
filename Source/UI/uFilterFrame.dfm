object FilterFrame: TFilterFrame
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
    Height = 160
    Align = alTop
    TabOrder = 0
    object btnEnable: TButton
      Left = 32
      Top = 20
      Width = 150
      Height = 25
      Caption = #21551#29992#36807#28388#22120
      TabOrder = 0
      OnClick = btnEnableClick
    end
    object btnDisable: TButton
      Left = 32
      Top = 60
      Width = 150
      Height = 25
      Caption = #31105#29992#36807#28388#22120
      TabOrder = 1
      OnClick = btnDisableClick
    end
    object btnEnableHORM: TButton
      Left = 200
      Top = 20
      Width = 150
      Height = 25
      Caption = #21551#29992' HORM'
      TabOrder = 2
      OnClick = btnEnableHORMClick
    end
    object btnDisableHORM: TButton
      Left = 200
      Top = 60
      Width = 150
      Height = 25
      Caption = #31105#29992' HORM'
      TabOrder = 3
      OnClick = btnDisableHORMClick
    end
    object btnReset: TButton
      Left = 32
      Top = 100
      Width = 150
      Height = 25
      Caption = #37325#32622#25152#26377#35774#32622
      TabOrder = 4
      OnClick = btnResetClick
    end
  end
  object pnlStatus: TPanel
    Left = 0
    Top = 160
    Width = 800
    Height = 440
    Align = alClient
    Caption = 'pnlStatus'
    TabOrder = 1
    object pnlCurrent: TPanel
      Left = 1
      Top = 1
      Width = 399
      Height = 438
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
        Height = 416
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
      Height = 438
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
        Height = 416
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
