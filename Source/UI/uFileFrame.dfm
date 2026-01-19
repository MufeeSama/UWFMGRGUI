object FileFrame: TFileFrame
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
    Height = 140
    Align = alTop
    TabOrder = 0
    object lblPath: TLabel
      Left = 24
      Top = 24
      Width = 67
      Height = 17
      Caption = #25991#20214#36335#24452':'
    end
    object edtPath: TEdit
      Left = 103
      Top = 21
      Width = 206
      Height = 25
      TabOrder = 0
    end
    object btnAdd: TButton
      Left = 320
      Top = 19
      Width = 100
      Height = 25
      Caption = #28155#21152#25490#38500
      TabOrder = 1
      OnClick = btnAddClick
    end
    object btnRemove: TButton
      Left = 320
      Top = 50
      Width = 100
      Height = 25
      Caption = #31227#38500#25490#38500
      TabOrder = 2
      OnClick = btnRemoveClick
    end
    object btnCommit: TButton
      Left = 24
      Top = 60
      Width = 100
      Height = 25
      Caption = #25552#20132#25991#20214
      TabOrder = 3
      OnClick = btnCommitClick
    end
    object btnCommitDelete: TButton
      Left = 140
      Top = 60
      Width = 100
      Height = 25
      Caption = #25552#20132#21024#38500
      TabOrder = 4
      OnClick = btnCommitDeleteClick
    end
    object btnGetExclusions: TButton
      Left = 24
      Top = 100
      Width = 120
      Height = 25
      Caption = #33719#21462#25490#38500#21015#34920
      TabOrder = 5
      OnClick = btnGetExclusionsClick
    end
  end
  object pnlStatus: TPanel
    Left = 0
    Top = 140
    Width = 800
    Height = 460
    Align = alClient
    Caption = 'pnlStatus'
    TabOrder = 1
    object pnlCurrent: TPanel
      Left = 1
      Top = 1
      Width = 399
      Height = 458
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
        Height = 436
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
      Height = 458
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
        Height = 436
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
