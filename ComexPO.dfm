object fComexPO: TfComexPO
  Left = 0
  Top = 0
  Width = 1178
  Height = 868
  OnCreate = uniFrameCreate
  OnDestroy = uniFrameDestroy
  Font.Name = 'MS Sans Serif'
  TabOrder = 0
  object Pasta: TUniPageControl
    Left = 0
    Top = 35
    Width = 1178
    Height = 833
    Hint = ''
    ActivePage = pDados
    Align = alClient
    TabOrder = 0
    object pLista: TUniTabSheet
      Hint = ''
      Caption = 'Lista'
      object Grade: TUniDBGrid
        Left = 0
        Top = 27
        Width = 1170
        Height = 778
        Hint = ''
        TitleFont.Name = 'MS Sans Serif'
        DataSource = dsPO
        Options = [dgTitles, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        LoadMask.Message = 'Loading data...'
        ForceFit = True
        TrackOver = False
        Align = alClient
        Font.Height = -13
        Font.Name = 'Calibri'
        ParentFont = False
        TabOrder = 0
        Columns = <
          item
            FieldName = 'Numero'
            Title.Alignment = taCenter
            Title.Caption = 'PO N'#186
            Title.Font.Style = [fsBold]
            Width = 116
            Font.Name = 'Calibri'
          end
          item
            FieldName = 'Data'
            Title.Alignment = taCenter
            Title.Caption = 'DATA'
            Title.Font.Style = [fsBold]
            Width = 90
            Font.Name = 'Calibri'
            Alignment = taCenter
          end
          item
            FieldName = 'Processo'
            Title.Alignment = taCenter
            Title.Caption = 'PROCESSO'
            Title.Font.Style = [fsBold]
            Width = 140
            Font.Name = 'Calibri'
          end
          item
            FieldName = 'Cliente_Nome'
            Title.Alignment = taCenter
            Title.Caption = 'CLIENTE'
            Title.Font.Style = [fsBold]
            Width = 300
            Font.Name = 'Calibri'
          end
          item
            FieldName = 'Exportador_Nome'
            Title.Alignment = taCenter
            Title.Caption = 'FORNECEDOR'
            Title.Font.Style = [fsBold]
            Width = 300
            Font.Name = 'Calibri'
          end>
      end
      object pBarraPesq: TUniPanel
        Left = 0
        Top = 0
        Width = 1170
        Height = 27
        Hint = ''
        Align = alTop
        TabOrder = 1
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'BarraPesquisa'#39';'#13#10'}')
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
          TabOrder = 1
          EmptyText = 'Pesquisar'
        end
        object bPesquisa: TUniSpeedButton
          Left = 520
          Top = 0
          Width = 25
          Height = 27
          Hint = ''
          Caption = ''
          Align = alLeft
          ParentColor = False
          IconAlign = iaCenter
          Images = UniMainModule.imgBotoes
          ImageIndex = 10
          TabOrder = 2
          OnClick = bPesquisaClick
        end
      end
    end
    object pDados: TUniTabSheet
      Hint = ''
      Caption = 'Capa do (PO)'
      DesignSize = (
        1170
        805)
      object pFicha: TUniPanel
        Left = 132
        Top = 21
        Width = 616
        Height = 555
        Hint = ''
        Enabled = False
        ShowHint = True
        ParentShowHint = False
        Anchors = [akTop]
        TabOrder = 0
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Ficha'#39';'#13#10'}')
        ScreenMask.Color = clBlack
        ScreenMask.Opacity = 1.000000000000000000
        BorderStyle = ubsSolid
        TitleAlign = taCenter
        Title = 'DADOS GERAIS'
        Caption = ''
        ParentAlignmentControl = False
        object cPO: TUniDBEdit
          Left = 12
          Top = 38
          Width = 350
          Height = 25
          Hint = ''
          Enabled = False
          ShowHint = True
          DataField = 'Numero'
          DataSource = dsPO
          CharCase = ecUpperCase
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          TabOrder = 1
          ClearButton = True
          FieldLabel = 'PO N'#186
          FieldLabelSeparator = ' '
          BorderStyle = ubsInset
        end
        object cProcesso: TUniDBEdit
          Left = 12
          Top = 65
          Width = 350
          Height = 25
          Hint = ''
          ShowHint = True
          DataField = 'Processo'
          DataSource = dsPO
          CharCase = ecUpperCase
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          TabOrder = 2
          ClearButton = True
          FieldLabel = 'Processo'
          FieldLabelSeparator = ' '
          SelectOnFocus = True
          BorderStyle = ubsInset
        end
        object cRequis: TUniDBEdit
          Left = 12
          Top = 254
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          DataField = 'Requisitante'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          TabOrder = 9
          ClearButton = True
          FieldLabel = 'Requisitante'
          FieldLabelSeparator = ' '
          SelectOnFocus = True
          BorderStyle = ubsInset
        end
        object DBMemo1: TUniDBMemo
          Left = 12
          Top = 443
          Width = 592
          Height = 72
          Hint = ''
          ShowHint = True
          DataField = 'Observacao'
          DataSource = dsPO
          BorderStyle = ubsInset
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          TabOrder = 17
          ClearButton = True
          FieldLabel = 'Observa'#231#227'o'
          FieldLabelSeparator = ' '
        end
        object cData: TUniDBDateTimePicker
          Left = 12
          Top = 119
          Width = 350
          Height = 25
          Hint = ''
          ShowHint = True
          DataField = 'Data'
          DataSource = dsPO
          DateTime = 46140.000000000000000000
          DateFormat = 'dd/MM/yyyy'
          TimeFormat = 'HH:mm:ss'
          TabOrder = 4
          ParentFont = False
          Font.Color = clBlack
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ClearButton = True
          BorderStyle = ubsInset
          FieldLabel = 'Data'
          FieldLabelSeparator = ' '
        end
        object cExportador: TUniDBLookupComboBox
          Left = 12
          Top = 200
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          ListField = 'Codigo; Nome'
          ListSource = dsExportadores
          KeyField = 'Codigo'
          ListFieldIndex = 0
          BorderStyle = ubsInset
          ClearButton = True
          DataField = 'Exportador'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          AnyMatch = True
          TabOrder = 7
          Color = clWindow
          FieldLabel = 'Exportador'
          FieldLabelSeparator = ' '
          ForceSelection = True
          Style = csDropDown
        end
        object cCondCambio: TUniDBLookupComboBox
          Left = 12
          Top = 308
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          ListField = 'Codigo;Descricao'
          ListSource = dsCondicaoCambial
          KeyField = 'Codigo'
          ListFieldIndex = 0
          BorderStyle = ubsInset
          ClearButton = True
          DataField = 'Condicao_Cambial'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          AnyMatch = True
          TabOrder = 11
          Color = clWindow
          FieldLabel = 'Condi'#231#227'o C'#226'mbial'
          FieldLabelSeparator = ' '
          ForceSelection = True
          Style = csDropDown
        end
        object cLocalEmb: TUniDBComboBox
          Left = 12
          Top = 362
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          AnyMatch = True
          DataField = 'Local_Embarque'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Sorted = True
          TabOrder = 13
          FieldLabel = 'Local de Embarque'
          FieldLabelSeparator = ' '
          ClearButton = True
          IconItems = <>
        end
        object cLocalEnt: TUniDBComboBox
          Left = 12
          Top = 389
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          AnyMatch = True
          DataField = 'Local_Entrega'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Sorted = True
          TabOrder = 14
          FieldLabel = 'Local de Entrega'
          FieldLabelSeparator = ' '
          ClearButton = True
          IconItems = <>
        end
        object cMoeda: TUniDBLookupComboBox
          Left = 12
          Top = 416
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          ListField = 'Codigo;Nome'
          ListSource = dsMoedas
          KeyField = 'Codigo'
          ListFieldIndex = 0
          BorderStyle = ubsInset
          ClearButton = True
          DataField = 'Moeda'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          AnyMatch = True
          TabOrder = 15
          Color = clWindow
          FieldLabel = 'Moeda'
          FieldLabelSeparator = ' '
          ForceSelection = True
          Style = csDropDown
        end
        object cPais: TUniDBLookupComboBox
          Left = 12
          Top = 227
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          ListField = 'Codigo; Nome'
          ListSource = dsPaises
          KeyField = 'Codigo'
          ListFieldIndex = 0
          BorderStyle = ubsInset
          ClearButton = True
          DataField = 'Pais_Origem'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          AnyMatch = True
          TabOrder = 8
          Color = clWindow
          FieldLabel = 'Pa'#237's de Origem'
          FieldLabelSeparator = ' '
          ForceSelection = True
          Style = csDropDown
        end
        object cModalidade: TUniDBLookupComboBox
          Left = 12
          Top = 92
          Width = 350
          Height = 25
          Hint = ''
          ShowHint = True
          ListField = 'Codigo;Descricao'
          ListSource = dsModalidades
          KeyField = 'Codigo'
          ListFieldIndex = 1
          BorderStyle = ubsInset
          ClearButton = True
          DataField = 'Modalidade'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          AnyMatch = True
          TabOrder = 3
          Color = clWindow
          FieldLabel = 'Modalidade'
          FieldLabelSeparator = ' '
          ForceSelection = True
          Style = csDropDown
          OnChange = cModalidadeChange
        end
        object cCliente: TUniDBLookupComboBox
          Left = 12
          Top = 173
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          ListField = 'Codigo; Nome'
          ListSource = dsClientes
          KeyField = 'Codigo'
          ListFieldIndex = 0
          BorderStyle = ubsInset
          ClearButton = True
          DataField = 'Cliente'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          AnyMatch = True
          TabOrder = 6
          Color = clWindow
          FieldLabel = 'Cliente'
          FieldLabelSeparator = ' '
          ForceSelection = True
          Style = csDropDown
          OnChange = cClienteChange
        end
        object cVia: TUniDBLookupComboBox
          Left = 12
          Top = 335
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          ListField = 'Descricao'
          ListSource = dsViaTransporte
          KeyField = 'Codigo'
          ListFieldIndex = 0
          BorderStyle = ubsInset
          ClearButton = True
          DataField = 'Via_Transporte'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          AnyMatch = True
          TabOrder = 12
          Color = clWindow
          FieldLabel = 'Via de Transporte'
          FieldLabelSeparator = ' '
          ForceSelection = True
          Style = csDropDown
        end
        object cTipo_Mercadoria: TUniDBLookupComboBox
          Left = 12
          Top = 281
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          ListField = 'Codigo;Descricao'
          ListSource = dsTipoProduto
          KeyField = 'Codigo'
          ListFieldIndex = 1
          BorderStyle = ubsInset
          ClearButton = True
          DataField = 'Tipo_Mercadoria'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          AnyMatch = True
          TabOrder = 10
          Color = clWindow
          FieldLabel = 'Tipo Mercadoria'
          FieldLabelSeparator = ' '
          ForceSelection = True
          Style = csDropDown
        end
        object cTotal: TUniFormattedNumberEdit
          Left = 12
          Top = 517
          Width = 228
          Height = 25
          Hint = ''
          ShowHint = True
          BorderStyle = ubsInset
          Alignment = taRightJustify
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          TabOrder = 16
          TabStop = False
          Color = 16762566
          ReadOnly = True
          FieldLabel = 'Total'
          FieldLabelSeparator = ' '
          DecimalSeparator = ','
          ThousandSeparator = '.'
        end
        object cEmpresa: TUniDBLookupComboBox
          Left = 12
          Top = 11
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          ListField = 'Razao_Social;Filial'
          ListSource = dsEmpresas
          KeyField = 'CNPJ'
          ListFieldIndex = 1
          BorderStyle = ubsInset
          DataField = 'Empresa'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          TabOrder = 0
          Color = clWindow
          FieldLabel = 'Empresa'
          FieldLabelSeparator = ' '
          ForceSelection = True
        end
        object cINCOTERMS: TUniDBLookupComboBox
          Left = 12
          Top = 146
          Width = 592
          Height = 25
          Hint = ''
          ShowHint = True
          ListField = 'Codigo;Descricao'
          ListSource = dsINCOTERMS
          KeyField = 'Codigo'
          ListFieldIndex = 0
          BorderStyle = ubsInset
          ClearButton = True
          DataField = 'INCOTERMS'
          DataSource = dsPO
          ParentFont = False
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          AnyMatch = True
          TabOrder = 5
          Color = clWindow
          FieldLabel = 'INCOTERMS'
          FieldLabelSeparator = ' '
          ForceSelection = True
          Style = csDropDown
          OnChange = cClienteChange
        end
      end
    end
    object pProdutos: TUniTabSheet
      Hint = ''
      ImageIndex = 1
      Caption = 'Itens'
      DesignSize = (
        1170
        805)
      object UniPanel1: TUniPanel
        Left = 36
        Top = 19
        Width = 813
        Height = 590
        Hint = ''
        ShowHint = True
        ParentShowHint = False
        Anchors = [akTop]
        TabOrder = 0
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Ficha'#39';'#13#10'}')
        ScreenMask.Color = clBlack
        ScreenMask.Opacity = 1.000000000000000000
        BorderStyle = ubsSolid
        TitleAlign = taCenter
        Title = 'DADOS GERAIS'
        Caption = ''
        ParentAlignmentControl = False
        object Grade2: TUniDBGrid
          AlignWithMargins = True
          Left = 3
          Top = 199
          Width = 807
          Height = 316
          Hint = ''
          ShowHint = True
          TitleFont.Color = clBlue
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = [fsBold]
          DataSource = dsPOItens
          Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgTabs, dgCancelOnExit]
          ReadOnly = True
          WebOptions.Paged = False
          LoadMask.Message = 'Loading data...'
          ForceFit = True
          BorderStyle = ubsInset
          Align = alClient
          Font.Height = -13
          Font.Name = 'Calibri'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          ParentColor = False
          Color = clWhite
          Columns = <
            item
              FieldName = 'Item'
              Title.Alignment = taCenter
              Title.Caption = 'Item'
              Title.Font.Style = [fsBold]
              Width = 34
              Font.Name = 'Calibri'
              Font.Style = [fsBold]
              ForceStringFormat = True
              ReadOnly = True
              DisplayFormat = '0000'
            end
            item
              FieldName = 'Codigo_Mercadoria'
              Title.Alignment = taCenter
              Title.Caption = 'C'#243'digo'
              Title.Font.Style = [fsBold]
              Width = 68
              Font.Name = 'Calibri'
              Font.Style = [fsBold]
              ReadOnly = True
            end
            item
              FieldName = 'Descricao'
              Title.Alignment = taCenter
              Title.Caption = 'Descri'#231#227'o'
              Title.Font.Style = [fsBold]
              Width = 346
              Font.Name = 'Calibri'
              Font.Style = [fsBold]
              ForceStringFormat = True
              ReadOnly = True
              MemoOptions.ConvertNewLineToBreak = True
              DisplayMemo = True
            end
            item
              FieldName = 'NCM'
              Title.Alignment = taCenter
              Title.Caption = 'NCM'
              Title.Font.Style = [fsBold]
              Width = 60
              Font.Name = 'Calibri'
              Font.Style = [fsBold]
              ReadOnly = True
            end
            item
              FieldName = 'Quantidade'
              Title.Alignment = taCenter
              Title.Caption = 'Quantidade'
              Title.Font.Style = [fsBold]
              Width = 99
              Font.Name = 'Calibri'
              Font.Style = [fsBold]
              ReadOnly = True
            end
            item
              FieldName = 'Valor_Unitario'
              Title.Alignment = taCenter
              Title.Caption = 'Valor'
              Title.Font.Style = [fsBold]
              Width = 89
              Font.Name = 'Calibri'
              Font.Style = [fsBold]
              ReadOnly = True
            end
            item
              FieldName = 'Total'
              Title.Alignment = taCenter
              Title.Caption = 'Total'
              Title.Font.Style = [fsBold]
              Width = 100
              Font.Name = 'Calibri'
              Font.Style = [fsBold]
              ReadOnly = True
            end>
        end
        object pFichaItem: TUniContainerPanel
          Left = 0
          Top = 0
          Width = 813
          Height = 196
          Hint = ''
          Enabled = False
          ShowHint = True
          ParentColor = False
          Align = alTop
          TabOrder = 2
          object cQtde: TUniDBEdit
            Left = 10
            Top = 118
            Width = 228
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Quantidade'
            DataSource = dsPOItens
            CharCase = ecUpperCase
            ParentFont = False
            Font.Color = clBlack
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            TabOrder = 4
            ClearButton = True
            FieldLabel = 'Quantidade'
            FieldLabelWidth = 80
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cValor: TUniDBEdit
            Left = 10
            Top = 145
            Width = 228
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Valor_Unitario'
            DataSource = dsPOItens
            CharCase = ecUpperCase
            ParentFont = False
            Font.Color = clBlack
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            TabOrder = 5
            ClearButton = True
            FieldLabel = 'Valor Unit'#225'rio'
            FieldLabelWidth = 80
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cProduto: TUniDBLookupComboBox
            Left = 10
            Top = 64
            Width = 783
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Codigo;Descricao_Reduzida'
            ListSource = dsProdutos
            KeyField = 'Codigo'
            ListFieldIndex = 1
            BorderStyle = ubsInset
            ClearButton = True
            DataField = 'Codigo_Mercadoria'
            DataSource = dsPOItens
            ParentFont = False
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            AnyMatch = True
            TabOrder = 1
            Color = clWindow
            FieldLabel = 'Produto'
            FieldLabelWidth = 80
            ForceSelection = True
            NormalizeString = True
            Style = csDropDown
          end
          object cQuantidade_Unidade: TUniDBEdit
            Left = 10
            Top = 91
            Width = 228
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Quantidade_Unidade'
            DataSource = dsPOItens
            CharCase = ecUpperCase
            ParentFont = False
            Font.Color = clBlack
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            TabOrder = 2
            TabStop = False
            Color = 16762566
            ReadOnly = True
            ClearButton = True
            FieldLabel = 'Qtde.p/Unidade'
            FieldLabelWidth = 80
            FieldLabelSeparator = ' '
            BorderStyle = ubsInset
          end
          object cQuantidade_Volumes: TUniDBEdit
            Left = 243
            Top = 91
            Width = 228
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Quantidade_Volumes'
            DataSource = dsPOItens
            CharCase = ecUpperCase
            ParentFont = False
            Font.Color = clBlack
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            TabOrder = 3
            TabStop = False
            Color = 16762566
            ReadOnly = True
            ClearButton = True
            FieldLabel = 'Volumes'
            FieldLabelWidth = 80
            FieldLabelSeparator = ' '
            BorderStyle = ubsInset
          end
          object DBEdit3: TUniDBEdit
            Left = 10
            Top = 9
            Width = 228
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Numero'
            DataSource = dsPO
            CharCase = ecUpperCase
            ParentFont = False
            Font.Color = clBlack
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            TabOrder = 0
            TabStop = False
            Color = 16762566
            ReadOnly = True
            FieldLabel = 'PO N'#186
            FieldLabelWidth = 80
            FieldLabelSeparator = ' '
            BorderStyle = ubsInset
          end
          object cFabricante: TUniDBLookupComboBox
            Left = 10
            Top = 37
            Width = 783
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Codigo;Nome'
            ListSource = dsFabricantes
            KeyField = 'Codigo'
            ListFieldIndex = 1
            BorderStyle = ubsInset
            ClearButton = True
            DataField = 'Fabricante'
            DataSource = dsPOItens
            ParentFont = False
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            AnyMatch = True
            TabOrder = 7
            Color = clWindow
            FieldLabel = 'Fabricante'
            FieldLabelWidth = 80
            ForceSelection = True
            NormalizeString = True
            Style = csDropDown
          end
        end
        object UniContainerPanel2: TUniContainerPanel
          Left = 0
          Top = 518
          Width = 813
          Height = 72
          Hint = ''
          ShowHint = True
          ParentColor = False
          Align = alBottom
          TabOrder = 3
          object UniContainerPanel1: TUniContainerPanel
            Left = 0
            Top = 0
            Width = 813
            Height = 31
            Hint = ''
            ShowHint = True
            ParentColor = False
            Align = alClient
            TabOrder = 1
            object cItensValor: TUniFormattedNumberEdit
              AlignWithMargins = True
              Left = 454
              Top = 3
              Width = 200
              Height = 25
              Hint = ''
              ShowHint = True
              BorderStyle = ubsInset
              Alignment = taRightJustify
              ParentFont = False
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              Align = alRight
              TabOrder = 1
              TabStop = False
              ReadOnly = True
              ClientEvents.Enabled = False
              FieldLabel = 'Valor Total'
              FieldLabelWidth = 60
              FieldLabelSeparator = ' '
              DecimalSeparator = ','
              ThousandSeparator = '.'
            end
            object cItensQtde: TUniFormattedNumberEdit
              AlignWithMargins = True
              Left = 660
              Top = 3
              Width = 143
              Height = 25
              Hint = ''
              Margins.Right = 10
              ShowHint = True
              BorderStyle = ubsInset
              Alignment = taRightJustify
              ParentFont = False
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              Align = alRight
              TabOrder = 2
              TabStop = False
              ReadOnly = True
              ClientEvents.Enabled = False
              FieldLabel = 'Itens'
              FieldLabelWidth = 60
              FieldLabelSeparator = ' '
              DecimalPrecision = 0
              DecimalSeparator = ','
              ThousandSeparator = '.'
            end
          end
          object uComexDUIMP: TUniPanel
            AlignWithMargins = True
            Left = 3
            Top = 34
            Width = 807
            Height = 35
            Hint = ''
            ShowHint = True
            Align = alBottom
            TabOrder = 2
            BorderStyle = ubsInset
            Caption = ''
            object Navegaitens: TUniDBNavigator
              Left = 1
              Top = 1
              Width = 160
              Height = 33
              Cursor = crHandPoint
              Hint = ''
              ShowHint = True
              ParentShowHint = False
              DataSource = dsPOItens
              VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
              ConfirmDelete = False
              IconSet = icsFontAwesome
              Align = alLeft
              TabOrder = 0
            end
            object bAddItem: TUniSpeedButton
              Left = 161
              Top = 1
              Width = 41
              Height = 33
              Hint = 'Adicionar novo registro.'
              ShowHint = True
              Caption = ''
              Align = alLeft
              ParentColor = False
              IconAlign = iaCenter
              Images = UniMainModule.imgBotoes
              ImageIndex = 0
              TabOrder = 2
              OnClick = bAddItemClick
            end
            object bEditItem: TUniSpeedButton
              Left = 202
              Top = 1
              Width = 41
              Height = 33
              Hint = 'Editar registro corrente.'
              ShowHint = True
              Caption = ''
              Align = alLeft
              ParentColor = False
              IconAlign = iaCenter
              Images = UniMainModule.imgBotoes
              ImageIndex = 1
              TabOrder = 3
              OnClick = bEditItemClick
            end
            object bExcItem: TUniSpeedButton
              Left = 243
              Top = 1
              Width = 41
              Height = 33
              Hint = 'Excluir reegistro corrente.'
              ShowHint = True
              Caption = ''
              Align = alLeft
              ParentColor = False
              IconAlign = iaCenter
              Images = UniMainModule.imgBotoes
              ImageIndex = 2
              TabOrder = 4
              OnClick = bExcItemClick
            end
            object bCancItem: TUniSpeedButton
              Left = 325
              Top = 1
              Width = 41
              Height = 33
              Hint = 'Cancelar modifica'#231#245'es feitas no registro corrente.'
              ShowHint = True
              Caption = ''
              Align = alLeft
              ParentColor = False
              IconAlign = iaCenter
              Images = UniMainModule.imgBotoes
              ImageIndex = 3
              TabOrder = 5
              OnClick = bCancItemClick
            end
            object bSalvarItem: TUniSpeedButton
              Left = 284
              Top = 1
              Width = 41
              Height = 33
              Hint = 'Salva o registro corrente.'
              ShowHint = True
              Caption = ''
              Align = alLeft
              ParentColor = False
              IconAlign = iaCenter
              Images = UniMainModule.imgBotoes
              ImageIndex = 4
              TabOrder = 6
              OnClick = bSalvarItemClick
            end
          end
        end
      end
    end
  end
  object pBarraNav: TUniPanel
    Left = 0
    Top = 0
    Width = 1178
    Height = 35
    Hint = ''
    Align = alTop
    TabOrder = 1
    ClientEvents.UniEvents.Strings = (
      
        'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
        '= '#39'Pasta'#39';'#13#10'}')
    BorderStyle = ubsNone
    Caption = ''
    Color = 5526569
    object Navega: TUniDBNavigator
      Left = 0
      Top = 0
      Width = 160
      Height = 35
      Cursor = crHandPoint
      Hint = ''
      DataSource = dsPO
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
      ConfirmDelete = False
      IconSet = icsFontAwesome
      Align = alLeft
      TabOrder = 1
    end
    object bAdicionar: TUniSpeedButton
      Left = 160
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Adicionar novo registro.'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 0
      TabOrder = 2
      OnClick = bAdicionarClick
    end
    object bEditar: TUniSpeedButton
      Left = 201
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Editar registro corrente.'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 1
      TabOrder = 3
      OnClick = bEditarClick
    end
    object bExcluir: TUniSpeedButton
      Left = 242
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Excluir reegistro corrente.'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 2
      TabOrder = 4
      OnClick = bExcluirClick
    end
    object bCancelar: TUniSpeedButton
      Left = 324
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Cancelar modifica'#231#245'es feitas no registro corrente.'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 3
      TabOrder = 6
      OnClick = bCancelarClick
    end
    object bSalvar: TUniSpeedButton
      Left = 283
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Salva o registro corrente.'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 4
      TabOrder = 5
      OnClick = bSalvarClick
    end
    object bFechar: TUniSpeedButton
      Left = 472
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Fecha a tela de cadastro atual.'
      Caption = ''
      Align = alLeft
      ParentColor = False
      IconAlign = iaCenter
      Images = UniMainModule.imgBotoes
      ImageIndex = 7
      TabOrder = 7
      OnClick = bFecharClick
    end
    object bImprimir: TUniButton
      Left = 406
      Top = 0
      Width = 66
      Height = 35
      Hint = ''
      Caption = 'Im&primir'
      Align = alLeft
      TabOrder = 8
      OnClick = bImprimirClick
    end
    object bArq: TUniButton
      Left = 365
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Importar Planilha Excel'
      ShowHint = True
      ParentShowHint = False
      Caption = ''
      Align = alLeft
      TabOrder = 9
      ScaleButton = False
      Images = UniMainModule.imgBotoes
      ImageIndex = 9
      IconAlign = iaCenter
      OnClick = bArqClick
    end
  end
  object tTemp: TFDQuery
    Connection = UniMainModule.Conecta
    Left = 435
    Top = 129
  end
  object Alerta: TUniSweetAlert
    Title = ' '
    Text = 'Alerta !'
    ConfirmButtonText = 'OK'
    CancelButtonText = 'Cancelar'
    Width = 400
    Padding = 20
    Left = 591
    Top = 3
  end
  object PO: TFDQuery
    AfterPost = POAfterPost
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    UpdateOptions.KeyFields = 'Registro'
    SQL.Strings = (
      'select *'
      'from PO '
      'order by Data')
    Left = 39
    Top = 129
    object PORegistro: TIntegerField
      FieldName = 'Registro'
      Origin = 'Registro'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object PONumero: TStringField
      FieldName = 'Numero'
      Origin = 'Numero'
      Size = 15
    end
    object POProcesso: TStringField
      FieldName = 'Processo'
      Origin = 'Processo'
      Size = 15
    end
    object POExportador: TSmallintField
      FieldName = 'Exportador'
      Origin = 'Exportador'
    end
    object PORequisitante: TStringField
      FieldName = 'Requisitante'
      Origin = 'Requisitante'
      Size = 60
    end
    object POVia_Transporte: TSmallintField
      FieldName = 'Via_Transporte'
      Origin = 'Via_Transporte'
    end
    object POLocal_Embarque: TStringField
      FieldName = 'Local_Embarque'
      Origin = 'Local_Embarque'
      Size = 50
    end
    object POLocal_Entrega: TStringField
      FieldName = 'Local_Entrega'
      Origin = 'Local_Entrega'
      Size = 50
    end
    object POINCOTERMS: TStringField
      FieldName = 'INCOTERMS'
      Origin = 'INCOTERMS'
      FixedChar = True
      Size = 3
    end
    object POCondicao_Cambial: TSmallintField
      FieldName = 'Condicao_Cambial'
      Origin = 'Condicao_Cambial'
    end
    object POMoeda: TSmallintField
      FieldName = 'Moeda'
      Origin = 'Moeda'
    end
    object POObservacao: TMemoField
      FieldName = 'Observacao'
      Origin = 'Observacao'
      BlobType = ftMemo
    end
    object POEmpresa: TStringField
      FieldName = 'Empresa'
      Origin = 'Empresa'
      Size = 14
    end
    object POPais_Origem: TStringField
      FieldName = 'Pais_Origem'
      Origin = 'Pais_Origem'
      Size = 4
    end
    object POResponsavel: TStringField
      FieldName = 'Responsavel'
      Origin = 'Responsavel'
      Size = 15
    end
    object POCliente: TSmallintField
      FieldName = 'Cliente'
      Origin = 'Cliente'
    end
    object POTipo_Mercadoria: TSmallintField
      FieldName = 'Tipo_Mercadoria'
      Origin = 'Tipo_Mercadoria'
    end
    object POExportador_Nome: TStringField
      FieldKind = fkLookup
      FieldName = 'Exportador_Nome'
      LookupDataSet = Exportadores
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Nome'
      KeyFields = 'Exportador'
      Size = 60
      Lookup = True
    end
    object POCliente_Nome: TStringField
      FieldKind = fkLookup
      FieldName = 'Cliente_Nome'
      LookupDataSet = Clientes
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Nome'
      KeyFields = 'Cliente'
      Size = 60
      Lookup = True
    end
    object POModalidade: TSmallintField
      FieldName = 'Modalidade'
      Origin = 'Modalidade'
    end
    object POData: TDateField
      FieldName = 'Data'
      Origin = 'Data'
    end
  end
  object dsPO: TDataSource
    DataSet = PO
    Left = 39
    Top = 182
  end
  object Produtos: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM Produtos')
    Left = 39
    Top = 235
  end
  object dsProdutos: TDataSource
    DataSet = Produtos
    Left = 39
    Top = 288
  end
  object Empresas: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'select CNPJ, Razao_Social from Empresas')
    Left = 39
    Top = 341
  end
  object dsEmpresas: TDataSource
    DataSet = Empresas
    Left = 39
    Top = 394
  end
  object Exportadores: TFDQuery
    Active = True
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'select Codigo, Nome from Destinatarios where Exportador = 1')
    Left = 39
    Top = 554
  end
  object dsExportadores: TDataSource
    DataSet = Exportadores
    Left = 39
    Top = 607
  end
  object Clientes: TFDQuery
    Active = True
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'select Codigo, Nome from Destinatarios where Cliente = 1')
    Left = 361
    Top = 129
  end
  object dsClientes: TDataSource
    DataSet = Clientes
    Left = 361
    Top = 182
  end
  object CondicaoCambial: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM CondicaoCambial')
    Left = 137
    Top = 235
  end
  object dsCondicaoCambial: TDataSource
    DataSet = CondicaoCambial
    Left = 137
    Top = 288
  end
  object INCOTERMS: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM INCOTERMS')
    Left = 137
    Top = 341
  end
  object dsINCOTERMS: TDataSource
    DataSet = INCOTERMS
    Left = 137
    Top = 394
  end
  object Moedas: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT Codigo, Nome, Simbolo'
      'FROM Moedas')
    Left = 137
    Top = 448
  end
  object dsMoedas: TDataSource
    DataSet = Moedas
    Left = 137
    Top = 501
  end
  object Paises: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM Paises')
    Left = 137
    Top = 554
  end
  object dsPaises: TDataSource
    DataSet = Paises
    Left = 137
    Top = 607
  end
  object Modalidades: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM TiposProcesso')
    Left = 247
    Top = 129
  end
  object dsModalidades: TDataSource
    DataSet = Modalidades
    Left = 247
    Top = 182
  end
  object ViaTransporte: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM ViaTransporte')
    Left = 247
    Top = 235
  end
  object dsViaTransporte: TDataSource
    DataSet = ViaTransporte
    Left = 247
    Top = 288
  end
  object TipoProduto: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM TipoItem')
    Left = 247
    Top = 341
  end
  object dsTipoProduto: TDataSource
    DataSet = TipoProduto
    Left = 247
    Top = 394
  end
  object ProcessosHistorico: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM ProcessosHistorico')
    Left = 247
    Top = 448
  end
  object dsProcessosHistorico: TDataSource
    DataSet = ProcessosHistorico
    Left = 247
    Top = 501
  end
  object Processos: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM ProcessosImp')
    Left = 247
    Top = 554
  end
  object dsProcessos: TDataSource
    DataSet = Processos
    Left = 247
    Top = 607
  end
  object POItens: TFDQuery
    AfterPost = POItensAfterPost
    AfterDelete = POItensAfterDelete
    OnCalcFields = POItensCalcFields
    IndexFieldNames = 'Registro_PO;Item'
    MasterSource = dsPO
    MasterFields = 'Registro'
    DetailFields = 'Registro_PO'
    Connection = UniMainModule.Conecta
    FetchOptions.AssignedValues = [evDetailServerCascade]
    FetchOptions.DetailServerCascade = True
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    UpdateOptions.KeyFields = 'Registro_PO'
    SQL.Strings = (
      'SELECT * FROM POItens')
    Left = 139
    Top = 129
    object POItensRegistro_PO: TIntegerField
      FieldName = 'Registro_PO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object POItensItem: TSmallintField
      FieldName = 'Item'
    end
    object POItensCodigo_Mercadoria: TSmallintField
      FieldName = 'Codigo_Mercadoria'
      Required = True
    end
    object POItensCodigo_Fabricante: TStringField
      FieldName = 'Codigo_Fabricante'
      Size = 15
    end
    object POItensPosicao: TSmallintField
      FieldName = 'Posicao'
    end
    object POItensOrdem: TStringField
      FieldName = 'Ordem'
      Size = 15
    end
    object POItensQuantidade: TFMTBCDField
      FieldName = 'Quantidade'
      Precision = 18
      Size = 6
    end
    object POItensUM: TStringField
      FieldName = 'UM'
      FixedChar = True
      Size = 3
    end
    object POItensValor_Unitario: TFMTBCDField
      FieldName = 'Valor_Unitario'
      Precision = 18
      Size = 6
    end
    object POItensQuantidade_Unidade: TFMTBCDField
      FieldName = 'Quantidade_Unidade'
      Precision = 18
      Size = 6
    end
    object POItensQuantidade_Volumes: TFMTBCDField
      FieldName = 'Quantidade_Volumes'
      Precision = 18
      Size = 6
    end
    object POItensPeso_Liquido: TFMTBCDField
      FieldName = 'Peso_Liquido'
      Precision = 18
      Size = 3
    end
    object POItensNCM: TStringField
      FieldName = 'NCM'
      Size = 8
    end
    object POItensFabricante: TSmallintField
      FieldName = 'Fabricante'
    end
    object POItensMoeda: TSmallintField
      FieldName = 'Moeda'
    end
    object POItensData_Entrega: TDateField
      FieldName = 'Data_Entrega'
    end
    object POItensFatura: TStringField
      FieldName = 'Fatura'
      Size = 15
    end
    object POItensDescricao: TStringField
      FieldKind = fkLookup
      FieldName = 'Descricao'
      LookupDataSet = Produtos
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Descricao_Reduzida'
      KeyFields = 'Codigo_Mercadoria'
      Size = 80
      Lookup = True
    end
    object POItensTotal: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'Total'
      Calculated = True
    end
  end
  object dsPOItens: TDataSource
    DataSet = POItens
    Left = 139
    Top = 182
  end
  object Config: TFDQuery
    Connection = UniMainModule.Conecta
    Left = 491
    Top = 129
  end
  object Beneficios: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM BeneficioFiscal')
    Left = 39
    Top = 448
  end
  object dsBeneficios: TDataSource
    DataSet = Beneficios
    Left = 39
    Top = 501
  end
  object Fabricantes: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'select Codigo, Nome from Destinatarios where Fabricante = 1')
    Left = 361
    Top = 235
  end
  object dsFabricantes: TDataSource
    DataSet = Fabricantes
    Left = 361
    Top = 288
  end
end
