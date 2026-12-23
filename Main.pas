unit Main;

interface

uses Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, uniGUITypes, uniGUIAbstractClasses, uniGUIClasses, uniGUIRegClasses, uniGUIForm, uniGUIBaseClasses, uniPanel, uniPageControl,
     uniGUIFrame, Vcl.Imaging.pngimage, uniImage, Vcl.Imaging.jpeg, uniImageList, uniTreeView, uniTreeMenu, uniMainMenu, Vcl.Menus, uniLabel, uniScrollBox, uniEdit, Funcoes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
     FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Generics.Collections,
     uniSweetAlert, uniButton, uniBitBtn, uniSpeedButton, Vcl.AppEvnts, uniMemo, MaskUtils;

type
  TMainForm = class(TUniForm)
    ImgMenu: TUniNativeImageList;
    unipane: TUniContainerPanel;
    PagePrincipal: TUniPageControl;
    pInicio: TUniTabSheet;
    pTitulo: TUniPanel;
    pUser: TUniPanel;
    lUser: TUniLabel;
    pFoto: TUniPanel;
    iFoto: TUniImage;
    lEmpresa: TUniLabel;
    UniPanel1: TUniPanel;
    iLogoEmpresa: TUniImage;
    tEmpresas: TFDQuery;
    Alerta: TUniSweetAlert;
    pMenu: TUniContainerPanel;
    UniContainerPanel2: TUniContainerPanel;
    cPesquisa: TUniEdit;
    Menu: TUniTreeMenu;
    UniPanel3: TUniPanel;
    bFecharTodos: TUniButton;
    bMudarEmpresa: TUniButton;
    bMenu: TUniButton;
    TabMenu: TFDQuery;
    dstMenu: TDataSource;
    MenuPrincipal: TUniMenuItems;
    pAtalhos: TUniContainerPanel;
    bFechar: TUniSpeedButton;
    iLogoCyber: TUniImage;
    iLogoAtlas: TUniImage;
    procedure cPesquisaChange(Sender: TObject);
    procedure mnSairClick(Sender: TObject);
    procedure bFecharTodosClick(Sender: TObject);
    procedure bMenuClick(Sender: TObject);
    procedure botao_Atalho(Sender: TObject);
    procedure UniFormBeforeShow(Sender: TObject);
    procedure UniFormCreate(Sender: TObject);
    procedure bFecharClick(Sender: TObject);
    procedure UniFormShow(Sender: TObject);
  private
    { Private declarations }
    procedure CriaAba(nFrame: TuniFrame; dFrame: string; Fechar: Boolean);
    procedure CriaMenu(l_menu: TuniMenuItems);
    procedure MenuClick(Sender: TObject);
  public
    { Public declarations }
     mid:integer;
  end;

function MainForm: TMainForm;

implementation

{$R *.dfm}

uses
  uniGUIVars
 ,MainModule
 ,uniGUIApplication
 ,Login
 ,Tradutor
 ,CadEmpresas
 ,CadUsuarios
 ,CadPaises
 ,CadMunicipios
 ,CadDestinatarios
 ,CadServicos
 ,CadAlugueis
 ,CadTiposDocumentos
 ,CadRamoAtividade
 ,CadNivelPlanoFinanceiro
 ,CadDREGrupos
 ,CadDRE
 ,CadCentroCusto
 ,CadBancos
 ,CadPlanoContas
 ,CadOrigemContas
 ,ConfigSis
 ,ConfigAtalhos
 ,CadModalidadesPagamento
 ,CadMoedas
 ,CadCotacao
 ,CadComissoes
 ,CadRecursos
 ,CadIncoterms
 ,CadModalidadesImportacao
 ,CadLocaisDesembaraco
 ,CadCondicaoCambial
 ,CadEstados
 ,CadTributos
 ,CadNCM
 ,CadProdutos
 ,CadSeriais
 ,CadDetalhes
 ,CadProdutosDetalhes
 ,CadProdutosLotes
 ,CadProdutosMateriaPrima
 ,CadPlanoContasECF
 ,CadHistoricoPadrao
 ,CadCFOP
 ,CadBeneficiosFiscais
 ,CadConsultaCST
 ,CadCodigosRFB
 ,CadTabelaPISCOFINS
 ,CadUnidadeMedida
 ,CadTipoProduto
 ,CadCores
 ,CadProdutosLinhas
 ,Financeiro
 ,CadTabelaComissoes
 ,CadLancamentoPadrao
 ,FinSolicitacaoNumerario
 ,CtbLancamentos
 ,Fiscal_BloquearPeriodo
 ,Contab_BloquearPeriodo
 ,CadOperacaoFiscal
 ,DespDUIMP
 ,FatPedidoNF
 ,CadDREContabil
 ,CadNavios
 ,Embarques
 ,Container
 ,ConfigCampos
 ,Estoque_SaldoAbertura
 ,DUIMP
 ,ComexProcessoImp
 ,ComexPO
 ,ComexPOImportar
 ,ComexContratoCambio
 ,ComexInvoice
 ,ComexSimulacaoImp
 ,CadLPCO
 ,FiscalNFTerceiros
 ,FiscalNFManifestar
 ,Estoque_Industrializacao
 ,Estoque_ProcessarEstoque
 ,Estoque_Imobilizado
 ,ComexDUIMP
 ,ComexAPI
 ,Backup
 ,AtlasSeguranca
 ,CadInfCompl;(*uses p/gerador*)

function MainForm: TMainForm;
begin
    Result := TMainForm(UniMainModule.GetFormInstance(TMainForm));
end;

procedure TMainForm.cPesquisaChange(Sender: TObject);
var
   i:integer;
   a:boolean;
begin
     if trim(cPesquisa.Text) <> '' then begin
        a := false;
        for i := 0 to Pred(Menu.Items.Count) do begin
            if Copy(AnsiUpperCase(RemoveAcentos(Menu.Items[i].Text)), 1, Length(cPesquisa.Text)) = AnsiUpperCase(cPesquisa.Text) then begin
               Menu.Selected := Menu.Items[i];
               a := true;
               Break;
            end;
        end;
        if not a then begin
           for i := 0 to Pred(Menu.Items.Count) do begin
               if pos(AnsiUpperCase(RemoveAcentos(cPesquisa.Text)), AnsiUpperCase(RemoveAcentos(Menu.Items[i].Text))) > 0 then begin
                  Menu.Selected := Menu.Items[i];
                  Break;
               end;
           end;
        end;
     end;
end;

procedure TMainForm.CriaAba(nFrame: TuniFrame; dFrame: string; Fechar: Boolean);
var
    TabSheet: TUniTabSheet;
    FCurrentFrame: TUniframe;
    i: integer;
begin
     PagePrincipal.Visible := True;
     //Verificando se a tela já está aberta e redireciona a ela.
     for i := 0 to PagePrincipal.PageCount - 1 do begin
         with PagePrincipal do begin
              if Pages[i].Caption = dFrame  then begin
                 PagePrincipal.ActivePageIndex := i;
                 Exit;
              end;
         end;
     end;

     TabSheet             := TUniTabSheet.Create(Self);
     TabSheet.PageControl := PagePrincipal;
     TabSheet.Caption     := dFrame;
     TabSheet.Closable    := Fechar;
     FCurrentFrame        := TUniframeClass(nFrame).Create(TabSheet);
     with FCurrentFrame do begin
          Parent           := TabSheet;
          AlignWithMargins := false;
          Margins.Left     := 0;
          Margins.Right    := 0;
          Margins.Top      := 0;
          Margins.Bottom   := 0;
          Align            := alClient;
     end;
     if uniMainModule.mIdioma <> 'pt-BR' then begin
        TTradutor.TraduzirFormulario(fCurrentFrame, uniMainModule.mIdioma);
     end;
     Refresh;
     PagePrincipal.ActivePage := TabSheet;
end;

procedure TMainForm.mnSairClick(Sender: TObject);
begin
     Close;
end;

procedure TMainForm.bFecharClick(Sender: TObject);
begin
     Close;
end;

// Fecha todas as abas abertas.
procedure TMainForm.bFecharTodosClick(Sender: TObject);
var
   i:integer;
begin
     with PagePrincipal do begin
          if PageCount > 1 then begin
             for i := Pred(PageCount) downto 1 do begin
                 MainForm.PagePrincipal.Pages[i].Free;
             end;
             ActivePageIndex := 0;
             Refresh;
             Alerta.Text := 'Todas as abas foram fechadas!';
             Alerta.Execute;
          end;
     end;
end;

procedure TMainForm.bMenuClick(Sender: TObject);
begin
     Menu.Micro := not Menu.Micro;
     if Menu.Micro then
        pMenu.Width := bMenu.Width
     else
        pMenu.Width := 350;
end;

procedure TMainForm.UniFormBeforeShow(Sender: TObject);
var
   bAtalho : TUniImage;
   Atalhos : TFDQuery;
   mPath   : String;
begin
     // Identificacao do usuario e da empresa.
     with UniMainModule do begin
          lUser.Caption := mUsuarioAtivo;
          lEmpresa.Caption := FormatMaskText('##.###.###/####-##;0', mEmpresaAtiva)+' - '+mNomeEmpresa;
     end;

     // Carrega os atalhos selecionados.
     mPath   := GetDLLPath+'files\images\icones\';
     Atalhos := TFDQuery.Create(nil);

     try
        with Atalhos do begin
             Connection := UniMainModule.Conecta;
             SQL.Clear;
             SQL.Add('select * from Atalhos');
             SQL.Add('where Usuario = :pUsuario');
             ParamByName('pUsuario').AsString := UniMainModule.mUsuarioAtivo;
             Open;
             First;
             while not Eof do begin
                   bAtalho := TUniImage.Create(Self);
                   with bAtalho do begin
                        Parent           := Self.pAtalhos;
                        Visible          := True;
                        Width            := Self.pAtalhos.Height;
                        Caption          := FieldByName('Titulo').AsString;
                        Name             := FieldByName('Form').AsString;
                        ImageIndex       := 21;
                        Align            := alLeft;
                        AlignWithMargins := True;
                        Center           := True;
                        Enabled          := True;
                        Stretch          := True;
                        Cursor           := crHandPoint;
                        Tag              := FieldByName('Id').AsInteger;
                        Hint             := FieldByName('Titulo').AsString;
                        ShowHint         := True;

                        JSInterface.JSConfig('cls',['icone-sombra']);
                        if FileExists(mPath+FieldByName('Icone').AsString) then
                           Picture.LoadFromFile(mPath+FieldByName('Icone').AsString)
                        else
                           if FileExists(mPath+'Atalho.png') then
                              Picture.LoadFromFile(mPath+'Atalho.png');

                        OnClick := Self.Botao_Atalho;
                        ClientEvents.ExtEvents.Values['click'] := '';
                        ScreenMask.Enabled := True;
                        ScreenMask.Message := 'Carregando '+ FieldByName('Titulo').AsString+', aguarde...';
                   end;
                   next;
             end;
        end;
     finally
        Atalhos.Free;
     end;
end;

procedure TMainForm.botao_Atalho(Sender: TObject);
var
   frameClass: TClass;
begin
     FrameClass := FindClass((Sender as TUniImage).Name);
     CriaAba(TuniFrame(FrameClass), (Sender as TUniImage).Caption, true);
end;

procedure TMainForm.UniFormCreate(Sender: TObject);
begin
     // Cria o menu principal.
     CriaMenu(MenuPrincipal);

     // Tradução do form principal.
     if uniMainModule.mIdioma <> 'pt-BR' then begin
        TTradutor.TraduzirFormulario(self, uniMainModule.mIdioma);
     end;
end;

procedure TMainForm.UniFormShow(Sender: TObject);
begin
     with UniMainModule do begin
          if FileExists(mLogoAtlas)   then iLogoAtlas.Picture.LoadFromFile(mLogoAtlas);
          if FileExists(mLogoCyber)   then iLogoCyber.Picture.LoadFromFile(mLogoCyber);
          if FileExists(mFotoUsuario) then iFoto.Picture.LoadFromFile(mFotoUsuario);
          if FileExists(mLogoEmpresa) then iLogoEmpresa.Picture.LoadFromFile(mLogoEmpresa);
     end;
end;

procedure TMainForm.CriaMenu(l_menu: TUniMenuItems);
var
   MenuItemList: TDictionary<Integer, TUniMenuItem>;
   MenuItem: TUniMenuItem;
   ParentMenuItem : TUniMenuItem;
begin
     MenuItemList := TDictionary<Integer, TUniMenuItem>.Create;
     try
        with TabMenu do begin
             close;
             sql.clear;
             sql.add('select * from MenuPrincipal order by isnull(Ordem, id * 10), id');
             open;

             // ETAPA 1 - Criar todos os itens do menu.
             first;
             while not eof do begin
                   MenuItem         := TUniMenuItem.Create(Self);
                   MenuItem.Caption := FieldByName('Caption').AsString;
                   MenuItem.Tag     := FieldByName('ID').AsInteger;
                   MenuItem.Hint    := FieldByName('Form').AsString;
                   MenuItem.Name    := FieldByName('Nome').AsString;

                   if FieldByName('Icone').IsNull then
                      MenuItem.ImageIndex := -1
                   else
                      MenuItem.ImageIndex := FieldByName('Icone').AsInteger;

                   // Associar os eventos.
                   if FieldByName('Nome').AsString = 'mnSair' then
                      MenuItem.OnClick := mnSairClick
                   else
                      if not FieldByName('Form').IsNull then MenuItem.OnClick := MenuClick;

                   // Adicionar ao dicionário.
                   MenuItemList.Add(FieldByName('ID').AsInteger, MenuItem);
                   next;
             end;

             // ETAPA 2 - Montar a hierarquia do menu.
             first;
             while not Eof do begin
                   MenuItem := MenuItemList[FieldByName('ID').AsInteger];
                   if FieldByName('ParentID').IsNull then begin
                      MenuPrincipal.Items.Add(MenuItem);
                   end else begin
                      if MenuItemList.TryGetValue(FieldByName('ParentID').AsInteger, ParentMenuItem) then begin
                         ParentMenuItem.Add(MenuItem);
                      end;
                   end;
                   next;
             end;
        end;
     finally
        MenuItemList.Free;
     end;
end;

procedure TMainForm.MenuClick(Sender: TObject);
var
  FrameClass: TClass;
begin
     // Localizar a classe registrada pelo nome.
     FrameClass := FindClass((Sender as TWebTreeMenuNode).AttachedMenuItem.Hint);
     with Tabmenu do begin
          sql.clear;
          sql.add('select * from MenuPrincipal where id = :pid');
          parambyname('pid').value := (Sender as TWebTreeMenuNode).AttachedMenuItem.tag;
          open;
          if FrameClass.InheritsFrom(TUniFrame) then begin
             CriaAba(TuniFrame(FrameClass), fieldbyname('Titulo').asstring, true);
          end;
     end;
end;

initialization
  RegisterAppFormClass(TMainForm);

  (* Devem ser registrados aqui todos os frames que serão chamados pelo menu principal *)
  RegisterClass(TfCadEmpresas);
  RegisterClass(TfCadUsuarios);
  RegisterClass(TfCadPaises);
  RegisterClass(TfCadMunicipios);
  RegisterClass(TfCadDestinatarios);
  RegisterClass(TfCadServicos);
  RegisterClass(TfCadAlugueis);
  RegisterClass(TfCadTiposDocumentos);
  RegisterClass(TfCadRamoAtividade);
  RegisterClass(TfCadNivelClassificacao);
  RegisterClass(TfCadPlanoContas);
  RegisterClass(TfCadDREGrupos);
  RegisterClass(TfCadDRE);
  RegisterClass(TfCadCentroCusto);
  RegisterClass(TTelaLogin);
  RegisterClass(TfCadBancos);
  RegisterClass(TfCadOrigemContas);
  RegisterClass(TfConfigSis);
  RegisterClass(TfCadModalidadesPagamento);
  RegisterClass(TfCadMoedas);
  RegisterClass(TfCadCotacao);
  RegisterClass(TfCadComissoes);
  RegisterClass(TfCadRecursos);
  RegisterClass(TfCadIncoterms);
  RegisterClass(TfCadModalidadesImportacao);
  RegisterClass(TfCadLocaisDesembaraco);
  RegisterClass(TfCadCondicaoCambial);
  RegisterClass(TfCadEstados);
  RegisterClass(TfCadProdutos);
  RegisterClass(TfCadTributos);
  RegisterClass(TfCadNCM);
  RegisterClass(TfCadSeriais);
  RegisterClass(TfCadDetalhes);
  RegisterClass(TfCadProdutosDetalhes);
  RegisterClass(TfCadProdutosLotes);
  RegisterClass(TfCadProdutosMateriaPrima);
  RegisterClass(TfCadHistoricoPadrao);
  RegisterClass(TfCadCFOP);
  RegisterClass(TfCadBeneficiosFiscais);
  RegisterClass(TfCadConsultaCST);
  RegisterClass(TfCadCodigosRFB);
  RegisterClass(TfCadTabelaPISCOFINS);
  RegisterClass(TfCadUnidadeMedida);
  RegisterClass(TfCadTipoProduto);
  RegisterClass(TfCadCores);
  RegisterClass(TfCadProdutosLinhas);
  RegisterClass(TfCadDREContabil);
  RegisterClass(TfFinanceiro);
  RegisterClass(TfCadLancamentoPadrao);
  RegisterClass(TfFinSolicitacaoNumerario);
  RegisterClass(TfCtbLancamentos);
  RegisterClass(TfFiscal_BloquearPeriodo);
  RegisterClass(TfContab_BloquearPeriodo);
  RegisterClass(TfCadOperacaoFiscal);
  RegisterClass(TfComexProcessoImp);
  RegisterClass(TfComexSimulacaoImp);
  RegisterClass(TfConfigAtalhos);
  RegisterClass(TfDespDUIMP);
  RegisterClass(TfFatPedidoNF);
  RegisterClass(TfCadNavios);
  RegisterClass(TfEmbarques);
  RegisterClass(TfContainer);
  RegisterClass(TfConfigCampos);
  RegisterClass(TfEstoque_SaldoAbertura);
  RegisterClass(TfComexPO);
  RegisterClass(TfComexPOImportar);
  RegisterClass(TfComexContratoCambio);
  RegisterClass(TfComexInvoice);
  RegisterClass(TfCadLPCO);
  RegisterClass(TfFiscalNFTerceiros);
  RegisterClass(TfFiscalNFManifestar);
  RegisterClass(TfEstoque_Industrializacao);
  RegisterClass(TfEstoque_ProcessarEstoque);
  RegisterClass(TfEstoque_Imobilizado);
  RegisterClass(TfBackup);
  RegisterClass(TfCadInfCompl);
  (*RegisterClass p/gerador*)


end.
