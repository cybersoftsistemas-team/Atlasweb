unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, uniGUITypes, uniGUIAbstractClasses, uniGUIClasses, uniGUIRegClasses, uniGUIForm, uniGUIBaseClasses, uniPanel, uniPageControl,
  uniGUIFrame, Vcl.Imaging.pngimage, uniImage, Vcl.Imaging.jpeg, uniImageList, uniTreeView, uniTreeMenu, uniMainMenu, Vcl.Menus, uniLabel, uniScrollBox, uniEdit, Funcoes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Generics.Collections,
  uniSweetAlert, uniButton, uniBitBtn, uniSpeedButton, Vcl.AppEvnts, uniMemo;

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
//    procedure mnBackupClick(Sender: TObject);
    procedure bFecharTodosClick(Sender: TObject);
    procedure bMenuClick(Sender: TObject);
    procedure botao_Atalho(Sender: TObject);
    procedure UniFormBeforeShow(Sender: TObject);
    procedure UniFormCreate(Sender: TObject);
    procedure UniButton1Click(Sender: TObject);
    procedure bFecharClick(Sender: TObject);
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
 ,Backup;(*uses p/gerador*)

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
//     TabSheet.AlignmentControl := uniAlignmentClient;
//     TabSheet.AlignmentControl := uniAlignmentServer;
//     TabSheet.Layout           := 'fit';

     FCurrentFrame := TUniframeClass(nFrame).Create(TabSheet);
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
{
procedure TMainForm.CriaAba(nFrame: TUniFrame; dFrame: string; Fechar: Boolean);
var
    TabSheet      : TUniTabSheet;
    FCurrentFrame : TUniFrame;
    i             : Integer;
begin
     PagePrincipal.Visible := True;

     // Verificando se a tela já está aberta.
     for i := 0 to PagePrincipal.PageCount - 1 do begin
         if PagePrincipal.Pages[i].Caption = dFrame then begin
            PagePrincipal.ActivePageIndex := i;
            Exit;
         end;
     end;

     // Criando a aba.
     TabSheet                  := TUniTabSheet.Create(Self);
     TabSheet.PageControl      := PagePrincipal;
     TabSheet.Caption          := dFrame;
     TabSheet.Closable         := Fechar;
     TabSheet.AlignmentControl := uniAlignmentClient;
     TabSheet.Layout           := 'fit';

     // Criando o frame.
     FCurrentFrame := TUniFrameClass(nFrame).Create(TabSheet);

     with FCurrentFrame do begin
          Parent           := TabSheet;
          AlignWithMargins := False;
          Margins.Left     := 0;
          Margins.Right    := 0;
          Margins.Top      := 0;
          Margins.Bottom   := 0;
          Align            := alClient;
     end;

     // Traduzindo o formulário.
     if UniMainModule.mIdioma <> 'pt-BR' then begin
        TTradutor.TraduzirFormulario(FCurrentFrame, UniMainModule.mIdioma);
     end;

     PagePrincipal.ActivePage := TabSheet;
end;
}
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

procedure TMainForm.UniButton1Click(Sender: TObject);
begin
     fDUIMP.ShowModal;
end;

procedure TMainForm.UniFormBeforeShow(Sender: TObject);
var
   bAtalho: TuniImage;
   Atalhos: TFDQuery;
   mPath  : string;
begin
     // Carrega os atalhos selecionados.
     //lVersao.Caption := 'Versão '+VersaoEXE(Application.ExeName);
     mPath   := GetDLLPath+'files\images\icones\';
     Atalhos := TFDQuery.Create(nil);
     with Atalhos do begin
          Connection := UniMainModule.Conecta;
          sql.clear;
          sql.add('select * from Atalhos where Usuario = :pUsuario');
          parambyname('pUsuario').asstring := UniMainModule.mUsuarioAtivo;
          open;
          first;
          while not eof do begin
                bAtalho := TuniImage.Create(self);
                with bAtalho do begin
                     Parent           := MainForm.pAtalhos;
                     visible          := true;
                     width            := MainForm.pAtalhos.Height;
                     Caption          := fieldbyname('Titulo').asstring;
                     Name             := fieldbyname('Form').asstring;
                     ImageIndex       := 21;
                     align            := alLeft;
                     AlignWithMargins := true;
                     center           := true;
                     Enabled          := true;
                     stretch          := true;
                     Cursor           := crHandPoint;
                     tag              := fieldbyname('Id').asinteger;
                     hint             := fieldbyname('Titulo').asstring;
                     ShowHint         := true;
                     JSInterface.JSConfig('cls', ['icone-sombra']);
                     if fileexists(mpath+fieldbyname('Icone').asstring) then begin
                        Picture.LoadFromFile(mpath+fieldbyname('Icone').asstring);
                     end else begin
                        Picture.LoadFromFile(mpath+'Atalho.png');
                     end;
                     OnClick := MainForm.Botao_Atalho;

                     // Definição da mascara de abertura dos módulos.
                     JSInterface.JSConfig('cls', ['icone-sombra']);
                     ClientEvents.ExtEvents.Values['click'] := '';
                     ScreenMask.Enabled := True;
                     ScreenMask.Message := 'Carregando '+fieldbyname('Titulo').asstring+', aguarde...';
                end;
                next;
          end;
     end;
     freeandnil(Atalhos);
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

procedure TMainForm.CriaMenu(l_menu: TuniMenuItems);
var
   MenuItemList: TDictionary<Integer, TUniMenuItem>;
   MenuItem: TUniMenuItem;
   ParentMenuItem: TUniMenuItem;
begin
     MenuItemList := TDictionary<Integer, TUniMenuItem>.Create;
     with Tabmenu do begin
          sql.clear;
          sql.add('select * from MenuPrincipal order by id, ParentID');
          open;
          first;
          try
             // Pega os itens da tabela.
             while not Eof do begin
                   // Criar o item do menu.
                   MenuItem         := TUniMenuItem.Create(Self);
                   MenuItem.Caption := FieldByName('Caption').AsString;
                   MenuItem.Tag     := FieldByName('ID').AsInteger;
                   MenuItem.Hint    := FieldByName('Form').AsString;
                   MenuItem.Name    := FieldByName('Nome').AsString;
                   // Associar um evento, se existir nome do frame informado.
                   MenuItem.ImageIndex := iif(FieldByName('Icone').isnull, -1, FieldByName('Icone').AsInteger);

                   if (not FieldByName('Form').isnull) and (fieldByName('Nome').AsString <> 'mnSair') then begin
                      MenuItem.OnClick := MenuClick;
                   end;
                   if fieldByName('Nome').asstring = 'mnSair' then begin
                      MenuItem.OnClick := mnSairClick;
                   end;
                   // Encontrar o pai, se houver.
                   if not FieldByName('ParentID').IsNull then begin
                      ParentMenuItem := MenuItemList[FieldByName('ParentID').AsInteger];
                      if Assigned(ParentMenuItem) then
                         ParentMenuItem.Add(MenuItem);
                   end else begin
                      MenuPrincipal.Items.Add(MenuItem);
                   end;
                   // Adicionar ao dicionário.
                   MenuItemList.Add(FieldByName('ID').AsInteger, MenuItem);
                   Next;
             end;
          finally
             MenuItemList.Free;
          end;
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

(*
procedure TMainForm.mnBackupClick(Sender: TObject);
var
   Q: TFDQuery;
   Bancos: TStringList;
   i: Integer;
   mBanco,mArquivo,mData,pPasta: string;
begin
     Q      := TFDQuery.Create(nil);
     Bancos := TStringList.Create;
     pPasta := 'c:\Backup';
     try
        Q.Connection := uniMainModule.Conecta;

        // Lista todos os bancos online, exceto tempdb.
        with Q.SQL do begin
             Clear;
             Add('select name');
             Add('from sys.databases');
             Add('where state_desc = ''ONLINE''');
             Add('  and database_id <> 2');
             Add('  and source_database_id is null');
             Add('order by name');
        end;

        Q.Open;
        while not Q.Eof do begin
              Bancos.Add(Q.FieldByName('name').AsString);
              Q.Next;
        end;
        Q.Close;

        if not pPasta.EndsWith('\') then pPasta := pPasta + '\';
        mData := FormatDateTime('yyyymmdd_hhnnss', Now);
        for i := 0 to Bancos.Count - 1 do begin
            mBanco   := Bancos[i];
            mArquivo := pPasta + mBanco + '_' + mData + '.bak';

            try
               with Q.SQL do begin
                    Clear;
                    Add('backup database ' + QuotedStr(mBanco));
                    Add('to disk = :Arquivo');
                    Add('with init, checksum, stats = 10');
               end;

               // Identificadores de banco precisam de colchetes,
               // não de aspas simples.
               Q.SQL[0] := 'backup database [' + StringReplace(mBanco, ']', ']]', [rfReplaceAll]) + ']';
               Q.ParamByName('Arquivo').AsString := mArquivo;
               //pLog.Add('Iniciando backup: ' + mBanco);
               alerta.Text := 'Iniciando backup: ' + mBanco;
               Q.ExecSQL;
               //pLog.Add('Backup concluído: ' + mArquivo);
            except
               on E: Exception do begin
                  //pLog.Add('ERRO no banco: ' + mBanco);
                  //pLog.Add(E.Message);
               end;
            end;
        end;
        //pLog.Add('Processamento finalizado.');
     finally
        Bancos.Free;
        Q.Free;
     end;
end;
*)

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
  (*RegisterClass p/gerador*)


end.
