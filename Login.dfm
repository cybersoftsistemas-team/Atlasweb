object TelaLogin: TTelaLogin
  Left = 0
  Top = 0
  Cursor = crHandPoint
  VertScrollBar.ParentColor = False
  VertScrollBar.Tracking = True
  ClientHeight = 715
  ClientWidth = 1075
  Caption = 'TelaLogin'
  Color = clWhite
  OnShow = UniLoginFormShow
  BorderStyle = bsNone
  WindowState = wsMaximized
  Position = poOwnerFormCenter
  OldCreateOrder = False
  OnKeyDown = UniLoginFormKeyDown
  MonitoredKeys.Keys = <>
  Movable = False
  Visible = True
  PageMode = True
  ClientEvents.ExtEvents.Strings = (
    
      'window.afterrender=function window.afterrender(sender, eOpts)'#13#10'{' +
      #13#10'  Ext.get(sender.id).el.setStyle("padding", 0);'#13#10'  Ext.get(sen' +
      'der.id).el.setStyle("border-width", 0);'#13#10'}')
  TextHeight = 15
  object UniContainerPanel1: TUniContainerPanel
    Left = 0
    Top = 0
    Width = 1075
    Height = 715
    Cursor = crArrow
    Hint = ''
    ParentColor = False
    Color = clWhite
    Align = alClient
    TabOrder = 0
    DesignSize = (
      1075
      715)
    object UniHTMLFrame1: TUniHTMLFrame
      Left = 0
      Top = 0
      Width = 1075
      Height = 715
      Cursor = crHandPoint
      Hint = ''
      Enabled = False
      Align = alClient
      ClientEvents.UniEvents.Strings = (
        
          'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
          '= '#39'video'#39';'#13#10'}')
    end
    object pLogin: TUniContainerPanel
      Left = 222
      Top = 114
      Width = 563
      Height = 455
      Cursor = crHandPoint
      Hint = ''
      ParentColor = False
      Color = clTeal
      Anchors = []
      ClientEvents.UniEvents.Strings = (
        
          'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
          '= '#39'CaixaLog'#39';'#13#10'}')
      TabOrder = 1
      DesignSize = (
        563
        455)
      object iLogoAtlas: TUniImage
        Left = 0
        Top = 0
        Width = 563
        Height = 224
        Hint = ''
        Margins.Left = 60
        Margins.Top = 15
        Margins.Right = 60
        Margins.Bottom = 0
        Center = True
        Proportional = True
        Align = alTop
        Transparent = True
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
            '= '#39'cybersoft-logo'#39';'#13#10'}')
        FitWidth = True
      end
      object UniLabel1: TUniLabel
        Left = 41
        Top = 224
        Width = 53
        Height = 22
        Hint = ''
        Caption = 'Login'
        ParentFont = False
        Font.Color = clWhite
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentColor = False
        Color = clNone
        TabOrder = 3
      end
      object cLogUser: TUniEdit
        AlignWithMargins = True
        Left = 39
        Top = 252
        Width = 486
        Height = 28
        Hint = ''
        BorderStyle = ubsInset
        Text = ''
        ParentFont = False
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Aril'
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 4
        EmptyText = 'Us'#250'ario'
        FieldLabelSeparator = ' '
        SelectOnFocus = True
        InputType = 'text'
        OnChange = CredenciaisAlteradas
        OnExit = cLogUserExit
      end
      object cLogSenha: TUniEdit
        AlignWithMargins = True
        Left = 39
        Top = 291
        Width = 486
        Height = 28
        Hint = ''
        PasswordChar = #186
        BorderStyle = ubsInset
        Text = ''
        ParentFont = False
        Font.Color = clWhite
        Font.Height = -24
        Font.Style = [fsBold]
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 5
        EmptyText = 'Senha'
        InputMask.MaskChar = ' '
        FieldLabelSeparator = ' '
      end
      object cEmpresa: TUniComboBox
        Left = 39
        Top = 331
        Width = 486
        Height = 28
        Hint = ''
        Enabled = False
        Style = csDropDownList
        Text = ''
        Anchors = [akLeft, akTop, akRight]
        ParentFont = False
        Font.Color = clWhite
        TabOrder = 6
        EmptyText = 'Empresa'
        IconItems = <>
      end
      object bEntrar: TUniBitBtn
        Left = 235
        Top = 374
        Width = 93
        Height = 36
        Hint = ''
        Caption = 'ENTRAR'
        Anchors = [akRight]
        TabOrder = 0
        Default = True
        Scale = bbsSmall
        IconPosition = ipButtonEdge
        Images = UniMainModule.imgBotoes
        OnClick = bEntrarClick
      end
      object lNomeComp: TUniLabel
        Left = 0
        Top = 432
        Width = 563
        Height = 23
        Hint = ''
        Visible = False
        Alignment = taCenter
        AutoSize = False
        Caption = 'lNomeComp'
        Align = alBottom
        ParentFont = False
        Font.Color = clSilver
        Font.Height = -12
        Font.Style = [fsBold]
        TabOrder = 7
      end
    end
  end
  object Clientes: TFDQuery
    Connection = UniMainModule.AtlasConect
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM Clientes')
    Left = 60
    Top = 177
  end
end
