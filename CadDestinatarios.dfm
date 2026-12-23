object fCadDestinatarios: TfCadDestinatarios
  Left = 0
  Top = 0
  Width = 1402
  Height = 1001
  OnCreate = uniFrameCreate
  OnDestroy = uniFrameDestroy
  TabOrder = 0
  AutoScroll = True
  object pBarraNav: TUniPanel
    Left = 0
    Top = 0
    Width = 1402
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
      Cursor = crHandPoint
      Hint = ''
      DataSource = dsDestinatarios
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
      IconSet = icsFontAwesome
      Align = alLeft
      TabOrder = 1
    end
    object bAdicionar: TUniSpeedButton
      Left = 164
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
      Left = 205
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
      Left = 246
      Top = 0
      Width = 41
      Height = 35
      Hint = 'Excluir registro corrente.'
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
      Left = 328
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
      Left = 287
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
      Left = 369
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
  end
  object Pasta: TUniPageControl
    Left = 0
    Top = 35
    Width = 1402
    Height = 966
    Hint = ''
    BodyRTL = False
    ActivePage = UniTabSheet3
    Align = alClient
    TabOrder = 1
    ScreenMask.Message = 'AGUARDE. . .'
    ScreenMask.Target = Owner
    ScreenMask.Color = clRed
    object aLista: TUniTabSheet
      Hint = ''
      Caption = 'Lista'
      ScreenMask.Enabled = True
      ScreenMask.WaitData = True
      ScreenMask.Message = 'Aguarde por favor. . .'
      ScreenMask.Target = aLista
      object pBarraPesq: TUniPanel
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 1388
        Height = 27
        Hint = ''
        Align = alTop
        TabOrder = 0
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
          ParentFont = False
          Align = alLeft
          TabOrder = 1
          EmptyText = 'Pesquisa'
          ClientEvents.ExtEvents.Strings = (
            
              'afterrender=function afterrender(sender, eOpts)'#13#10'{'#13#10'    sender.i' +
              'nputEl.dom.setAttribute('#39'autocomplete'#39', '#39'off'#39');'#13#10'    sender.inpu' +
              'tEl.dom.setAttribute('#39'name'#39', '#39'atlas_pesquisa_destinatarios'#39');'#13#10#13 +
              #10'    Ext.defer(function() {'#13#10'        sender.setValue('#39#39');'#13#10'    }' +
              ', 500);'#13#10'}')
          ClearButton = True
          FieldLabelSeparator = ' '
          OnKeyDown = cPesquisaKeyDown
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
      object Grade: TUniDBGrid
        Left = 0
        Top = 33
        Width = 1394
        Height = 905
        Hint = ''
        HeaderTitleAlign = taCenter
        TitleFont.Height = -13
        TitleFont.Style = [fsBold]
        DataSource = dsDestinatarios
        Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgTitleClick, dgFilterClearButton, dgAutoRefreshRow]
        ReadOnly = True
        WebOptions.PageSize = 50
        WebOptions.FetchAll = True
        LoadMask.WaitData = True
        LoadMask.Message = 'Carregando dados...'
        LoadMask.Color = clBtnFace
        RowHeight = 24
        ForceFit = True
        BorderStyle = ubsNone
        TrackOver = False
        Align = alClient
        Font.Height = -16
        Font.Name = 'Calibri'
        ParentFont = False
        TabOrder = 1
        ParentColor = False
        Color = clBtnFace
        Summary.Enabled = True
        Summary.GrandTotal = True
        OnDblClick = bEditarClick
        Columns = <
          item
            FieldName = 'Codigo'
            Title.Alignment = taCenter
            Title.Caption = 'Codigo'
            Title.Font.Style = [fsBold]
            Width = 68
            Font.Name = 'Calibri'
            ReadOnly = True
          end
          item
            FieldName = 'Desativado'
            Title.Alignment = taCenter
            Title.Caption = 'Desat'
            Title.Font.Style = [fsBold]
            Width = 40
            Font.Name = 'Calibri'
            Alignment = taCenter
            ReadOnly = True
          end
          item
            FieldName = 'Nome'
            Title.Alignment = taCenter
            Title.Caption = 'Nome'
            Title.Font.Style = [fsBold]
            Width = 419
            Font.Name = 'Calibri'
            ReadOnly = True
          end
          item
            FieldName = 'Estado'
            Title.Alignment = taCenter
            Title.Caption = 'UF'
            Title.Font.Style = [fsBold]
            Width = 40
            Font.Name = 'Calibri'
            Alignment = taCenter
            ReadOnly = True
          end
          item
            FieldName = 'Telefone1'
            Title.Alignment = taCenter
            Title.Caption = 'Telefone1'
            Title.Font.Style = [fsBold]
            Width = 140
            Font.Name = 'Calibri'
            ReadOnly = True
          end
          item
            FieldName = 'Email'
            Title.Alignment = taCenter
            Title.Caption = 'Email'
            Title.Font.Style = [fsBold]
            Width = 261
            Font.Name = 'Calibri'
            ReadOnly = True
          end
          item
            FieldName = 'Contato'
            Title.Alignment = taCenter
            Title.Caption = 'Contato'
            Title.Font.Style = [fsBold]
            Width = 167
            Font.Name = 'Calibri'
            ReadOnly = True
          end>
      end
    end
    object UniTabSheet1: TUniTabSheet
      Hint = ''
      AlignmentControl = uniAlignmentClient
      ParentAlignmentControl = False
      Caption = 'Dados Basicos'
      object UniScrollBox1: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 834
        object pFicha1: TUniPanel
          Left = 123
          Top = 23
          Width = 840
          Height = 811
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}'#13#10)
          ScreenMask.Color = clBlack
          ScreenMask.Opacity = 1.000000000000000000
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'Dados Basicos'
          Caption = ''
          ParentAlignmentControl = False
          object cCodigo: TUniDBEdit
            Left = 21
            Top = 19
            Width = 200
            Height = 25
            Hint = ''
            Enabled = False
            ShowHint = True
            DataField = 'Codigo'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 1
            FieldLabel = 'C'#243'digo'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnChangeValue = cCodigoChangeValue
          end
          object cNome: TUniDBEdit
            Left = 21
            Top = 46
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Nome'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 3
            FieldLabel = 'Nome'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cNome_Fantasia: TUniDBEdit
            Left = 21
            Top = 73
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Nome_Fantasia'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 4
            FieldLabel = 'Nome Fantasia'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cRua: TUniDBEdit
            Left = 21
            Top = 208
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Rua'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 5
            FieldLabel = 'Rua'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cRua_Numero: TUniDBEdit
            Left = 21
            Top = 235
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Rua_Numero'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 6
            FieldLabel = 'N'#250'mero'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cComplemento: TUniDBEdit
            Left = 21
            Top = 289
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Complemento'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 7
            FieldLabel = 'Complemento'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cBairro: TUniDBEdit
            Left = 21
            Top = 262
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Bairro'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 8
            FieldLabel = 'Bairro'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cMunicipio: TUniDBLookupComboBox
            Left = 21
            Top = 181
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Nome'
            ListSource = dsMunicipios
            KeyField = 'Codigo'
            ListFieldIndex = 0
            BorderStyle = ubsInset
            DataField = 'Municipio'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            AnyMatch = True
            TabOrder = 9
            Color = clWindow
            FieldLabel = 'Munic'#237'pio'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            Style = csDropDown
          end
          object cEstado: TUniDBLookupComboBox
            Left = 21
            Top = 127
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Nome'
            ListSource = dsEstados
            KeyField = 'UF'
            ListFieldIndex = 0
            BorderStyle = ubsInset
            DataField = 'Estado'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            AnyMatch = True
            TabOrder = 10
            Color = clWindow
            FieldLabel = 'Estado'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            Style = csDropDown
            OnChangeValue = cEstadoChangeValue
          end
          object cCEP: TUniDBEdit
            Left = 21
            Top = 154
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'CEP'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 11
            FieldLabel = 'CEP'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cTelefone1: TUniDBEdit
            Left = 21
            Top = 343
            Width = 265
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Telefone1'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 12
            FieldLabel = 'Telefone'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cTelefone2: TUniDBEdit
            Left = 292
            Top = 343
            Width = 292
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Telefone2'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 13
            FieldLabel = 'Telefone'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cContato: TUniDBEdit
            Left = 21
            Top = 316
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Contato'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 14
            FieldLabel = 'Contato'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cData_Cadastro: TUniDBDateTimePicker
            Left = 396
            Top = 19
            Width = 188
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Data_Cadastro'
            DataSource = dsDestinatarios
            DateTime = 43643.000000000000000000
            DateFormat = 'dd/MM/yyyy'
            TimeFormat = 'HH:mm:ss'
            TabOrder = 15
            ParentFont = False
            Font.Style = [fsBold]
            BorderStyle = ubsInset
            FieldLabel = 'Data Cadastro'
            FieldLabelWidth = 80
            FieldLabelSeparator = ' '
          end
          object gPerfil: TUniGroupBox
            Left = 607
            Top = 21
            Width = 216
            Height = 511
            Hint = ''
            ShowHint = True
            Caption = 'Perfil / Caracter'#237'sticas'
            TabOrder = 16
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}'#13#10)
            object cIsento: TUniDBCheckBox
              Left = 13
              Top = 39
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Isento'
              DataSource = dsDestinatarios
              Caption = 'Isento de IE'
              ParentFont = False
              Font.Height = -13
              TabOrder = 1
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 0
              FieldLabelSeparator = ' '
            end
            object cAtivo: TUniDBCheckBox
              Left = 13
              Top = 19
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Desativado'
              DataSource = dsDestinatarios
              Caption = 'Desativado'
              ParentFont = False
              Font.Height = -13
              TabOrder = 2
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 0
              FieldLabelSeparator = ' '
            end
            object cSimples_Nacional: TUniDBCheckBox
              Left = 13
              Top = 59
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Simples_Nacional'
              DataSource = dsDestinatarios
              Caption = 'Simples_Nacional'
              ParentFont = False
              Font.Height = -13
              TabOrder = 3
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object cZona_Franca: TUniDBCheckBox
              Left = 13
              Top = 79
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Zona_Franca'
              DataSource = dsDestinatarios
              Caption = 'Zona_Franca'
              ParentFont = False
              Font.Height = -13
              TabOrder = 4
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object cConsumidor_Final: TUniDBCheckBox
              Left = 13
              Top = 99
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Consumidor_Final'
              DataSource = dsDestinatarios
              Caption = 'Consumidor_Final'
              ParentFont = False
              Font.Height = -13
              TabOrder = 5
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object cMEI: TUniDBCheckBox
              Left = 13
              Top = 139
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'MEI'
              DataSource = dsDestinatarios
              Caption = 'MEI'
              ParentFont = False
              Font.Height = -13
              TabOrder = 6
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object cInscricaoST: TUniDBCheckBox
              Left = 13
              Top = 119
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'InscricaoST'
              DataSource = dsDestinatarios
              Caption = 'Possui Inscri'#231#227'o de ST'
              ParentFont = False
              Font.Height = -13
              TabOrder = 7
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object cCliente: TUniDBCheckBox
              Left = 13
              Top = 198
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Cliente'
              DataSource = dsDestinatarios
              Caption = 'Cliente'
              ParentFont = False
              Font.Height = -13
              TabOrder = 8
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object cFornecedor: TUniDBCheckBox
              Left = 13
              Top = 218
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Fornecedor'
              DataSource = dsDestinatarios
              Caption = 'Fornecedor'
              ParentFont = False
              Font.Height = -13
              TabOrder = 9
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object cOrgao_Publico: TUniDBCheckBox
              Left = 13
              Top = 238
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Orgao_Publico'
              DataSource = dsDestinatarios
              Caption = 'Orgao_Publico'
              ParentFont = False
              Font.Height = -13
              TabOrder = 10
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              OnClick = cOrgao_PublicoClick
            end
            object cTransportador: TUniDBCheckBox
              Left = 13
              Top = 179
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Transportador'
              DataSource = dsDestinatarios
              Caption = 'Transportador'
              ParentFont = False
              Font.Height = -13
              TabOrder = 11
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object cFabricante: TUniDBCheckBox
              Left = 13
              Top = 258
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Fabricante'
              DataSource = dsDestinatarios
              Caption = 'Fabricante'
              ParentFont = False
              Font.Height = -13
              TabOrder = 12
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object cRepresentante: TUniDBCheckBox
              Left = 13
              Top = 278
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Representante'
              DataSource = dsDestinatarios
              Caption = 'Representante'
              ParentFont = False
              Font.Height = -13
              TabOrder = 13
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object cConsignacao: TUniDBCheckBox
              Left = 13
              Top = 298
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Consignacao'
              DataSource = dsDestinatarios
              Caption = 'Cliente de Consigna'#231#227'o'
              ParentFont = False
              Font.Height = -13
              TabOrder = 14
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBCheckBox2: TUniDBCheckBox
              Left = 13
              Top = 159
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Micro_Empresa'
              DataSource = dsDestinatarios
              Caption = 'Micro Empresa'
              ParentFont = False
              Font.Height = -13
              TabOrder = 15
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBCheckBox3: TUniDBCheckBox
              Left = 13
              Top = 318
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Exportador'
              DataSource = dsDestinatarios
              Caption = 'Exportador'
              ParentFont = False
              Font.Height = -13
              TabOrder = 16
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBCheckBox4: TUniDBCheckBox
              Left = 13
              Top = 358
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Armazem'
              DataSource = dsDestinatarios
              Caption = 'Armaz'#233'm'
              ParentFont = False
              Font.Height = -13
              TabOrder = 17
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBCheckBox5: TUniDBCheckBox
              Left = 13
              Top = 378
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Varejista'
              DataSource = dsDestinatarios
              Caption = 'Varejista'
              ParentFont = False
              Font.Height = -13
              TabOrder = 18
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBCheckBox6: TUniDBCheckBox
              Left = 13
              Top = 398
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Atacadista'
              DataSource = dsDestinatarios
              Caption = 'Atacadista'
              ParentFont = False
              Font.Height = -13
              TabOrder = 19
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBCheckBox7: TUniDBCheckBox
              Left = 13
              Top = 418
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Prospeccao'
              DataSource = dsDestinatarios
              Caption = 'Prospec'#231#227'o'
              ParentFont = False
              Font.Height = -13
              TabOrder = 20
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBCheckBox8: TUniDBCheckBox
              Left = 13
              Top = 438
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Bloqueado'
              DataSource = dsDestinatarios
              Caption = 'Bloqueado'
              ParentFont = False
              Font.Height = -13
              TabOrder = 21
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBCheckBox9: TUniDBCheckBox
              Left = 13
              Top = 458
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Terminal'
              DataSource = dsDestinatarios
              Caption = 'Terminal'
              ParentFont = False
              Font.Height = -13
              TabOrder = 22
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBCheckBox10: TUniDBCheckBox
              Left = 13
              Top = 478
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Atendente_Call'
              DataSource = dsDestinatarios
              Caption = 'Atendente de Call Center'
              ParentFont = False
              Font.Height = -13
              TabOrder = 23
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBCheckBox11: TUniDBCheckBox
              Left = 13
              Top = 338
              Width = 190
              Height = 18
              Hint = ''
              ShowHint = True
              DataField = 'Importador'
              DataSource = dsDestinatarios
              Caption = 'Importador'
              ParentFont = False
              Font.Height = -13
              TabOrder = 24
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
          end
          object gPJ: TUniGroupBox
            Left = 12
            Top = 431
            Width = 585
            Height = 245
            Hint = ''
            ShowHint = True
            Caption = 'Registros / Inscri'#231#245'es (Pessoa Juridica)'
            TabOrder = 17
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cCNPJ: TUniDBEdit
              Left = 8
              Top = 18
              Width = 306
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'CNPJ'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 1
              FieldLabel = 'CNPJ'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
              OnChange = cCNPJChange
            end
            object cInscricao_Estadual: TUniDBEdit
              Left = 8
              Top = 45
              Width = 306
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Inscricao_Estadual'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'Inscri'#231#227'o Estadual'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cInscricao_Municipal: TUniDBEdit
              Left = 8
              Top = 99
              Width = 306
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Inscricao_Municipal'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 3
              FieldLabel = 'Inscri'#231#227'o Municipal'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cSUFRAMA: TUniDBEdit
              Left = 8
              Top = 153
              Width = 306
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'SUFRAMA'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 4
              FieldLabel = 'SUFRAMA'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cRegistro_Alfandega: TUniDBEdit
              Left = 8
              Top = 207
              Width = 306
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Registro_Alfandega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 5
              FieldLabel = 'Registro Alfandega'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cCNAE: TUniDBEdit
              Left = 8
              Top = 126
              Width = 306
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'CNAE'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 6
              FieldLabel = 'CNAE Principal'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cDesoneracao: TUniDBLookupComboBox
              Left = 8
              Top = 180
              Width = 563
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Codigo;Descricao'
              ListSource = dsDesoneracao
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Desoneracao'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 7
              Color = clWindow
              FieldLabel = 'Desoneracao'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              Style = csDropDown
            end
            object cIndicadorIE: TUniDBLookupComboBox
              Left = 8
              Top = 72
              Width = 563
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Codigo;Descricao'
              ListSource = dsIndicadorIE
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Indicador_IE'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 8
              Color = clWindow
              FieldLabel = 'Indicador de IE'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              Style = csDropDown
            end
          end
          object gOrgao: TUniGroupBox
            Left = 306
            Top = 686
            Width = 290
            Height = 112
            Hint = ''
            ShowHint = True
            Caption = 'Org'#227'o P'#250'blico'
            TabOrder = 18
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cEstado_Municipio: TUniDBEdit
              Left = 8
              Top = 44
              Width = 256
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Estado_Municipio'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 1
              FieldLabel = 'Estado/Municipio'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cAbreviatura: TUniDBEdit
              Left = 8
              Top = 71
              Width = 256
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Abreviatura'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'Abreviatura'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBComboBox1: TUniDBComboBox
              Left = 8
              Top = 17
              Width = 256
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Ambito'
              DataSource = dsDestinatarios
              Items.Strings = (
                'Federal'
                'Estadual'
                'Municipal')
              ParentFont = False
              TabOrder = 3
              FieldLabel = #195'mbito'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              IconItems = <
                item
                end
                item
                end
                item
                end>
            end
          end
          object cPais: TUniDBLookupComboBox
            Left = 21
            Top = 100
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Nome'
            ListSource = dsPaises
            KeyField = 'Codigo'
            ListFieldIndex = 0
            BorderStyle = ubsInset
            DataField = 'Pais'
            DataSource = dsDestinatarios
            TabOrder = 19
            Color = clWindow
            FieldLabel = 'Pa'#237's'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            Style = csDropDown
          end
          object cRamo_Atividade: TUniDBLookupComboBox
            Left = 21
            Top = 370
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Descricao'
            ListSource = dsRamo
            KeyField = 'Codigo'
            ListFieldIndex = 0
            BorderStyle = ubsInset
            DataField = 'Ramo_Atividade'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 20
            Color = clWindow
            FieldLabel = 'Ramo de Atividade'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            Style = csDropDown
          end
          object UniDBLookupComboBox1: TUniDBLookupComboBox
            Left = 21
            Top = 397
            Width = 563
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Descricao'
            ListSource = dsTipoProduto
            KeyField = 'Codigo'
            ListFieldIndex = 0
            BorderStyle = ubsInset
            DataField = 'Tipo_Produto'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 21
            Color = clWindow
            FieldLabel = 'Tipo de Produto'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            Style = csDropDown
          end
          object gPF: TUniGroupBox
            Left = 12
            Top = 686
            Width = 276
            Height = 110
            Hint = ''
            ShowHint = True
            Caption = 'Registros / Inscri'#231#245'es (Pessoa F'#237'sica)'
            TabOrder = 22
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cCPF: TUniDBEdit
              Left = 8
              Top = 17
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'CPF'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 1
              FieldLabel = 'CPF'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cRG: TUniDBEdit
              Left = 8
              Top = 44
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'RG'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'RG'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cPassaporte: TUniDBEdit
              Left = 8
              Top = 71
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Passaporte'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 3
              FieldLabel = 'Passaporte'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
          end
          object UniDBEdit26: TUniDBEdit
            Left = 225
            Top = 19
            Width = 167
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Codigo_Ref'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Style = [fsBold]
            TabOrder = 2
            FieldLabel = 'Ref.Cliente'
            FieldLabelWidth = 60
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
            OnChangeValue = cCodigoChangeValue
          end
        end
      end
    end
    object UniTabSheet2: TUniTabSheet
      Hint = ''
      Caption = 'Pessoais'
      object UniScrollBox2: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 472
        object pFicha2: TUniPanel
          Left = 240
          Top = 10
          Width = 715
          Height = 462
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'DADOS GERAIS'
          Caption = ''
          object cData_Nascimento: TUniDBDateTimePicker
            Left = 17
            Top = 20
            Width = 233
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Data_Nascimento'
            DataSource = dsDestinatarios
            DateTime = 43643.000000000000000000
            DateFormat = 'dd/MM/yyyy'
            TimeFormat = 'HH:mm:ss'
            TabOrder = 1
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            BorderStyle = ubsInset
            FieldLabel = 'Data de Nascimento'
            FieldLabelSeparator = ' '
          end
          object cNaturalidade: TUniDBEdit
            Left = 17
            Top = 47
            Width = 360
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Naturalidade'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 2
            FieldLabel = 'Natural de'
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cNome_Mae: TUniDBEdit
            Left = 17
            Top = 74
            Width = 504
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Nome_Mae'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 3
            FieldLabel = 'Nome da M'#227'e'
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cNome_Pai: TUniDBEdit
            Left = 17
            Top = 101
            Width = 504
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Nome_Pai'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 4
            FieldLabel = 'Nome do Pai'
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cProfissao: TUniDBEdit
            Left = 17
            Top = 128
            Width = 504
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Profissao'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 5
            FieldLabel = 'Profiss'#227'o'
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cSexo: TUniDBRadioGroup
            Left = 549
            Top = 13
            Width = 138
            Height = 78
            Hint = ''
            ShowHint = True
            DataField = 'Sexo'
            DataSource = dsDestinatarios
            Caption = 'Sexo'
            TabOrder = 6
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            Items.Strings = (
              'Masculino'
              'Feminino')
            Values.Strings = (
              'M'
              'F')
          end
          object cEstadoCivil: TUniDBRadioGroup
            Left = 549
            Top = 117
            Width = 138
            Height = 156
            Hint = ''
            ShowHint = True
            DataField = 'Estado_Civil'
            DataSource = dsDestinatarios
            Caption = 'Estado Civil'
            TabOrder = 7
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            Items.Strings = (
              'Casado'
              'Divorciado'
              'Solteiro'
              'Vi'#250'vo'
              'Outro')
            Values.Strings = (
              'C'
              'D'
              'S'
              'V'
              'O')
          end
          object UniDBFormattedNumberEdit1: TUniDBFormattedNumberEdit
            Left = 17
            Top = 155
            Width = 233
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Renda_Mensal'
            DataSource = dsDestinatarios
            TabOrder = 8
            FieldLabel = 'Renda Mensal'
            DecimalSeparator = ','
            ThousandSeparator = '.'
            BorderStyle = ubsInset
          end
          object UniGroupBox1: TUniGroupBox
            Left = 14
            Top = 193
            Width = 507
            Height = 252
            Hint = ''
            ShowHint = True
            Caption = 'Local de trabalho'
            TabOrder = 9
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cTempo_Servico: TUniDBEdit
              Left = 12
              Top = 209
              Width = 233
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Tempo_Servico'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 1
              FieldLabel = 'Tempo de Servi'#231'o'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cTrabalho_Local: TUniDBEdit
              Left = 12
              Top = 20
              Width = 477
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Trabalho_Local'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'Local / Empresa'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cTrabalho_Endereco: TUniDBEdit
              Left = 12
              Top = 128
              Width = 477
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Trabalho_Endereco'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 3
              FieldLabel = 'Rua'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cTrabalho_Bairro: TUniDBEdit
              Left = 12
              Top = 155
              Width = 477
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Trabalho_Bairro'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 4
              FieldLabel = 'Bairro'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cTrabalho_Cidade: TUniDBLookupComboBox
              Left = 12
              Top = 101
              Width = 477
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Nome'
              ListSource = dsMunicipios
              KeyField = 'Nome'
              ListFieldIndex = 0
              BorderStyle = ubsInset
              DataField = 'Trabalho_Municipio'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 5
              Color = clWindow
              FieldLabel = 'Munic'#237'pio'
              FieldLabelSeparator = ' '
            end
            object cTrabalho_CEP: TUniDBEdit
              Left = 12
              Top = 47
              Width = 233
              Height = 25
              Hint = ''
              ShowHint = True
              InputRTL = False
              DataField = 'Trabalho_CEP'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 6
              InputType = 'text'
              FieldLabel = 'CEP'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cTrabalho_Estado: TUniDBLookupComboBox
              Left = 12
              Top = 74
              Width = 477
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Nome'
              ListSource = dsEstados
              KeyField = 'UF'
              ListFieldIndex = 0
              BorderStyle = ubsInset
              DataField = 'Trabalho_Estado'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 7
              Color = clWindow
              FieldLabel = 'Estado'
              FieldLabelSeparator = ' '
            end
            object cTrabalho_Telefone: TUniDBEdit
              Left = 12
              Top = 182
              Width = 233
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Trabalho_Telefone'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 8
              FieldLabel = 'Telefone'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
          end
        end
      end
    end
    object UniTabSheet3: TUniTabSheet
      Hint = ''
      Caption = 'Refer'#234'ncias'
      object UniScrollBox3: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
            '= '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 438
        object pFicha3: TUniPanel
          Left = 269
          Top = 20
          Width = 874
          Height = 418
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'DADOS GERAIS'
          Caption = ''
          object UniGroupBox4: TUniGroupBox
            Left = 19
            Top = 18
            Width = 835
            Height = 174
            Hint = ''
            ShowHint = True
            Caption = 'Refer'#234'ncias Banc'#225'rias'
            TabOrder = 1
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cReferencias_Banco1: TUniDBEdit
              Left = 13
              Top = 20
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Banco1'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 1
              FieldLabel = 'Banco'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_Banco1Agencia: TUniDBEdit
              Left = 269
              Top = 20
              Width = 146
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Banco1Agencia'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'Ag'#234'ncia'
              FieldLabelWidth = 60
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_Banco1Conta: TUniDBEdit
              Left = 418
              Top = 20
              Width = 200
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Banco1Conta'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 3
              FieldLabel = 'Conta'
              FieldLabelWidth = 60
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_Banco1Data: TUniDBDateTimePicker
              Left = 620
              Top = 20
              Width = 200
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Banco1Data'
              DataSource = dsDestinatarios
              DateTime = 43643.000000000000000000
              DateFormat = 'dd/MM/yyyy'
              TimeFormat = 'HH:mm:ss'
              TabOrder = 4
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              BorderStyle = ubsInset
              FieldLabel = 'Data'
              FieldLabelWidth = 60
              FieldLabelSeparator = ' '
            end
            object cReferencias_Banco2: TUniDBEdit
              Left = 13
              Top = 47
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Banco2'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 5
              FieldLabel = 'Banco'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_Banco2Agencia: TUniDBEdit
              Left = 269
              Top = 47
              Width = 146
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Banco2Agencia'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 6
              FieldLabel = 'Ag'#234'ncia'
              FieldLabelWidth = 60
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_Banco2Conta: TUniDBEdit
              Left = 418
              Top = 47
              Width = 200
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Banco2Conta'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 7
              FieldLabel = 'Conta'
              FieldLabelWidth = 60
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_Banco2Data: TUniDBDateTimePicker
              Left = 620
              Top = 47
              Width = 200
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Banco2Data'
              DataSource = dsDestinatarios
              DateTime = 43643.000000000000000000
              DateFormat = 'dd/MM/yyyy'
              TimeFormat = 'HH:mm:ss'
              TabOrder = 8
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              BorderStyle = ubsInset
              FieldLabel = 'Data'
              FieldLabelWidth = 60
              FieldLabelSeparator = ' '
            end
            object cReferencias_Cartoes: TUniDBEdit
              Left = 13
              Top = 128
              Width = 805
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Cartoes'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 9
              FieldLabel = 'Cart'#245'es de Cr'#233'dito'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cSwift_Code: TUniDBEdit
              Left = 13
              Top = 101
              Width = 400
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Swift_Code'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 10
              FieldLabel = 'Swift Code'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cIBAN: TUniDBEdit
              Left = 13
              Top = 74
              Width = 400
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'IBAN'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 11
              FieldLabel = 'IBAN'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
          end
          object UniGroupBox8: TUniGroupBox
            Left = 19
            Top = 204
            Width = 835
            Height = 200
            Hint = ''
            ShowHint = True
            Caption = 'Refer'#234'ncias Comerciais'
            TabOrder = 2
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cReferencias_Comercial1: TUniDBEdit
              Left = 9
              Top = 20
              Width = 460
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Comercial1'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 1
              FieldLabel = 'Nome'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_Comercial2: TUniDBEdit
              Left = 9
              Top = 47
              Width = 460
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Comercial2'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'Nome'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_Comercial3: TUniDBEdit
              Left = 9
              Top = 74
              Width = 460
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_Comercial3'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 3
              FieldLabel = 'Nome'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_ComercialContato1: TUniDBEdit
              Left = 473
              Top = 20
              Width = 347
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_ComercialContato1'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 4
              FieldLabel = 'Contato'
              FieldLabelWidth = 60
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_ComercialContato2: TUniDBEdit
              Left = 473
              Top = 47
              Width = 347
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_ComercialContato2'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 5
              FieldLabel = 'Contato'
              FieldLabelWidth = 60
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_ComercialContato3: TUniDBEdit
              Left = 473
              Top = 74
              Width = 347
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_ComercialContato3'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 6
              FieldLabel = 'Contato'
              FieldLabelWidth = 60
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cReferencias_ComercialData1: TUniDBDateTimePicker
              Left = 9
              Top = 101
              Width = 234
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Cliente_Desde'
              DataSource = dsDestinatarios
              DateTime = 43643.000000000000000000
              DateFormat = 'dd/MM/yyyy'
              TimeFormat = 'HH:mm:ss'
              TabOrder = 7
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              FieldLabel = 'Cliente desde'
              FieldLabelSeparator = ' '
            end
            object cReferencias_ComercialPontual1: TUniDBEdit
              Left = 9
              Top = 128
              Width = 460
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Referencias_ComercialPontual1'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 8
              FieldLabel = 'Pontualidade'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBEdit1: TUniDBEdit
              Left = 9
              Top = 155
              Width = 234
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Maior_Compra'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 9
              FieldLabel = 'Valor '#218'ltima Compra'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
          end
        end
      end
    end
    object UniTabSheet4: TUniTabSheet
      Hint = ''
      Caption = 'Avalista'
      ScreenMask.Enabled = True
      ScreenMask.Message = 'Aguarde um instante por favor. . .'
      ScreenMask.Target = Owner
      ShowMaskBeforeActivate = True
      object UniScrollBox4: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 296
        object pFicha4: TUniPanel
          Left = 204
          Top = 13
          Width = 540
          Height = 283
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'DADOS GERAIS'
          Caption = ''
          object cAvalista_Nome: TUniDBEdit
            Left = 18
            Top = 17
            Width = 500
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Avalista_Nome'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 1
            FieldLabel = 'Nome'
            FieldLabelWidth = 60
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cAvalista_CNPJ: TUniDBEdit
            Left = 18
            Top = 44
            Width = 250
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Avalista_CNPJ'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 2
            FieldLabel = 'CNPJ'
            FieldLabelWidth = 60
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cAvalista_CPF: TUniDBEdit
            Left = 18
            Top = 71
            Width = 250
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Avalista_CPF'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 3
            FieldLabel = 'CPF'
            FieldLabelWidth = 60
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cAvalista_RG: TUniDBEdit
            Left = 18
            Top = 98
            Width = 250
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Avalista_RG'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 4
            FieldLabel = 'RG'
            FieldLabelWidth = 60
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cAvalista_Endereco: TUniDBEdit
            Left = 18
            Top = 152
            Width = 500
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Avalista_Endereco'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 5
            FieldLabel = 'Endere'#231'o'
            FieldLabelWidth = 60
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cAvalista_Bairro: TUniDBEdit
            Left = 18
            Top = 179
            Width = 500
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Avalista_Bairro'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 6
            FieldLabel = 'Bairro'
            FieldLabelWidth = 60
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cAvalista_Cidade: TUniDBLookupComboBox
            Left = 18
            Top = 233
            Width = 500
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Nome'
            ListSource = dsMunicipios
            KeyField = 'Codigo'
            ListFieldIndex = 0
            BorderStyle = ubsInset
            DataField = 'Avalista_Municipio'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 7
            Color = clWindow
            FieldLabel = 'Munic'#237'pio'
            FieldLabelWidth = 60
            FieldLabelSeparator = ' '
            Style = csDropDown
          end
          object cAvalista_Estado: TUniDBLookupComboBox
            Left = 18
            Top = 206
            Width = 500
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Nome'
            ListSource = dsEstados
            KeyField = 'UF'
            ListFieldIndex = 0
            BorderStyle = ubsInset
            DataField = 'Avalista_Estado'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 8
            Color = clWindow
            FieldLabel = 'Estado'
            FieldLabelWidth = 60
            FieldLabelSeparator = ' '
            Style = csDropDown
          end
          object cAvalista_CEP: TUniDBEdit
            Left = 18
            Top = 125
            Width = 250
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Avalista_CEP'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 9
            FieldLabel = 'CEP'
            FieldLabelWidth = 60
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
        end
      end
    end
    object UniTabSheet5: TUniTabSheet
      Hint = ''
      Caption = 'Entrega / Retirada'
      object UniScrollBox5: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 618
        object pFicha5: TUniPanel
          Left = 200
          Top = 19
          Width = 830
          Height = 599
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'DADOS GERAIS'
          Caption = ''
          object UniGroupBox5: TUniGroupBox
            Left = 18
            Top = 13
            Width = 791
            Height = 276
            Hint = ''
            ShowHint = True
            Caption = 'Endere'#231'o de Entrega'
            TabOrder = 1
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cRua_Entrega: TUniDBEdit
              Left = 13
              Top = 49
              Width = 498
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Rua_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 1
              FieldLabel = 'Rua'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cRua_EntregaNumero: TUniDBEdit
              Left = 515
              Top = 49
              Width = 260
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Rua_EntregaNumero'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'Rua N'#186
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cBairro_Entrega: TUniDBEdit
              Left = 268
              Top = 76
              Width = 243
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Bairro_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 3
              FieldLabel = 'Bairro'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cMunicipio_Entrega: TUniDBLookupComboBox
              Left = 515
              Top = 76
              Width = 260
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Codigo;Nome'
              ListSource = dsMunicipios
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Municipio_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 4
              Color = clWindow
              FieldLabel = 'Munic'#237'pio'
              FieldLabelSeparator = ' '
            end
            object cEstado_Entrega: TUniDBLookupComboBox
              Left = 13
              Top = 130
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'UF;Nome'
              ListSource = dsEstados
              KeyField = 'UF'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Estado_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 5
              Color = clWindow
              FieldLabel = 'Estado'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
            end
            object cCEP_Entrega: TUniDBEdit
              Left = 13
              Top = 22
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'CEP_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 6
              FieldLabel = 'CEP'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cCNPJ_Entrega: TUniDBEdit
              Left = 13
              Top = 103
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'CNPJ_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 7
              FieldLabel = 'CNPJ'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cIE_Entrega: TUniDBEdit
              Left = 515
              Top = 103
              Width = 260
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'IE_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 8
              FieldLabel = 'Inscri'#231#227'o Estadual'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cCPF_Entrega: TUniDBEdit
              Left = 268
              Top = 103
              Width = 243
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'CPF_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 9
              FieldLabel = 'CPF'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cRecebedor_Entrega: TUniDBEdit
              Left = 13
              Top = 157
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Recebedor_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 10
              FieldLabel = 'Recebedor'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cRua_ComplEntrega: TUniDBEdit
              Left = 13
              Top = 76
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Rua_ComplEntrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 11
              FieldLabel = 'Complemento'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cEmail_Entrega: TUniDBEdit
              Left = 13
              Top = 184
              Width = 762
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Email_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 12
              FieldLabel = 'E-Mail'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cTelefone_Entrega: TUniDBEdit
              Left = 268
              Top = 157
              Width = 243
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Telefone_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 13
              FieldLabel = 'Telefone'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cPais_Entrega: TUniDBLookupComboBox
              Left = 268
              Top = 130
              Width = 243
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Codigo;Nome'
              ListSource = dsPaises
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Pais_Entrega'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 14
              Color = clWindow
              FieldLabel = 'Pa'#237's'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
            end
            object cEndereco_Entrega: TUniDBCheckBox
              Left = 13
              Top = 225
              Width = 214
              Height = 20
              Hint = ''
              ShowHint = True
              DataField = 'Endereco_Entrega'
              DataSource = dsDestinatarios
              Caption = 'Habilitar Endere'#231'o de Entrega'
              ParentFont = False
              Font.Height = -13
              TabOrder = 15
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
          end
          object UniGroupBox9: TUniGroupBox
            Left = 18
            Top = 303
            Width = 791
            Height = 276
            Hint = ''
            ShowHint = True
            Caption = 'Endere'#231'o de Retirada'
            TabOrder = 2
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object UniDBEdit2: TUniDBEdit
              Left = 13
              Top = 49
              Width = 498
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Rua_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 1
              FieldLabel = 'Rua'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBEdit3: TUniDBEdit
              Left = 515
              Top = 49
              Width = 260
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Rua_NumeroRetirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'Rua N'#186
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBEdit4: TUniDBEdit
              Left = 268
              Top = 76
              Width = 243
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Bairro_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 3
              FieldLabel = 'Bairro'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBLookupComboBox2: TUniDBLookupComboBox
              Left = 515
              Top = 76
              Width = 260
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Codigo;Nome'
              ListSource = dsMunicipios
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Municipio_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 4
              Color = clWindow
              FieldLabel = 'Munic'#237'pio'
              FieldLabelSeparator = ' '
            end
            object UniDBLookupComboBox3: TUniDBLookupComboBox
              Left = 13
              Top = 130
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'UF;Nome'
              ListSource = dsEstados
              KeyField = 'UF'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Estado_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 5
              Color = clWindow
              FieldLabel = 'Estado'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
            end
            object UniDBEdit5: TUniDBEdit
              Left = 13
              Top = 21
              Width = 251
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'CEP_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 6
              FieldLabel = 'CEP'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBEdit6: TUniDBEdit
              Left = 13
              Top = 103
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'CNPJ_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 7
              FieldLabel = 'CNPJ'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBEdit7: TUniDBEdit
              Left = 515
              Top = 103
              Width = 260
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'IE_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 8
              FieldLabel = 'Inscri'#231#227'o Estadual'
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBEdit8: TUniDBEdit
              Left = 268
              Top = 103
              Width = 243
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'CPF_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 9
              FieldLabel = 'CPF'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBEdit9: TUniDBEdit
              Left = 13
              Top = 157
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Recebedor_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 10
              FieldLabel = 'Recebedor'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBEdit10: TUniDBEdit
              Left = 13
              Top = 76
              Width = 250
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Rua_ComplRetirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 11
              FieldLabel = 'Complemento'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBEdit11: TUniDBEdit
              Left = 13
              Top = 184
              Width = 762
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Email_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 12
              FieldLabel = 'E-Mail'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBEdit12: TUniDBEdit
              Left = 268
              Top = 157
              Width = 243
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Telefone_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 13
              FieldLabel = 'Telefone'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBLookupComboBox4: TUniDBLookupComboBox
              Left = 268
              Top = 130
              Width = 243
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Codigo;Nome'
              ListSource = dsPaises
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Pais_Retirada'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 14
              Color = clWindow
              FieldLabel = 'Pa'#237's'
              FieldLabelWidth = 80
              FieldLabelSeparator = ' '
            end
            object UniDBCheckBox1: TUniDBCheckBox
              Left = 14
              Top = 230
              Width = 227
              Height = 20
              Hint = ''
              ShowHint = True
              DataField = 'Endereco_Retirada'
              DataSource = dsDestinatarios
              Caption = 'Habilitar Endere'#231'o de Retirada'
              ParentFont = False
              Font.Height = -13
              TabOrder = 15
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
          end
        end
      end
    end
    object UniTabSheet7: TUniTabSheet
      Hint = ''
      Caption = 'Premissas'
      object UniScrollBox7: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 496
        object pFicha7: TUniPanel
          Left = 205
          Top = 31
          Width = 666
          Height = 465
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'DADOS GERAIS'
          Caption = ''
          object cDesconto_Dupl_Tipo: TUniDBLookupComboBox
            Left = 14
            Top = 14
            Width = 632
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Codigo;Descricao'
            ListSource = dsClassDupl
            KeyField = 'Codigo'
            ListFieldIndex = 1
            BorderStyle = ubsInset
            DataField = 'Desconto_Dupl_Tipo'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 1
            Color = clWindow
            FieldLabel = 'Desconto Duplicata'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
          end
          object cDesconto_Dupl_Dias: TUniDBEdit
            Left = 14
            Top = 95
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Desconto_Dupl_Dias'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 2
            FieldLabel = 'Limite (Dias)'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cDesconto_Dupl_Campo: TUniDBLookupComboBox
            Left = 14
            Top = 41
            Width = 632
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Codigo;Descricao'
            ListSource = dsClassDupl
            KeyField = 'Codigo'
            ListFieldIndex = 1
            BorderStyle = ubsInset
            DataField = 'Desconto_Dupl_Campo'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 3
            Color = clWindow
            FieldLabel = 'Calculo Desconto'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
          end
          object cVencimento_Contrato: TUniDBDateTimePicker
            Left = 14
            Top = 338
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Vencimento_Contrato'
            DataSource = dsDestinatarios
            DateTime = 43643.000000000000000000
            DateFormat = 'dd/MM/yyyy'
            TimeFormat = 'HH:mm:ss'
            TabOrder = 4
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            BorderStyle = ubsInset
            FieldLabel = 'Vencimento Contrato'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
          end
          object cVencimento_Radar: TUniDBDateTimePicker
            Left = 14
            Top = 365
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Vencimento_Radar'
            DataSource = dsDestinatarios
            DateTime = 43643.000000000000000000
            DateFormat = 'dd/MM/yyyy'
            TimeFormat = 'HH:mm:ss'
            TabOrder = 5
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            BorderStyle = ubsInset
            FieldLabel = 'Vencimento Radar'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
          end
          object cVencimento_Vinculacao: TUniDBDateTimePicker
            Left = 14
            Top = 392
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Vencimento_Vinculacao'
            DataSource = dsDestinatarios
            DateTime = 43643.000000000000000000
            DateFormat = 'dd/MM/yyyy'
            TimeFormat = 'HH:mm:ss'
            TabOrder = 6
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            BorderStyle = ubsInset
            FieldLabel = 'Vencimento Vincula'#231#227'o'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
          end
          object cCondicao_Pagamento: TUniDBEdit
            Left = 14
            Top = 419
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Condicao_Pagamento'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 7
            FieldLabel = 'Condi'#231#227'o Pgto (Duplicata)'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cAtraso_Maximo: TUniDBEdit
            Left = 14
            Top = 311
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Atraso_Maximo'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 8
            FieldLabel = 'Atraso M'#225'ximo Pgto em Dias:'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cDesconto_Dupl_Valor: TUniDBEdit
            Left = 14
            Top = 68
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Desconto_Dupl_Valor'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 9
            FieldLabel = 'Valor %'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object UniDBEdit13: TUniDBEdit
            Left = 14
            Top = 122
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Margem_Lucro'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 10
            FieldLabel = 'Margem Lucro (%)'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object UniDBEdit14: TUniDBEdit
            Left = 336
            Top = 122
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Margem_LucroValor'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 11
            FieldLabel = 'Margem Lucro (Valor)'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object UniDBEdit15: TUniDBEdit
            Left = 14
            Top = 149
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Desconto_Operacional'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 12
            FieldLabel = 'Desconto Operacional (%)'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object UniDBEdit16: TUniDBEdit
            Left = 336
            Top = 149
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Desconto_OperacionalValor'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 13
            FieldLabel = 'Desconto Operacional (Valor)'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object UniDBEdit17: TUniDBEdit
            Left = 14
            Top = 176
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Desconto_Adicional'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 14
            FieldLabel = 'Desconto Adicional (%)'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object UniDBEdit18: TUniDBEdit
            Left = 336
            Top = 176
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Desconto_AdicionalValor'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 15
            FieldLabel = 'Desconto Adicional (Valor)'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object UniDBEdit19: TUniDBEdit
            Left = 14
            Top = 203
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Desconto_Comercial'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 16
            FieldLabel = 'Desconto Comercial (%)'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object UniDBEdit20: TUniDBEdit
            Left = 336
            Top = 203
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Desconto_ComercialValor'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 17
            FieldLabel = 'Desconto Comercial (Valor)'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object UniDBEdit21: TUniDBEdit
            Left = 14
            Top = 230
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Fator_Faturamento'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 18
            FieldLabel = 'Fator Faturamento'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object UniDBEdit22: TUniDBEdit
            Left = 336
            Top = 230
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Fator_SISCOMEX'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 19
            FieldLabel = 'Fator SISCOMEX'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cLimiteSaldo: TUniFormattedNumberEdit
            Left = 14
            Top = 284
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            BorderStyle = ubsInset
            Alignment = taRightJustify
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 20
            BlankValue = 0
            FieldLabel = 'Limite Saldo'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            DecimalSeparator = ','
            ThousandSeparator = '.'
          end
          object UniDBFormattedNumberEdit2: TUniDBFormattedNumberEdit
            Left = 14
            Top = 257
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Limite_Credito'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 21
            FieldLabel = 'Limite Cr'#233'dito'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            DecimalSeparator = ','
            ThousandSeparator = '.'
            BorderStyle = ubsInset
            OnChangeValue = UniDBFormattedNumberEdit2ChangeValue
          end
          object UniDBFormattedNumberEdit3: TUniDBFormattedNumberEdit
            Left = 336
            Top = 257
            Width = 310
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Limite_Utilizado'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 22
            FieldLabel = 'Limite Utilizado'
            FieldLabelWidth = 170
            FieldLabelSeparator = ' '
            DecimalSeparator = ','
            ThousandSeparator = '.'
            BorderStyle = ubsInset
            OnChangeValue = UniDBFormattedNumberEdit3ChangeValue
          end
        end
      end
    end
    object UniTabSheet13: TUniTabSheet
      Hint = ''
      Caption = 'COMEX'
      DesignSize = (
        1394
        938)
      object UniPanel2: TUniPanel
        Left = 266
        Top = 33
        Width = 545
        Height = 154
        Hint = ''
        ShowHint = True
        ParentShowHint = False
        Anchors = [akTop]
        TabOrder = 0
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Ficha'#39';'#13#10'}')
        BorderStyle = ubsSolid
        TitleAlign = taCenter
        Title = 'DADOS GERAIS'
        Caption = ''
        object cPO: TUniDBEdit
          Left = 21
          Top = 26
          Width = 265
          Height = 25
          Hint = ''
          ShowHint = True
          DataField = 'PO'
          DataSource = dsDestinatarios
          ParentFont = False
          Font.Height = -13
          Font.Style = [fsBold]
          TabOrder = 1
          FieldLabel = 'N'#186' PO'
          FieldLabelWidth = 130
          FieldLabelSeparator = ' '
          SelectOnFocus = True
          BorderStyle = ubsInset
        end
        object cMascara_PO: TUniDBEdit
          Left = 21
          Top = 53
          Width = 265
          Height = 25
          Hint = ''
          ShowHint = True
          DataField = 'Mascara_PO'
          DataSource = dsDestinatarios
          ParentFont = False
          Font.Height = -13
          Font.Style = [fsBold]
          TabOrder = 2
          FieldLabel = 'Mascara do PO'
          FieldLabelWidth = 130
          FieldLabelSeparator = ' '
          SelectOnFocus = True
          BorderStyle = ubsInset
        end
        object cMascara_Processo: TUniDBEdit
          Left = 21
          Top = 80
          Width = 265
          Height = 25
          Hint = ''
          ShowHint = True
          DataField = 'Mascara_Processo'
          DataSource = dsDestinatarios
          ParentFont = False
          Font.Height = -13
          Font.Style = [fsBold]
          TabOrder = 3
          FieldLabel = 'Mascara do Processo'
          FieldLabelWidth = 130
          FieldLabelSeparator = ' '
          SelectOnFocus = True
          BorderStyle = ubsInset
        end
        object cModalidade_Importacao: TUniDBLookupComboBox
          Left = 21
          Top = 107
          Width = 497
          Height = 25
          Hint = ''
          ShowHint = True
          ListField = 'Codigo;Descricao'
          ListSource = dsModalImp
          KeyField = 'Codigo'
          ListFieldIndex = 1
          BorderStyle = ubsInset
          DataField = 'Modalidade_Importacao'
          DataSource = dsDestinatarios
          ParentFont = False
          Font.Height = -13
          Font.Style = [fsBold]
          TabOrder = 4
          Color = clWindow
          FieldLabel = 'Modalidade de Importa'#231#227'o'
          FieldLabelWidth = 130
          FieldLabelSeparator = ' '
          Style = csDropDown
        end
      end
    end
    object UniTabSheet10: TUniTabSheet
      Hint = ''
      Caption = 'Cobran'#231'a'
      object UniScrollBox10: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 325
        object pFicha10: TUniPanel
          Left = 207
          Top = 13
          Width = 726
          Height = 312
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'DADOS GERAIS'
          Caption = ''
          object cCobranca_Endereco: TUniDBEdit
            Left = 21
            Top = 22
            Width = 485
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Cobranca_Endereco'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 1
            FieldLabel = 'Endere'#231'o'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cCobranca_Bairro: TUniDBEdit
            Left = 21
            Top = 49
            Width = 485
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Cobranca_Bairro'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 2
            FieldLabel = 'Bairro'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cCobranca_Cidade: TUniDBLookupComboBox
            Left = 21
            Top = 76
            Width = 485
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Nome'
            ListSource = dsMunicipios
            KeyField = 'Nome'
            ListFieldIndex = 0
            BorderStyle = ubsInset
            DataField = 'Cobranca_Municipio'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 3
            Color = clWindow
            FieldLabel = 'Munic'#237'pio'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cCobranca_Estado: TUniDBLookupComboBox
            Left = 21
            Top = 103
            Width = 485
            Height = 25
            Hint = ''
            ShowHint = True
            ListField = 'Nome'
            ListSource = dsMunicipios
            KeyField = 'UF'
            ListFieldIndex = 0
            BorderStyle = ubsInset
            DataField = 'Cobranca_Estado'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 4
            Color = clWindow
            FieldLabel = 'Estado'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cCobranca_CEP: TUniDBEdit
            Left = 21
            Top = 130
            Width = 271
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Cobranca_CEP'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 5
            FieldLabel = 'CEP'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cCobranca_Boleto: TUniDBCheckBox
            Left = 21
            Top = 259
            Width = 180
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Cobranca_Boleto'
            DataSource = dsDestinatarios
            Caption = 'Cobranca_Boleto'
            ParentFont = False
            Font.Height = -13
            TabOrder = 6
            ParentColor = False
            Color = clBtnFace
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cMensalidade_Dia: TUniDBEdit
            Left = 21
            Top = 157
            Width = 271
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Mensalidade'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 7
            FieldLabel = 'Mensalidade'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cCliente_Diferenciado: TUniDBCheckBox
            Left = 21
            Top = 230
            Width = 180
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Cliente_Diferenciado'
            DataSource = dsDestinatarios
            Caption = 'Cliente_Diferenciado'
            ParentFont = False
            Font.Height = -13
            TabOrder = 8
            ParentColor = False
            Color = clBtnFace
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object UniDBRadioGroup1: TUniDBRadioGroup
            Left = 536
            Top = 19
            Width = 169
            Height = 117
            Hint = ''
            ShowHint = True
            DataField = 'Cobranca_TipoFrete'
            DataSource = dsDestinatarios
            Caption = 'Tipo de Frete'
            ParentFont = False
            Font.Height = -13
            Font.Name = 'Calibri'
            TabOrder = 9
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            Items.Strings = (
              'Conta Emitente'
              'Conta Destinat'#225'rio'
              'Conta Terceiros'
              'Sem Frete')
            Values.Strings = (
              '0'
              '1'
              '2'
              '9')
          end
          object UniDBEdit25: TUniDBEdit
            Left = 21
            Top = 184
            Width = 271
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Mensalidade_Dia'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 10
            FieldLabel = 'Dia de Vencto'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
        end
      end
    end
    object UniTabSheet8: TUniTabSheet
      Hint = ''
      AlignmentControl = uniAlignmentClient
      ParentAlignmentControl = False
      Caption = 'Comerciais'
      object UniScrollBox8: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 531
        object UniPanel1: TUniPanel
          Left = 205
          Top = 20
          Width = 468
          Height = 511
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'DADOS GERAIS'
          Caption = ''
          object cPraca_Pagamento: TUniDBEdit
            Left = 15
            Top = 20
            Width = 427
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Praca_Pagamento'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 1
            FieldLabel = 'Pra'#231'a de Pagamento'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object UniGroupBox6: TUniGroupBox
            Left = 17
            Top = 65
            Width = 430
            Height = 170
            Hint = ''
            ShowHint = True
            Caption = 'Representante'
            TabOrder = 2
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cRepresentante_Codigo: TUniDBEdit
              Left = 13
              Top = 20
              Width = 245
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Representante_Codigo'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 1
              FieldLabel = 'C'#243'digo'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cRepresentante_Senha: TUniDBEdit
              Left = 13
              Top = 47
              Width = 363
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Representante_Senha'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'Senha'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object UniDBLookupComboBox5: TUniDBLookupComboBox
              Left = 13
              Top = 74
              Width = 363
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Nome'
              ListSource = dsRegioes
              KeyField = 'Codigo'
              ListFieldIndex = 0
              BorderStyle = ubsInset
              DataField = 'Regiao'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Style = [fsBold]
              TabOrder = 3
              Color = clWindow
              FieldLabel = 'Regi'#227'o'
              FieldLabelWidth = 120
            end
            object cRepresentante_Comissao: TUniDBEdit
              Left = 13
              Top = 101
              Width = 245
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Representante_Comissao'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 4
              FieldLabel = 'Comiss'#227'o'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cComissao_Gerencia: TUniDBEdit
              Left = 13
              Top = 128
              Width = 245
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Comissao_Gerencia'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 5
              FieldLabel = 'Comiss'#227'o Ger'#234'ncia'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
          end
          object UniGroupBox10: TUniGroupBox
            Left = 17
            Top = 252
            Width = 430
            Height = 115
            Hint = ''
            ShowHint = True
            Caption = 'Trader'
            TabOrder = 3
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cTrader: TUniDBLookupComboBox
              Left = 13
              Top = 20
              Width = 400
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Nome'
              KeyField = 'Codigo'
              ListFieldIndex = 0
              BorderStyle = ubsInset
              DataField = 'Trader'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 1
              Color = clWindow
              FieldLabel = 'Trader'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object cTipo_Comissao: TUniDBLookupComboBox
              Left = 13
              Top = 47
              Width = 400
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Nome'
              KeyField = 'Codigo'
              ListFieldIndex = 0
              BorderStyle = ubsInset
              DataField = 'Tipo_Comissao'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 2
              Color = clWindow
              FieldLabel = 'Tipo_Comissao'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBEdit23: TUniDBEdit
              Left = 13
              Top = 74
              Width = 246
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Trader_Comissao'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 3
              FieldLabel = 'Comiss'#227'o'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
          end
          object UniGroupBox11: TUniGroupBox
            Left = 17
            Top = 388
            Width = 430
            Height = 100
            Hint = ''
            ShowHint = True
            Caption = 'Atendente'
            TabOrder = 4
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cAtendente: TUniDBLookupComboBox
              Left = 13
              Top = 30
              Width = 400
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Matricula;Nome'
              KeyField = 'Matricula'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Atendente'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 1
              Color = clWindow
              FieldLabel = 'Atendente'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
            object UniDBEdit24: TUniDBEdit
              Left = 13
              Top = 57
              Width = 245
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'Atendente_Comissao'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'Comiss'#227'o'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
          end
        end
      end
    end
    object UniTabSheet11: TUniTabSheet
      Hint = ''
      Caption = 'E-Mail'
      object UniScrollBox11: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 307
        object pFicha11: TUniPanel
          Left = 189
          Top = 64
          Width = 804
          Height = 243
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'DADOS GERAIS'
          Caption = ''
          object cEmail: TUniDBEdit
            Left = 17
            Top = 56
            Width = 768
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Email'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 1
            FieldLabel = 'E-Mail'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cSite: TUniDBEdit
            Left = 18
            Top = 199
            Width = 768
            Height = 25
            Hint = ''
            ShowHint = True
            DataField = 'Site'
            DataSource = dsDestinatarios
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 2
            FieldLabel = 'Site'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
            SelectOnFocus = True
            BorderStyle = ubsInset
          end
          object cEnviar_Email: TUniDBCheckBox
            Left = 17
            Top = 15
            Width = 104
            Height = 31
            Hint = ''
            ShowHint = True
            DataField = 'Enviar_Email'
            DataSource = dsDestinatarios
            Caption = 'Enviar E-mail'
            ParentFont = False
            Font.Height = -13
            TabOrder = 3
            ParentColor = False
            Color = clBtnFace
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
          object cEmail_Copia: TUniDBMemo
            Left = 17
            Top = 83
            Width = 768
            Height = 114
            Hint = ''
            ShowHint = True
            DataField = 'Email_Copia'
            DataSource = dsDestinatarios
            BorderStyle = ubsInset
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 4
            FieldLabel = 'CC'
            FieldLabelWidth = 120
            FieldLabelSeparator = ' '
          end
        end
      end
    end
    object UniTabSheet12: TUniTabSheet
      Hint = ''
      Caption = 'Outros Dados'
      object UniScrollBox12: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 340
        object pFicha12: TUniPanel
          Left = 207
          Top = 14
          Width = 541
          Height = 326
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'DADOS GERAIS'
          Caption = ''
          object UniGroupBox7: TUniGroupBox
            Left = 18
            Top = 19
            Width = 504
            Height = 120
            Hint = ''
            ShowHint = True
            Caption = 'Layout de captura dos dados do lote da NF-E'
            TabOrder = 1
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cLayoutLote_Fabricacao: TUniDBEdit
              Left = 12
              Top = 21
              Width = 350
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'LayoutLote_Fabricacao'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 1
              FieldLabel = 'Fabrica'#231#227'o'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cLayoutLote_Numero: TUniDBEdit
              Left = 12
              Top = 48
              Width = 350
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'LayoutLote_Numero'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'N'#250'mero do Lote'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cLayoutLote_Validade: TUniDBEdit
              Left = 12
              Top = 75
              Width = 350
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'LayoutLote_Validade'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 3
              FieldLabel = 'Val'#237'dade'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
          end
          object UniGroupBox12: TUniGroupBox
            Left = 18
            Top = 155
            Width = 504
            Height = 153
            Hint = ''
            ShowHint = True
            Caption = 'Configura'#231#245'es de FTP'
            TabOrder = 2
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Grupo'#39';'#13#10'}')
            object cFTP_Usuario: TUniDBEdit
              Left = 12
              Top = 21
              Width = 475
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'FTP_Usuario'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 1
              FieldLabel = 'Usu'#225'rio'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cFTP_Senha: TUniDBEdit
              Left = 13
              Top = 48
              Width = 474
              Height = 25
              Hint = ''
              ParentRTL = False
              ShowHint = True
              DataField = 'FTP_Senha'
              DataSource = dsDestinatarios
              PasswordChar = #167
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 2
              FieldLabel = 'Senha'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cFTP_IP: TUniDBEdit
              Left = 13
              Top = 75
              Width = 261
              Height = 25
              Hint = ''
              ShowHint = True
              DataField = 'FTP_IP'
              DataSource = dsDestinatarios
              ParentFont = False
              Font.Height = -13
              Font.Style = [fsBold]
              TabOrder = 3
              FieldLabel = 'IP'
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
              SelectOnFocus = True
              BorderStyle = ubsInset
            end
            object cFTP_Passive: TUniDBCheckBox
              Left = 13
              Top = 116
              Width = 97
              Hint = ''
              ShowHint = True
              DataField = 'FTP_Passive'
              DataSource = dsDestinatarios
              Caption = 'Passive Mode'
              ParentFont = False
              Font.Height = -13
              TabOrder = 4
              ParentColor = False
              Color = clBtnFace
              FieldLabelWidth = 120
              FieldLabelSeparator = ' '
            end
          end
        end
      end
    end
    object UniTabSheet9: TUniTabSheet
      Hint = ''
      Caption = 'Contabil'
      object UniScrollBox9: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 555
        object pFicha9: TUniPanel
          Left = 350
          Top = 11
          Width = 613
          Height = 544
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsSolid
          TitleAlign = taCenter
          Title = 'DADOS GERAIS'
          Caption = ''
          object GradeModal: TUniDBGrid
            Left = 13
            Top = 241
            Width = 588
            Height = 250
            Hint = ''
            ShowHint = True
            ParentShowHint = False
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'CaixaSimples'#39';'#13#10'}')
            DataSource = dsDestModal
            Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
            ReadOnly = True
            WebOptions.Paged = False
            WebOptions.CustomizableCells = False
            LoadMask.Message = 'Loading data...'
            NumericEditorPrecision = 2
            ForceFit = True
            BorderStyle = ubsSolid
            TrackOver = False
            TabOrder = 1
            Columns = <
              item
                FieldName = 'Nome'
                Title.Alignment = taCenter
                Title.Caption = 'Nome'
                Title.Font.Style = [fsBold]
                Width = 283
                ReadOnly = True
              end>
          end
          object pModal: TUniContainerPanel
            Left = 13
            Top = 14
            Width = 586
            Height = 219
            Hint = ''
            Enabled = False
            ShowHint = True
            ParentColor = False
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'CaixaSimples'#39';'#13#10'}')
            TabOrder = 2
            object cModal: TUniDBLookupComboBox
              Left = 14
              Top = 13
              Width = 555
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Descricao'
              ListSource = dsModalImp
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Modalidade'
              DataSource = dsDestModal
              AnyMatch = True
              TabOrder = 1
              Color = clWindow
              FieldLabel = 'Modalidade Importa'#231#227'o'
              FieldLabelWidth = 180
              FieldLabelSeparator = ' '
              Style = csDropDown
            end
            object UniDBLookupComboBox6: TUniDBLookupComboBox
              Left = 14
              Top = 40
              Width = 555
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Conta;Codigo;Nome_Contabil'
              ListSource = dsPlanoContas
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Cliente'
              DataSource = dsDestModal
              AnyMatch = True
              TabOrder = 2
              Color = clWindow
              FieldLabel = 'Conta Ativo (Cliente)'
              FieldLabelWidth = 180
              FieldLabelSeparator = ' '
              Style = csDropDown
            end
            object UniDBLookupComboBox7: TUniDBLookupComboBox
              Left = 14
              Top = 67
              Width = 555
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Conta;Codigo;Nome_Contabil'
              ListSource = dsPlanoContas
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Cliente_Adiant'
              DataSource = dsDestModal
              AnyMatch = True
              TabOrder = 3
              Color = clWindow
              FieldLabel = 'Conta Adiantamento (Cliente)'
              FieldLabelWidth = 180
              FieldLabelSeparator = ' '
              Style = csDropDown
            end
            object UniDBLookupComboBox8: TUniDBLookupComboBox
              Left = 14
              Top = 94
              Width = 555
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Conta;Codigo;Nome_Contabil'
              ListSource = dsPlanoContas
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Cliente_Devol'
              DataSource = dsDestModal
              AnyMatch = True
              TabOrder = 4
              Color = clWindow
              FieldLabel = 'Conta Devolu'#231#227'o (Cliente)'
              FieldLabelWidth = 180
              FieldLabelSeparator = ' '
              Style = csDropDown
            end
            object UniDBLookupComboBox9: TUniDBLookupComboBox
              Left = 14
              Top = 121
              Width = 555
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Conta;Codigo;Nome_Contabil'
              ListSource = dsPlanoContas
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Fornecedor'
              DataSource = dsDestModal
              AnyMatch = True
              TabOrder = 5
              Color = clWindow
              FieldLabel = 'Conta Passivo (Fornecedor)'
              FieldLabelWidth = 180
              FieldLabelSeparator = ' '
              Style = csDropDown
            end
            object UniDBLookupComboBox10: TUniDBLookupComboBox
              Left = 14
              Top = 148
              Width = 555
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Conta;Codigo;Nome_Contabil'
              ListSource = dsPlanoContas
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Fornecedor_Adiant'
              DataSource = dsDestModal
              AnyMatch = True
              TabOrder = 6
              Color = clWindow
              FieldLabel = 'Conta Adiantamento (Fornecedor)'
              FieldLabelWidth = 180
              FieldLabelSeparator = ' '
              Style = csDropDown
            end
            object UniDBLookupComboBox11: TUniDBLookupComboBox
              Left = 14
              Top = 175
              Width = 555
              Height = 25
              Hint = ''
              ShowHint = True
              ListField = 'Conta;Codigo;Nome_Contabil'
              ListSource = dsPlanoContas
              KeyField = 'Codigo'
              ListFieldIndex = 1
              BorderStyle = ubsInset
              DataField = 'Fornecedor_Devol'
              DataSource = dsDestModal
              AnyMatch = True
              TabOrder = 7
              Color = clWindow
              FieldLabel = 'Conta Devolu'#231#227'o (Fornecedor)'
              FieldLabelWidth = 180
              FieldLabelSeparator = ' '
              Style = csDropDown
            end
          end
          object UniContainerPanel1: TUniContainerPanel
            Left = 0
            Top = 510
            Width = 613
            Height = 34
            Hint = ''
            ShowHint = True
            ParentColor = False
            Color = 4539717
            Align = alBottom
            ClientEvents.UniEvents.Strings = (
              
                'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10'  config.cls ' +
                '= '#39'Pasta'#39';'#13#10'}')
            TabOrder = 3
            object bNavegaTrib: TUniDBNavigator
              Left = 0
              Top = 0
              Width = 143
              Height = 34
              Cursor = crHandPoint
              Hint = ''
              ShowHint = True
              DataSource = dsDestModal
              VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
              IconSet = icsFontAwesome
              Align = alLeft
              TabOrder = 1
            end
            object bAddTrib: TUniSpeedButton
              Left = 140
              Top = 0
              Width = 41
              Height = 35
              Hint = 'Adicionar novo registro.'
              ShowHint = True
              Caption = ''
              ParentColor = False
              IconAlign = iaCenter
              Images = UniMainModule.imgBotoes
              ImageIndex = 0
              TabOrder = 2
              OnClick = bAddTribClick
            end
            object bEditTrib: TUniSpeedButton
              Left = 181
              Top = 0
              Width = 41
              Height = 35
              Hint = 'Editar registro corrente.'
              ShowHint = True
              Caption = ''
              ParentColor = False
              IconAlign = iaCenter
              Images = UniMainModule.imgBotoes
              ImageIndex = 1
              TabOrder = 3
              OnClick = bEditTribClick
            end
            object bExcTrib: TUniSpeedButton
              Left = 222
              Top = 0
              Width = 41
              Height = 35
              Hint = 'Excluir registro corrente.'
              ShowHint = True
              Caption = ''
              ParentColor = False
              IconAlign = iaCenter
              Images = UniMainModule.imgBotoes
              ImageIndex = 2
              TabOrder = 4
              OnClick = bExcTribClick
            end
            object bCancTrib: TUniSpeedButton
              Left = 304
              Top = 0
              Width = 41
              Height = 35
              Hint = 'Cancelar modifica'#231#245'es feitas no registro corrente.'
              ShowHint = True
              Caption = ''
              ParentColor = False
              IconAlign = iaCenter
              Images = UniMainModule.imgBotoes
              ImageIndex = 3
              TabOrder = 5
              OnClick = bCancTribClick
            end
            object bGravTrib: TUniSpeedButton
              Left = 263
              Top = 0
              Width = 41
              Height = 35
              Hint = 'Salva o registro corrente.'
              ShowHint = True
              Caption = ''
              ParentColor = False
              IconAlign = iaCenter
              Images = UniMainModule.imgBotoes
              ImageIndex = 4
              TabOrder = 6
              OnClick = bGravTribClick
            end
          end
        end
      end
    end
    object UniTabSheet6: TUniTabSheet
      Hint = ''
      Caption = 'Observa'#231#245'es'
      object UniScrollBox6: TUniScrollBox
        Left = 0
        Top = 0
        Width = 1394
        Height = 938
        Hint = ''
        Align = alClient
        ClientEvents.UniEvents.Strings = (
          
            'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
            ' '#39'Pasta'#39';'#13#10'}')
        TabOrder = 0
        DesignSize = (
          1392
          936)
        ScrollHeight = 495
        object pFicha6: TUniPanel
          Left = 254
          Top = 9
          Width = 902
          Height = 486
          Hint = ''
          ShowHint = True
          ParentShowHint = False
          Anchors = [akTop]
          TabOrder = 0
          ClientEvents.UniEvents.Strings = (
            
              'beforeInit=function beforeInit(sender, config)'#13#10'{'#13#10' config.cls =' +
              ' '#39'Ficha'#39';'#13#10'}')
          BorderStyle = ubsNone
          TitleAlign = taCenter
          Title = 'DADOS GERAIS'
          Caption = ''
          Color = clTeal
          object cObservacao: TUniDBMemo
            Left = 12
            Top = 14
            Width = 877
            Height = 459
            Hint = ''
            ShowHint = True
            DataField = 'Observacao'
            DataSource = dsDestinatarios
            BorderStyle = ubsInset
            ParentFont = False
            Font.Height = -13
            Font.Style = [fsBold]
            TabOrder = 1
            FieldLabel = 'Observa'#231#227'o'
            FieldLabelWidth = 80
            FieldLabelSeparator = ' '
          end
        end
      end
    end
  end
  object dsDestinatarios: TDataSource
    DataSet = Destinatarios
    Left = 128
    Top = 71
  end
  object dsClassDupl: TDataSource
    DataSet = ClassDupl
    Left = 128
    Top = 124
  end
  object dsDesoneracao: TDataSource
    DataSet = Desoneracao
    Left = 128
    Top = 177
  end
  object dsEstados: TDataSource
    DataSet = Estados
    Left = 128
    Top = 230
  end
  object dsMunicipios: TDataSource
    DataSet = Municipios
    Left = 128
    Top = 283
  end
  object dsPaises: TDataSource
    DataSet = Paises
    Left = 128
    Top = 337
  end
  object dsPlanoContas: TDataSource
    DataSet = PlanoContas
    Left = 128
    Top = 391
  end
  object dsRamo: TDataSource
    DataSet = Ramo
    Left = 128
    Top = 445
  end
  object dsModalImp: TDataSource
    DataSet = ModalImp
    Left = 128
    Top = 498
  end
  object dsIndicadorIE: TDataSource
    DataSet = IndicadorIE
    Left = 128
    Top = 553
  end
  object dsTipoProduto: TDataSource
    DataSet = TipoProduto
    Left = 128
    Top = 606
  end
  object dsRegioes: TDataSource
    DataSet = Regioes
    Left = 128
    Top = 660
  end
  object Destinatarios: TFDQuery
    BeforePost = DestinatariosBeforePost
    BeforeDelete = DestinatariosBeforeDelete
    Connection = UniMainModule.Conecta
    FetchOptions.AssignedValues = [evMode, evRecsMax, evRowsetSize]
    FetchOptions.Mode = fmAll
    FetchOptions.RowsetSize = 10
    UpdateOptions.AssignedValues = [uvEUpdate, uvUpdateMode, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'select top 2 * from destinatarios')
    Left = 40
    Top = 71
  end
  object Estados: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM Estados')
    Left = 40
    Top = 230
  end
  object ClassDupl: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM ClassificacaoDuplicata')
    Left = 40
    Top = 124
  end
  object Municipios: TFDQuery
    Filtered = True
    Connection = UniMainModule.Conecta
    FetchOptions.AssignedValues = [evMode, evRowsetSize, evRecordCountMode, evLiveWindowParanoic]
    FetchOptions.Mode = fmAll
    FetchOptions.RowsetSize = 250
    FetchOptions.RecordCountMode = cmFetched
    FetchOptions.LiveWindowParanoic = False
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM Municipios')
    Left = 40
    Top = 283
  end
  object Paises: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM Paises')
    Left = 40
    Top = 337
  end
  object Desoneracao: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM Desoneracao')
    Left = 40
    Top = 177
  end
  object PlanoContas: TFDQuery
    Connection = UniMainModule.Conecta
    FetchOptions.AssignedValues = [evMode, evRowsetSize, evLiveWindowParanoic]
    FetchOptions.RowsetSize = 250
    FetchOptions.LiveWindowParanoic = False
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM PlanoContas')
    Left = 40
    Top = 391
  end
  object Ramo: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM RamoAtividade')
    Left = 40
    Top = 445
  end
  object ModalImp: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM ModalidadeImportacao')
    Left = 40
    Top = 498
  end
  object IndicadorIE: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM IndicadorIE')
    Left = 40
    Top = 553
  end
  object Regioes: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM Regioes')
    Left = 40
    Top = 660
  end
  object TipoProduto: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM TipoProduto')
    Left = 40
    Top = 606
  end
  object Pedidos: TFDQuery
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM Pedidos ORDER BY Pedido')
    Left = 39
    Top = 766
  end
  object Notas: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM NotasFiscais ORDER BY Chave')
    Left = 199
    Top = 71
  end
  object OrigemContas: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM OrigemContas')
    Left = 128
    Top = 766
  end
  object Empresas: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * FROM Notas ORDER BY NFe_Chave')
    Left = 39
    Top = 713
  end
  object dsEmrpesas: TDataSource
    DataSet = Regioes
    Left = 128
    Top = 713
  end
  object UniScreenMask1: TUniScreenMask
    AttachedControl = Navega
    Enabled = True
    DisplayMessage = 'Aguarde um instante...'
    TargetControl = Owner
    Left = 492
    Top = 3
  end
  object Alerta: TUniSweetAlert
    Title = ' '
    Text = 'Registro salvo com sucesso!'
    ConfirmButtonText = 'OK'
    CancelButtonText = 'Cancelar'
    Width = 400
    Padding = 20
    Left = 443
    Top = 3
  end
  object DestModal: TFDQuery
    Connection = UniMainModule.Conecta
    UpdateOptions.AssignedValues = [uvEUpdate, uvAutoCommitUpdates]
    UpdateOptions.AutoCommitUpdates = True
    SQL.Strings = (
      'SELECT * '
      'FROM DestinatariosModalidades dm')
    Left = 40
    Top = 820
    object DestModalDestinatario: TIntegerField
      FieldName = 'Destinatario'
      Origin = 'Destinatario'
    end
    object DestModalModalidade: TSmallintField
      FieldName = 'Modalidade'
      Origin = 'Modalidade'
    end
    object DestModalNome: TStringField
      FieldKind = fkLookup
      FieldName = 'Nome'
      LookupDataSet = ModalImp
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Descricao'
      KeyFields = 'Modalidade'
      Size = 50
      Lookup = True
    end
    object DestModalCliente: TStringField
      FieldName = 'Cliente'
      Origin = 'Cliente'
      Size = 10
    end
    object DestModalCliente_Adiant: TStringField
      FieldName = 'Cliente_Adiant'
      Origin = 'Cliente_Adiant'
      Size = 10
    end
    object DestModalCliente_Devol: TStringField
      FieldName = 'Cliente_Devol'
      Origin = 'Cliente_Devol'
      Size = 10
    end
    object DestModalFornecedor: TStringField
      FieldName = 'Fornecedor'
      Origin = 'Fornecedor'
      Size = 10
    end
    object DestModalFornecedor_Adiant: TStringField
      FieldName = 'Fornecedor_Adiant'
      Origin = 'Fornecedor_Adiant'
      Size = 10
    end
    object DestModalFornecedor_Devol: TStringField
      FieldName = 'Fornecedor_Devol'
      Origin = 'Fornecedor_Devol'
      Size = 10
    end
  end
  object dsDestModal: TDataSource
    DataSet = DestModal
    Left = 128
    Top = 820
  end
end
