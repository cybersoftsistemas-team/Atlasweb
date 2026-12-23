object fContainer: TfContainer
  Left = 0
  Top = 0
  Width = 1190
  Height = 935
  OnCreate = UniFrameCreate
  TabOrder = 0
  object pBarraNav: TUniPanel
    Left = 0
    Top = 0
    Width = 1190
    Height = 35
    Hint = ''
    Align = alTop
    TabOrder = 0
    ClientEvents.UniEvents.Strings = (
      
        'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
        '= '#39'Pasta'#39';'#13#10'}')
    BorderStyle = ubsNone
    Caption = ''
    Color = 5526569
    object Navega: TUniDBNavigator
      Left = 0
      Top = 0
      Width = 164
      Height = 35
      Hint = ''
      DataSource = dsContainer
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
      IconSet = icsFontAwesome
      Align = alLeft
      TabOrder = 7
    end
    object bAdicionar: TUniSpeedButton
      Left = 164
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Adicionar registro'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 0
      TabOrder = 0
      OnClick = bAdicionarClick
    end
    object bEditar: TUniSpeedButton
      Left = 205
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Editar registro'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 1
      TabOrder = 1
      OnClick = bEditarClick
    end
    object bExcluir: TUniSpeedButton
      Left = 246
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Excluir registro'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 2
      TabOrder = 2
      OnClick = bExcluirClick
    end
    object bSalvar: TUniSpeedButton
      Left = 287
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Salvar registro'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 4
      TabOrder = 3
      OnClick = bSalvarClick
    end
    object bCancelar: TUniSpeedButton
      Left = 328
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Cancelar altera'#231#245'es'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 3
      TabOrder = 4
      OnClick = bCancelarClick
    end
    object bSair: TUniSpeedButton
      Left = 369
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Fechar m'#243'dulo'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 7
      TabOrder = 6
      OnClick = bSairClick
    end
  end
  object Pasta: TUniPageControl
    Left = 0
    Top = 35
    Width = 1190
    Height = 900
    Hint = ''
    ActivePage = aFicha
    Align = alClient
    TabOrder = 1
    object aLista: TUniTabSheet
      Hint = ''
      Caption = 'Lista'
      object pBarraPesq: TUniPanel
        Left = 0
        Top = 0
        Width = 1182
        Height = 27
        Hint = ''
        Align = alTop
        TabOrder = 0
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
            '= '#39'BarraPesquisa'#39';'#13#10'}')
        BorderStyle = ubsNone
        Caption = ''
        Color = clNone
        object cPesquisa: TUniEdit
          Left = 0
          Top = 0
          Width = 520
          Height = 27
          Hint = ''
          BorderStyle = ubsInset
          Text = ''
          Align = alLeft
          TabOrder = 2
          EmptyText = 'Container / Processo / Documento de carga'
          ClearButton = True
          OnKeyDown = cPesquisaKeyDown
        end
        object bPesquisa: TUniSpeedButton
          Left = 520
          Top = 0
          Width = 25
          Height = 27
          Hint = 'Pesquisar registro'
          Caption = ''
          Align = alLeft
          ParentColor = False
          IconAlign = iaCenter
          Images = UniMainModule.imgBotoes
          ImageIndex = 10
          TabOrder = 0
          OnClick = bPesquisaClick
        end
      end
      object Grade: TUniDBGrid
        Left = 0
        Top = 27
        Width = 1182
        Height = 845
        Hint = ''
        DataSource = dsContainer
        Options = [dgTitles, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgAutoRefreshRow]
        ReadOnly = True
        LoadMask.Message = 'Loading data...'
        ForceFit = True
        StripeRows = False
        Align = alClient
        TabOrder = 1
        Columns = <
          item
            FieldName = 'Numero'
            Title.Alignment = taCenter
            Title.Caption = 'N'#250'mero'
            Title.Font.Style = [fsBold]
            Width = 124
            ReadOnly = True
          end
          item
            FieldName = 'Processo'
            Title.Alignment = taCenter
            Title.Caption = 'Processo'
            Title.Font.Style = [fsBold]
            Width = 94
            ReadOnly = True
          end
          item
            FieldName = 'Data_Entrada'
            Title.Alignment = taCenter
            Title.Caption = 'Data'
            Title.Font.Style = [fsBold]
            Width = 64
            Alignment = taCenter
            ReadOnly = True
            GroupHeader = 'ENTRADA'
          end
          item
            FieldName = 'Hora_Entrada'
            Title.Alignment = taCenter
            Title.Caption = 'Hora'
            Title.Font.Style = [fsBold]
            Width = 64
            Alignment = taCenter
            ReadOnly = True
            GroupHeader = 'ENTRADA'
          end
          item
            FieldName = 'Free_Time'
            Title.Alignment = taCenter
            Title.Caption = 'Free Time'
            Title.Font.Style = [fsBold]
            Width = 64
            ReadOnly = True
          end
          item
            FieldName = 'Tipo'
            Title.Alignment = taCenter
            Title.Caption = 'Tipo'
            Title.Font.Style = [fsBold]
            Width = 184
            ReadOnly = True
          end
          item
            FieldName = 'Tamanho'
            Title.Alignment = taCenter
            Title.Caption = 'Tamanho'
            Title.Font.Style = [fsBold]
            Width = 64
            ReadOnly = True
          end
          item
            FieldName = 'Armador'
            Title.Alignment = taCenter
            Title.Caption = 'Armador'
            Title.Font.Style = [fsBold]
            Width = 304
            ReadOnly = True
          end
          item
            FieldName = 'Terminal'
            Title.Alignment = taCenter
            Title.Caption = 'Terminal'
            Title.Font.Style = [fsBold]
            Width = 304
            ReadOnly = True
          end
          item
            FieldName = 'Data_Entrega'
            Title.Alignment = taCenter
            Title.Caption = 'Data'
            Title.Font.Style = [fsBold]
            Width = 64
            Alignment = taCenter
            ReadOnly = True
            GroupHeader = 'ENTREGA'
          end
          item
            FieldName = 'Hora_Entrega'
            Title.Alignment = taCenter
            Title.Caption = 'Hora'
            Title.Font.Style = [fsBold]
            Width = 64
            Alignment = taCenter
            ReadOnly = True
            GroupHeader = 'ENTREGA'
          end>
      end
    end
    object aFicha: TUniTabSheet
      Hint = ''
      Caption = 'Ficha'
      object Panel1: TUniPanel
        Left = 0
        Top = 0
        Width = 1182
        Height = 872
        Hint = ''
        AutoScroll = True
        Align = alClient
        TabOrder = 0
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
            '= '#39'Pasta'#39';'#13#10'}')
        Caption = ''
        DesignSize = (
          1182
          872)
        ScrollHeight = 872
        ScrollWidth = 1182
        object pFicha: TUniPanel
          Left = 121
          Top = 26
          Width = 570
          Height = 691
          Hint = ''
          Enabled = False
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'Dados do Container'
          Caption = ''
          object cProcesso: TUniDBLookupComboBox
            Left = 21
            Top = 45
            Width = 528
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Processo'
            ListSource = dsProcessos
            KeyField = 'Processo'
            ListFieldIndex = 0
            BorderStyle = ubsInset
            DataField = 'Processo'
            DataSource = dsContainer
            AnyMatch = True
            TabOrder = 0
            Color = clWindow
            FieldLabel = 'Processo'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            OnChange = cProcessoChange
          end
          object cNumero: TUniDBEdit
            Tag = 1
            Left = 21
            Top = 99
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Numero'
            DataSource = dsContainer
            TabOrder = 1
            FieldLabel = 'N'#186' container'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cTipoEmbarque: TUniDBComboBox
            Tag = 1
            Left = 21
            Top = 72
            Width = 528
            Height = 25
            Hint = ''
            ShowHint = True
            AnyMatch = True
            DataField = 'Tipo_Embarque'
            DataSource = dsContainer
            Items.Strings = (
              'A'#201'REO'
              'FCL'
              'LCL - INTEGRAL'
              'LCL - PARTE'
              'MAR'#205'TIMO'
              'OUTROS')
            TabOrder = 2
            FieldLabel = 'Tipo embarque'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            IconItems = <>
            OnExit = cTipoEmbarqueExit
          end
          object cConhecimento: TUniDBEdit
            Tag = 1
            Left = 21
            Top = 207
            Width = 528
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Conhecimento_Embarque'
            DataSource = dsContainer
            TabOrder = 3
            FieldLabel = 'Documento carga'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cTipo: TUniDBEdit
            Tag = 1
            Left = 21
            Top = 126
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Tipo'
            DataSource = dsContainer
            TabOrder = 4
            FieldLabel = 'Tipo'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cTamanho: TUniDBEdit
            Tag = 1
            Left = 287
            Top = 126
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Tamanho'
            DataSource = dsContainer
            TabOrder = 5
            FieldLabel = 'Tamanho'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cArmador: TUniDBEdit
            Tag = 1
            Left = 21
            Top = 153
            Width = 528
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Armador'
            DataSource = dsContainer
            TabOrder = 6
            FieldLabel = 'Armador'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cTerminal: TUniDBEdit
            Tag = 1
            Left = 21
            Top = 180
            Width = 528
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Terminal'
            DataSource = dsContainer
            TabOrder = 7
            FieldLabel = 'Terminal'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cData_Entrada: TUniDBDateTimePicker
            Tag = 1
            Left = 21
            Top = 261
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Data_Entrada'
            DataSource = dsContainer
            DateTime = 46307.000000000000000000
            DateFormat = 'dd/MM/yyyy'
            TimeFormat = 'HH:mm:ss'
            TabOrder = 8
            BorderStyle = ubsInset
            FieldLabel = 'Data entrada'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            OnExit = cFreeTimeExit
          end
          object cHora_Entrada: TUniDBEdit
            Tag = 1
            Left = 287
            Top = 261
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Hora_Entrada'
            DataSource = dsContainer
            TabOrder = 9
            InputType = 'time'
            FieldLabel = 'Hora entrada'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnExit = cHora_EntradaExit
          end
          object cPrevisao_SaidaData: TUniDBDateTimePicker
            Left = 21
            Top = 315
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Previsao_SaidaData'
            DataSource = dsContainer
            DateTime = 46307.000000000000000000
            DateFormat = 'dd/MM/yyyy'
            TimeFormat = 'HH:mm:ss'
            TabOrder = 10
            BorderStyle = ubsInset
            FieldLabel = 'Data sa'#237'da'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cHora_Saida: TUniDBEdit
            Left = 287
            Top = 315
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Previsao_SaidaHora'
            DataSource = dsContainer
            TabOrder = 11
            InputType = 'time'
            FieldLabel = 'Hora sa'#237'da'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cFreeTime: TUniDBEdit
            Tag = 1
            Left = 287
            Top = 99
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Free_Time'
            DataSource = dsContainer
            TabOrder = 12
            FieldLabel = 'Free time'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnExit = cFreeTimeExit
          end
          object cValorDemurrage: TUniDBEdit
            Tag = 1
            Left = 287
            Top = 396
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Valor_Demurrage'
            DataSource = dsContainer
            TabOrder = 13
            FieldLabel = 'Valor demurrage'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnChange = cValorDemurrageChange
          end
          object cTaxa: TUniDBEdit
            Left = 287
            Top = 423
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Taxa'
            DataSource = dsContainer
            TabOrder = 14
            FieldLabel = 'Taxa'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnChange = cValorDemurrageChange
          end
          object cArmazem: TUniDBLookupComboBox
            Tag = 1
            Left = 21
            Top = 234
            Width = 528
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'CNPJ;Nome'
            ListSource = dsArmazens
            KeyField = 'Codigo'
            ListFieldIndex = 1
            BorderStyle = ubsInset
            DataField = 'Armazem'
            DataSource = dsContainer
            AnyMatch = True
            TabOrder = 15
            Color = clWindow
            MatchFieldWidth = False
            FieldLabel = 'Armaz'#233'm'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cTransportadora_Entrada: TUniDBLookupComboBox
            Left = 21
            Top = 288
            Width = 528
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'CNPJ;Nome'
            ListSource = dsTransportadores
            KeyField = 'Codigo'
            ListFieldIndex = 1
            BorderStyle = ubsInset
            DataField = 'Transportadora_Entrada'
            DataSource = dsContainer
            AnyMatch = True
            TabOrder = 16
            Color = clWindow
            MatchFieldWidth = False
            FieldLabel = 'Transportadora entrada'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cTransportadora_Entrega: TUniDBLookupComboBox
            Left = 21
            Top = 369
            Width = 528
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'CNPJ;Nome'
            ListSource = dsTransportadores
            KeyField = 'Codigo'
            ListFieldIndex = 1
            BorderStyle = ubsInset
            DataField = 'Transportadora_Entrega'
            DataSource = dsContainer
            AnyMatch = True
            TabOrder = 17
            Color = clWindow
            MatchFieldWidth = False
            FieldLabel = 'Transportadora sa'#237'da'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cDataEntrega: TUniDBDateTimePicker
            Left = 21
            Top = 342
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Data_Entrega'
            DataSource = dsContainer
            DateTime = 46307.000000000000000000
            DateFormat = 'dd/MM/yyyy'
            TimeFormat = 'HH:mm:ss'
            TabOrder = 18
            BorderStyle = ubsInset
            FieldLabel = 'Data entrega'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            OnExit = cDataEntregaExit
          end
          object cHora_Entrega: TUniDBEdit
            Left = 287
            Top = 342
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Hora_Entrega'
            DataSource = dsContainer
            TabOrder = 19
            InputType = 'time'
            FieldLabel = 'Hora entrega'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cData_Pagamento: TUniDBDateTimePicker
            Left = 21
            Top = 396
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Data_Pagamento'
            DataSource = dsContainer
            DateTime = 46307.000000000000000000
            DateFormat = 'dd/MM/yyyy'
            TimeFormat = 'HH:mm:ss'
            TabOrder = 20
            BorderStyle = ubsInset
            FieldLabel = 'Data pagamento'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cObservacao: TUniDBMemo
            Left = 21
            Top = 612
            Width = 528
            Height = 58
            Hint = ''
            ShowHint = True
            DataField = 'Observacao'
            DataSource = dsContainer
            BorderStyle = ubsInset
            TabOrder = 21
            FieldLabel = 'Observa'#231#245'es'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cDemurrage: TUniEdit
            Left = 21
            Top = 423
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            BorderStyle = ubsInset
            Text = ''
            TabOrder = 23
            ReadOnly = True
            FieldLabel = 'Dias de demurrage'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cTotalME: TUniEdit
            Left = 21
            Top = 585
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            BorderStyle = ubsInset
            Text = ''
            TabOrder = 25
            ReadOnly = True
            FieldLabel = 'Total moeda estrangeira'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cTotalReal: TUniEdit
            Left = 287
            Top = 585
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            BorderStyle = ubsInset
            Alignment = taRightJustify
            Text = ''
            TabOrder = 24
            ReadOnly = True
            FieldLabel = 'Total em reais'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cEmpresa: TUniDBLookupComboBox
            Tag = 1
            Left = 21
            Top = 18
            Width = 528
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'CNPJ; Razao_Social;Unidade'
            ListSource = dsEmpresas
            KeyField = 'CNPJ'
            ListFieldIndex = 1
            BorderStyle = ubsInset
            DataField = 'Empresa'
            DataSource = dsContainer
            AnyMatch = True
            TabOrder = 26
            Color = clWindow
            FieldLabel = 'Empresa'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            OnChange = cProcessoChange
          end
          object cLacre: TUniDBEdit
            Tag = 1
            Left = 21
            Top = 450
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Lacre'
            DataSource = dsContainer
            TabOrder = 27
            FieldLabel = 'Lacre'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnExit = cFreeTimeExit
          end
          object cLacre_Adicional: TUniDBEdit
            Tag = 1
            Left = 287
            Top = 450
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Lacre_Adicional'
            DataSource = dsContainer
            TabOrder = 28
            FieldLabel = 'Lacre Adicional'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnExit = cFreeTimeExit
          end
          object cCodigo_ISO: TUniDBEdit
            Tag = 1
            Left = 21
            Top = 477
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Codigo_ISO'
            DataSource = dsContainer
            TabOrder = 29
            FieldLabel = 'C'#243'digo ISO'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnExit = cFreeTimeExit
          end
          object cTara: TUniDBEdit
            Tag = 1
            Left = 287
            Top = 477
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Tara'
            DataSource = dsContainer
            TabOrder = 30
            FieldLabel = 'Tara'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnChange = cValorDemurrageChange
          end
          object cPeso_Liquido: TUniDBEdit
            Tag = 1
            Left = 21
            Top = 504
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Peso_Liquido'
            DataSource = dsContainer
            TabOrder = 31
            FieldLabel = 'Peso L'#237'quido'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnChange = cValorDemurrageChange
          end
          object cPeso_Bruto: TUniDBEdit
            Tag = 1
            Left = 287
            Top = 504
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Peso_Bruto'
            DataSource = dsContainer
            TabOrder = 32
            FieldLabel = 'Peso Bruto'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnChange = cValorDemurrageChange
          end
          object cVolumes: TUniDBEdit
            Tag = 1
            Left = 287
            Top = 531
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Volumes'
            DataSource = dsContainer
            TabOrder = 33
            FieldLabel = 'Volumes'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnChange = cValorDemurrageChange
          end
          object cCubagem: TUniDBEdit
            Tag = 1
            Left = 21
            Top = 531
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Cubagem'
            DataSource = dsContainer
            TabOrder = 34
            FieldLabel = 'Cubagem'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnChange = cValorDemurrageChange
          end
          object cTemperatura: TUniDBEdit
            Tag = 1
            Left = 287
            Top = 558
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Temperatura'
            DataSource = dsContainer
            TabOrder = 35
            FieldLabel = 'Temperatura'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnChange = cValorDemurrageChange
          end
          object cEspecie: TUniDBEdit
            Tag = 1
            Left = 21
            Top = 558
            Width = 262
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Especie'
            DataSource = dsContainer
            TabOrder = 36
            FieldLabel = 'Esp'#233'cie'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnChange = cValorDemurrageChange
          end
        end
      end
    end
  end
  object Alerta: TUniSweetAlert
    Title = 'Title'
    ConfirmButtonText = 'OK'
    CancelButtonText = 'Cancel'
    Padding = 20
    Left = 118
    Top = 203
  end
  object Container: TFDQuery
    Active = True
    Connection = UniMainModule.Conecta
    SQL.Strings = (
      'select * from Container')
    Left = 47
    Top = 80
  end
  object Processos: TFDQuery
    Connection = UniMainModule.Conecta
    Left = 47
    Top = 183
  end
  object Armazens: TFDQuery
    Connection = UniMainModule.Conecta
    Left = 47
    Top = 288
    object ArmazensCodigo: TIntegerField
      FieldName = 'Codigo'
    end
    object ArmazensNome: TStringField
      FieldName = 'Nome'
      Size = 60
    end
    object ArmazensCNPJ: TStringField
      FieldName = 'CNPJ'
      Size = 14
    end
  end
  object Transportadores: TFDQuery
    Connection = UniMainModule.Conecta
    SQL.Strings = (
      'select Codigo, Nome, cnpj from Destinatarios')
    Left = 47
    Top = 395
  end
  object ttmp: TFDQuery
    Connection = UniMainModule.Conecta
    Left = 118
    Top = 83
  end
  object tContainer: TFDQuery
    Connection = UniMainModule.Conecta
    Left = 118
    Top = 144
  end
  object dsContainer: TDataSource
    DataSet = Container
    Left = 47
    Top = 131
  end
  object dsProcessos: TDataSource
    DataSet = Processos
    Left = 47
    Top = 234
  end
  object dsArmazens: TDataSource
    DataSet = Armazens
    Left = 47
    Top = 339
  end
  object dsTransportadores: TDataSource
    DataSet = Transportadores
    Left = 47
    Top = 446
  end
  object Empresas: TFDQuery
    Connection = UniMainModule.Conecta
    SQL.Strings = (
      'select Razao_Social'
      '      ,CNPJ'
      
        '      ,Unidade = case when isnull(Filial, 0) = 0 then '#39'MATRIZ'#39' e' +
        'lse '#39'FILIAL '#39'+cast(Filial as char(3)) end'
      '      ,Fechamento_Financeiro'
      '      ,Estado'
      'from  Empresas'
      'order by CNPJ, Filial')
    Left = 48
    Top = 497
  end
  object dsEmpresas: TDataSource
    DataSet = Empresas
    Left = 48
    Top = 548
  end
end
