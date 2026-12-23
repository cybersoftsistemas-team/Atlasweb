unit ComexPOImportar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, uniGUITypes, uniGUIAbstractClasses, uniGUIClasses, comObj, UniPageControl, uniDBGrid, uniPanel,
  uniSpeedButton, REST.Authenticator.OAuth, REST.Client, REST.Response.Adapter, System.JSON, MaskUtils, uniGUIForm, uniButton, uniEdit, uniBasicGrid, uniGUIBaseClasses,
  uniComboBox, uniSpinEdit, FireDAC.Comp.Client, Data.DB, uniSweetAlert, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.Menus, uniMainMenu, FireDAC.Comp.DataSet, Datasnap.DBClient, uniMemo, uniStringGrid, uniProgressBar,
  uniFileUpload, uniScreenMask, uniListBox, System.IOUtils, REST.Types, REST.Authenticator.OAuth.WebForm.Win, Data.Bind.Components, Data.Bind.ObjectScope, uniMultiItem, uniCheckBox, uniBitBtn;

type
  THackControl = class(TUniControl);
  TfComexPOImportar = class(TUniForm)
    Panel1: TUniPanel;
    dstPlanPO: TDataSource;
    tPlanPO: TClientDataSet;
    tPlanPOItem: TSmallintField;
    tPlanPONCM: TStringField;
    tPlanPONet_Qty: TFloatField;
    tPlanPOUnidade: TStringField;
    tPlanPOTotal_Qty: TFloatField;
    tPlanPOCodigo_Mercadoria: TSmallintField;
    tPlanPOUnit_Price: TCurrencyField;
    tPlanPOTotal: TCurrencyField;
    tPlanPODescricao: TStringField;
    tPlanPOPackage_Type: TStringField;
    tPlanPOQty_Pkgs: TIntegerField;
    Progresso: TUniProgressBar;
    dstPlanCli: TDataSource;
    tPlanCli: TClientDataSet;
    Pasta: TUniPageControl;
    TabSheet1: TUniTabSheet;
    TabSheet2: TUniTabSheet;
    cLinhaIniPO: TuniSpinEdit;
    cLinhaFimPO: TuniSpinEdit;
    GradePO: TUniDBGrid;
    cArquivoPO: TUniFileUploadButton;
    bImportarPO: TUniButton;
    tPlanCliCodigo: TIntegerField;
    tPlanCliCodigo_Fabricante: TStringField;
    tPlanCliTipo: TIntegerField;
    tPlanCliUnidade: TStringField;
    tPlanCliQuantidade_Unidade: TFloatField;
    tPlanCliNCM: TStringField;
    tPlanCliPeso_Liquido: TFloatField;
    tPlanCliPeso_Bruto: TFloatField;
    tPlanCliDescricao_Reduzida: TStringField;
    tPlanCliDescricao: TStringField;
    tPlanCliDescricao_Ingles: TStringField;
    tPlanCliAliquota_IPI: TFloatField;
    tPlanCliAliquota_II: TFloatField;
    tPlanCliAliquota_PIS: TFloatField;
    tPlanCliAliquota_COFINS: TFloatField;
    tPlanCliTipo_Item: TSmallintField;
    tPlanCliValor_IPI: TFloatField;
    tPlanCliClasseEnquadra_IPI: TStringField;
    tPlanCliDumping_Valor: TFloatField;
    tPlanCliFornecedor: TIntegerField;
    tPlanCliFabricante: TIntegerField;
    tPlanCliValor_Venda: TCurrencyField;
    tPlanCliValor_CustoMedio: TCurrencyField;
    tPlanCliValor_Entrada: TCurrencyField;
    tPlanCliTipo_Conversao: TStringField;
    tPlanCliReducao_COFINS: TFloatField;
    tPlanCliReducao_PIS: TFloatField;
    tPlanCliLinha: TSmallintField;
    tPlanCliGTIN: TStringField;
    tPlanCliUnidade_Origem: TStringField;
    tPlanCliGTIN_Unidade: TStringField;
    tPlanCliLargura: TFloatField;
    tPlanCliComprimento: TFloatField;
    tPlanCliAltura: TFloatField;
    tPlanCliICMS_Reducao: TFloatField;
    tPlanCliQuantidade_Volumes: TFloatField;
    tPlanCliSelecionado: TBooleanField;
    tPlanCliDumping: TBooleanField;
    tPlanCliReciclavel: TBooleanField;
    tPlanCliCodigo_ANP: TStringField;
    tPlanCliCodigo_Provisorio: TIntegerField;
    tPlanCliReducao_IPI: TFloatField;
    tPlanCliReducao_II: TFloatField;
    tPlanCliAcordo_TarifarioII: TFloatField;
    tPlanCliAcordo_TarifarioIPI: TFloatField;
    tPlanCliEntrada_ST: TBooleanField;
    tPlanCliDesativado: TBooleanField;
    tPlanCliCusto_Seletivo: TBooleanField;
    tPlanCliPIS_Nota: TFloatField;
    tPlanCliCOFINS_Nota: TFloatField;
    tPlanCliDetalhe_Especifico: TStringField;
    tPlanCliICMS_DentroEstado: TFloatField;
    tPlanCliICMS_ForaEstado: TFloatField;
    tPlanCliPIS_NotaSaida: TFloatField;
    tPlanCliCOFINS_NotaSaida: TFloatField;
    tPlanCliCAMEX: TBooleanField;
    tPlanCliTabela_CAMEX: TBooleanField;
    tPlanCliPotencia_Motor: TStringField;
    tPlanCliCilindradas: TStringField;
    tPlanCliTipo_Combustivel: TStringField;
    tPlanCliCapacidade_Tracao: TFloatField;
    tPlanCliDistancia_Eixos: TStringField;
    tPlanCliTipo_Pintura: TStringField;
    tPlanCliTipo_Veiculo: TStringField;
    tPlanCliEspecie_Veiculo: TStringField;
    tPlanCliCondicao_VIN: TStringField;
    tPlanCliCondicao_Veiculo: TStringField;
    tPlanCliPassageiros: TSmallintField;
    tPlanCliCodigo_MarcaModelo: TStringField;
    tPlanCliValor_VendaA: TCurrencyField;
    tPlanCliValor_VendaB: TCurrencyField;
    tPlanCliValor_VendaC: TCurrencyField;
    tPlanCliValor_VendaD: TCurrencyField;
    tPlanCliValor_VendaE: TCurrencyField;
    tPlanCliModalidade: TSmallintField;
    tPlanCliFCP: TBooleanField;
    tPlanCliLote_Obrigatorio: TBooleanField;
    tPlanCliProducao_Nacional: TBooleanField;
    tPlanCliRegistro_ANVISA: TStringField;
    tPlanCliVencimento_ANVISA: TDateTimeField;
    tPlanCliProcesso_ANVISA: TStringField;
    tPlanCliSerial_Obrigatorio: TBooleanField;
    tPlanCliValor_ConsumidorFinal: TCurrencyField;
    tPlanCliOrigem: TStringField;
    tPlanCliEscala_Relevante: TBooleanField;
    tPlanCliCNPJ_Fabricante: TStringField;
    tPlanCliDescricao_ANP: TStringField;
    tPlanCliPercentual_GLP: TFloatField;
    tPlanCliPercentual_GLGNN: TFloatField;
    tPlanCliPercentual_GLGNI: TFloatField;
    tPlanCliValor_Partida: TCurrencyField;
    tPlanCliPreco_MaxConsumidor: TCurrencyField;
    tPlanCliValor_ME: TCurrencyField;
    tPlanCliBeneficio_Fiscal: TStringField;
    tPlanCliICMS_DentroEstadoSimples: TFloatField;
    tPlanCliMateria_Prima: TBooleanField;
    tPlanCliICMS_EstadoEntrada: TFloatField;
    tPlanCliICMS_ForaEstadoEntrada: TFloatField;
    tPlanCliServico: TBooleanField;
    tPlanCliClassificacao: TStringField;
    tPlanCliRequer_LI: TBooleanField;
    tPlanCliCliente: TSmallintField;
    tPlanCliOrgao_AnuenteImp: TSmallintField;
    tPlanCliOrgao_AnuenteExp: TSmallintField;
    tPlanCliFornecedor_Nome: TStringField;
    cApagarPO: TUniCheckBox;
    tmp: TFDQuery;
    bImportarCli: TUniButton;
    blayout: TUniButton;
    LayImp: TFDQuery;
    dsLayInp: TDataSource;
    dstNCM: TDataSource;
    vConv: TRESTResponseDataSetAdapter;
    tNCM: TFDMemTable;
    tNCMNCM: TStringField;
    tNCMII: TFloatField;
    tNCMPIS: TFloatField;
    tNCMCOFINS: TFloatField;
    tNCMEX: TBooleanField;
    tNCMNVE: TBooleanField;
    tNCMCEST: TBooleanField;
    tNCMAntD: TBooleanField;
    tNCMCIDE: TFloatField;
    tNCMUM: TStringField;
    tNCMTexto: TStringField;
    tNCMIPI: TFloatField;
    tNCMICMS: TStringField;
    RClient: TRESTClient;
    RRequest: TRESTRequest;
    RResponse: TRESTResponse;
    RAutentica: TOAuth2Authenticator;
    tNCMLI: TBooleanField;
    TabSheet3: TUniTabSheet;
    cLog: TUniMemo;
    LayoutImportacao: TFDQuery;
    NCM: TFDQuery;
    POItens: TFDQuery;
    Produtos: TFDQuery;
    Alerta: TUniSweetAlert;
    dsProdutos: TDataSource;
    dsPOItens: TDataSource;
    dsNCM: TDataSource;
//    dsprodutos: TDataSource;
    dsLayoutImportacao: TDataSource;
    EComm: TFDQuery;
    ECommRegistro: TIntegerField;
    ECommAtivo: TBooleanField;
    ECommTempo_Verificacao: TSmallintField;
    ECommURL: TStringField;
    ECommConsumer_Key: TStringField;
    ECommconsumer_Secret: TStringField;
    ECommToken: TMemoField;
    dsEComm: TDataSource;
    bSair: TUniSpeedButton;
    cArqPO: TUniEdit;
    UniFileUpload1: TUniFileUpload;
    UniPanel1: TUniPanel;
    cArqProd: TUniEdit;
    bArqProd: TUniFileUploadButton;
    cLinhaIniCli: TUniSpinEdit;
    cCodigo: TUniCheckBox;
    cLinhaFimCli: TUniSpinEdit;
    UniPanel2: TUniPanel;
    Grade: TUniStringGrid;
    UniPanel3: TUniPanel;
    cCampos: TUniListBox;
    UniPanel4: TUniPanel;
    bAdicionar: TUniSpeedButton;
    bExcluir: TUniSpeedButton;
    GradeProd: TUniDBGrid;
    cApagarCli: TUniCheckBox;
    procedure cApagarPOClick(Sender: TObject);
    procedure bImportarCliClick(Sender: TObject);
    procedure cApagarCliClick(Sender: TObject);

    procedure blayoutClick(Sender: TObject);
    procedure cLinhaIniPOChange(Sender: TObject);
//    procedure bCancelarClick(Sender: TObject);
//    procedure LigaBotoes(Estado:boolean);
//    procedure bSalvarClick(Sender: TObject);
    procedure bExcluirClick(Sender: TObject);
    procedure bAdicionarClick(Sender: TObject);
//    procedure bEditarClick(Sender: TObject);
    procedure bFecharClick(Sender: TObject);
    procedure bPesquisaClick(Sender: TObject);
    procedure POAfterPost(DataSet: TDataSet);
    procedure POBeforeDelete(DataSet: TDataSet);
    procedure ImportarCli;
    procedure bSairClick(Sender: TObject);
    procedure cArquivoPOCompleted(Sender: TObject; AStream: TFileStream);
    procedure bArqProdCompleted(Sender: TObject; AStream: TFileStream);
    procedure cArqProdChangeValue(Sender: TObject);
    procedure UniFileUpload1Completed(Sender: TObject; AStream: TFileStream);
    procedure AbrePlanilhaProd;
    procedure ImportarPO;
    procedure AbrePlan;
    procedure CapturaClick(Sender: TObject);
    procedure MontaMenu;
    procedure SalvaLayout;
    function PegaColuna(Campo: string): integer;
    function BuscaJson(NCM: string): boolean;
    procedure AbrirPlanilha(AStream: TStream);
    procedure LerExcelParaGrid(const Arquivo: string; Grid: TuniStringGrid);
    procedure cCamposDblClick(Sender: TObject);
    procedure UniFormCreate(Sender: TObject);
  private
    { Private declarations }
//    procedure AbrePlanilhaPO;
    FMenuCampos: TUniPopupMenu;
    procedure LimpaCampos;
  public
    Excel: Variant;
    mColuna: integer;
    mRegistro, mExport: Integer;
  end;

function fComexPOImportar: TfComexPOImportar;

implementation

uses MainModule, Main, ServerModule, AtlasLeitorXLSX, Funcoes;

{$R *.dfm}

function fComexPOImportar: TfComexPOImportar;
begin
    Result := TfComexPOImportar(UniMainModule.GetFormInstance(TfComexPOImportar));
end;

procedure TfComexPOImportar.UniFileUpload1Completed(Sender: TObject; AStream: TFileStream);
var
  Arquivo: string;
begin
    Arquivo := UniServerModule.FilesFolderPath + UniFileUpload1.FileName;
    AStream.Position := 0;
    with TFileStream.Create(Arquivo, fmCreate) do begin
         try
            CopyFrom(AStream, 0);
         finally
            Free;
         end;
    end;
end;

procedure TfComexPOImportar.UniFormCreate(Sender: TObject);
var
  i:integer;
begin
     Pasta.ActivePageIndex := 0;
     clog.Clear;
     cCampos.text := '';
     with POItens do begin
          open;
          for i := 0 to pred(FieldCount) do begin
              cCampos.Items.Add(fields[i].FieldName);
          end;
     end;
     // Purchase order.
     with tPlanPO do begin
          close;
          CreateDataSet;
          Open;
     end;
     // Produtos do Clientes.
     with tPlanCli do begin
          close;
          CreateDataSet;
          Open;
     end;
     with LayImp do begin
          sql.Clear;
          sql.Add('select * from LayoutImportacao');
          sql.Add('where Tabela = ''POItens'' ');
          sql.Add('order by Coluna');
          //sql.SaveToFile('c:\temp\Importa_Excel.sql');
          Open;
          cLinhaIniCli.value := fieldbyname('LinhaIni').asinteger;
          cLinhaFimCli.value := fieldbyname('LinhaFim').asinteger;
     end;
end;

procedure TfComexPOImportar.cArquivoPOCompleted(Sender: TObject; AStream: TFileStream);
begin
     cArqPO.Text := cArquivoPO.FileName;
end;

procedure TfComexPOImportar.cCamposDblClick(Sender: TObject);
begin
     Grade.Cells[Grade.Col, 0] := cCampos.Items[cCampos.ItemIndex];
     cCampos.Items.Delete(cCampos.ItemIndex);
end;

procedure TfComexPOImportar.cLinhaIniPOChange(Sender: TObject);
begin
     if cLinhaFimPO.Value < cLinhaIniPO.value then begin
        cLinhaFimPO.value := cLinhaIniPO.Value;
     end;
end;

procedure TfComexPOImportar.AbrirPlanilha(AStream: TStream);
var
  FileName: string;
  Dest: TFileStream;
begin
     // monta o nome completo do arquivo
     FileName := IncludeTrailingPathDelimiter(UniServerModule.FilesFolderPath) + bArqProd.FileName;
     // apenas para visualizar
     cArqProd.Text := FileName;

     // salva o arquivo recebido
     Dest := TFileStream.Create(FileName, fmCreate);
     try
       AStream.Position := 0;
       Dest.CopyFrom(AStream, AStream.Size);
       // garante gravação completa
       Dest.Position := 0;
     finally
       Dest.Free;
     end;

     // confirma existência
     if not FileExists(FileName) then begin
        ShowMessage('Arquivo não foi salvo.');
        Exit;
     end;

     // abre no Excel
     try
       Excel := CreateOleObject('Excel.Application');
       Excel.Visible := false;
       Excel.DisplayAlerts := False;
       Excel.WorkBooks.Open(FileName);
     except
       on E: Exception do
         ShowMessage('Erro ao abrir Excel: ' + E.Message);
     end;
end;

// Carrega os dados da planilha do EXCEL.
procedure TfComexPOImportar.AbrePlanilhaProd;
var
   mLin: integer;
   mDir: string;
begin
      try
         mDir               := UniServerModule.FilesFolderPath + bArqProd.FileName;
         Progresso.Visible  := true;
         Progresso.Max      := cLinhaFimCli.value - cLinhaIniCli.value;
         Progresso.Position := 0;
         with tPlanCli do begin
              open;
              emptydataset;

              for mLin := cLinhaIniCli.value to cLinhaFimCli.value do begin
                  if trim(Excel.Cells.Item[mLin, 5].value) = '' then 
                     break;

                  with tmp do begin
                       if trim(Excel.Cells.Item[mLin, 02].value) <> '' then begin
                          sql.Clear;
                          sql.Add('select Codigo from Produtos where Codigo_Fabricante = '+Excel.Cells.Item[mLin, 02].value);
                          Open;
                       end else begin
                          sql.Clear;
                          sql.Add('select Codigo from Produtos where Descricao = '+QuotedStr(trim(Excel.Cells.Item[mLin, 05].value)));
                          Open;
                       end;
                  end;
                  append;
                       if tmp.RecordCount > 0 then begin
                          fieldbyname('Codigo').Value := tmp.FieldByName('Codigo').asinteger;
                       end else begin
                          fieldbyname('Codigo').Value := Excel.Cells.Item[mLin, 01].value;
                       end;

                       FieldByname('Codigo_Fabricante').Value        := Excel.Cells.Item[mLin, 02].value;
                       FieldByname('Fornecedor').Value               := Excel.Cells.Item[mLin, 03].value;
                       FieldByname('Fornecedor_Nome').Value          := Excel.Cells.Item[mLin, 04].value;
                       FieldByname('Descricao').Value                := Excel.Cells.Item[mLin, 05].value;
                       FieldByname('Descricao_Ingles').Value         := Excel.Cells.Item[mLin, 06].value;
                       FieldByname('Descricao_Reduzida').Value       := Copy(Excel.Cells.Item[mLin, 05].value, 1, 60);
                       FieldByname('Detalhe_Especifico').Value       := Excel.Cells.Item[mLin, 07].value;
                       FieldByname('Linha').Value                    := Excel.Cells.Item[mLin, 08].value;
                       FieldByname('GTIN').Value                     := Excel.Cells.Item[mLin, 09].value;
                       FieldByname('GTIN_Unidade').Value             := Excel.Cells.Item[mLin, 10].value;
                       FieldByname('Fabricante').Value               := Excel.Cells.Item[mLin, 12].value;
                       FieldByname('NCM').Value                      := Excel.Cells.Item[mLin, 13].value;
                       FieldByname('Unidade').Value                  := Excel.Cells.Item[mLin, 14].value;
                       FieldByname('Quantidade_Unidade').Value       := Excel.Cells.Item[mLin, 15].value;
                       FieldByname('Valor_Venda').Value              := Excel.Cells.Item[mLin, 16].value;
                       FieldByname('Valor_ME').Value                 := Excel.Cells.Item[mLin, 17].value;
                       FieldByname('Aliquota_IPI').Value             := Excel.Cells.Item[mLin, 18].value;
                       FieldByname('Valor_IPI').Value                := Excel.Cells.Item[mLin, 19].value;
                       FieldByname('Aliquota_II').Value              := Excel.Cells.Item[mLin, 20].value;
                       FieldByname('Dumping_Valor').Value            := Excel.Cells.Item[mLin, 26].value;
                       FieldByname('Peso_Liquido').Value             := Excel.Cells.Item[mLin, 27].value;
                       FieldByname('Peso_Bruto').Value               := Excel.Cells.Item[mLin, 28].value;
                       FieldByname('Valor_Venda').Value              := Excel.Cells.Item[mLin, 29].value;
                       if Excel.Cells.Item[mLin, 30].value = 'CONTA PRÓPRIA' then FieldByname('Modalidade').Value := 1;
                       if Excel.Cells.Item[mLin, 30].value = 'CONTA ORDEM'   then FieldByname('Modalidade').Value := 2;
                       if Excel.Cells.Item[mLin, 30].value = 'ENCOMENDA'     then FieldByname('Modalidade').Value := 3;
                       FieldByname('FCP').Value                      := iif(Excel.Cells.Item[mLin, 31].value = 'S', true, false);
                       FieldByname('Dumping').Value                  := iif(Excel.Cells.Item[mLin, 32].value = 'S', true, false);
                       FieldByname('CAMEX').Value                    := iif(Excel.Cells.Item[mLin, 33].value = 'S', true, false);
                       FieldByname('Entrada_ST').Value               := iif(Excel.Cells.Item[mLin, 34].value = 'S', true, false);
                       FieldByname('Materia_Prima').Value            := iif(Excel.Cells.Item[mLin, 35].value = 'S', true, false);
                       FieldByname('Reciclavel').Value               := iif(Excel.Cells.Item[mLin, 36].value = 'S', true, false);
                       FieldByname('Requer_LI').Value                := iif(Excel.Cells.Item[mLin, 37].value = 'S', true, false);
                       FieldByname('Orgao_AnuenteImp').Value         := Excel.Cells.Item[mLin, 38].value;
                  Post;
                  sleep(3000);
                  Progresso.Position := Progresso.Position + 1;
                  Application.ProcessMessages;
              end;
         end;
      except on E: Exception do 
         begin
            Excel.Quit;
            ShowMessage('Erro ao abrir Excel: ' + E.Message);
         end;
      end;
      Progresso.Visible := false;

      Excel.Quit;
end;

procedure TfComexPOImportar.cArqProdChangeValue(Sender: TObject);
var
   i: integer;
begin
      // Carrega o layout salvo.
      with LayImp do begin
           first;
           if RecordCount > 0 then begin
              while not Eof do begin
                    Grade.Cells[fieldbyname('Coluna').asinteger, 0]  := fieldbyname('Campo').AsString;
                    Grade.ColWidths[fieldbyname('Coluna').asinteger] := (Length(fieldbyname('Campo').AsString) * 8) + 20;
                    next;
              end;
           end;
           cLinhaIniCli.Value   := FieldByName('LinhaIni').AsInteger;
           cLinhaFimCli.Value   := FieldByName('LinhaFim').AsInteger;
           cApagarCli.Checked   := FieldByName('Apagar').AsBoolean;
           bImportarCli.Enabled := Grade.RowCount > 2;
      end;
end;

procedure TfComexPOImportar.bImportarCliClick(Sender: TObject);
begin
     ImportarCli;
end;

procedure TfComexPOImportar.blayoutClick(Sender: TObject);
begin
     SalvaLayout;
end;

procedure TfComexPOImportar.ImportarPO;
begin
(*
      Screen.Cursor := crSQLWait;
   begin
     with tProd do begin
          sql.Clear;
          sql.Add('select Codigo');
          sql.Add('      ,Quantidade_Volumes');
          sql.Add('      ,Quantidade_Unidade');
          sql.Add('      ,Unidade');
          sql.Add('     ,NCM');
          sql.Add('from Produtos');
          sql.Add('where Codigo = :pCod');

     with tReg do begin
          sql.Clear;
          sql.Add('select Reg  = (select isnull(max(Registro), 0)+1 from POItens)');
          sql.Add('      ,Item = (select isnull(max(Item), 0)+1     from POItens where PO = '+QuotedStr(PO.FieldByName('Numero').AsString)+')');

           if cApagarPO.Checked then begin
     with POItens do begin
             sql.Clear;
             sql.Add('delete from POItens where PO = :pPO');
             ParamByName('pPO').AsString := PONumero.AsString;
             Execute;
             sql.Clear;
             sql.Add('select * from POItens where PO = :pPO');
             ParamByName('pPO').AsString := PONumero.AsString;
           end;

          Open;
     end;

           Progresso.Visible  := true;
           Progresso.Max      := tPlanPO.RecordCount;
           Progresso.Position := 0;

           tPlanPO.First;
           while not tPlanPO.Eof do begin
                ParamByName('pCod').AsInteger := tPlanPO.FieldByName('Codigo_Mercadoria').AsInteger;
                Open;

                 ifLocate('PO;Codigo_Mercadoria', VarArrayOf([PONumero.Value, tPlanPO.FieldByName('Codigo_Mercadoria').AsInteger]), [loCaseInsensitive]) then begin
                   Edit;
                 end else begin
                   Open;
                   Append;
                   FieldByName('Registro').value :=FieldByName('Reg').AsInteger;
                   FieldByName('Item').value     :=FieldByName('Item').AsInteger;
                 end;

                FieldByName('PO').value                 := PO.FieldByName('Numero').AsString;
                FieldByName('Codigo_Mercadoria').value  := tPlanPO.FieldByName('Codigo_Mercadoria').value;
                FieldByName('Quantidade').value         := tPlanPO.FieldByName('Net_Qty').value;
                FieldByName('Valor').value              := tPlanPO.FieldByName('Unit_Price').value;
                FieldByName('Quantidade_Unidade').value :=FieldByName('Quantidade_Unidade').value;
                FieldByName('Quantidade_Volumes').value := tPlanPO.FieldByName('Qty_Pkgs').value;
                FieldByName('NCM').value                := tPlanPO.FieldByName('NCM').value;
                Post;

                Close;
                 tPlanPO.Next;

                 Progresso.Position := Progresso.Position + 1;
                 Application.ProcessMessages;
           end;

           Screen.Cursor     := crDefault;
           Progresso.Visible := false;
      end;
*)
end;

procedure TfComexPOImportar.ImportarCli;
Var
   mLin
  ,i
  ,mCol
  ,mCodMoe
  ,mCodExp
  ,mCodFab: Integer;
   erro
  ,mExp
  ,mFab
  ,mMoe: String;
begin
     bImportarCli.Enabled := false;

     // Deleta os itens existentes caso selecionado.
     if cApagarCli.Checked then begin
        with tmp do begin
             sql.clear;
             sql.add('delete from POItens where Registro_PO = :pPO');
             parambyname('pPO').value := mRegistro;
             execsql;
        end;
     end;

     // Produtos
     with Produtos do begin
          sql.clear;
          sql.Add('select Codigo');
          sql.add('      ,Codigo_Fabricante');
          sql.add('      ,Fabricante');
          sql.Add('      ,NCM');
          sql.Add('      ,Peso_Liquido');
          sql.Add('      ,Peso_Bruto');
          sql.Add('      ,Descricao');
          sql.Add('      ,Descricao_Reduzida');
          sql.Add('      ,Descricao_Ingles');
          sql.Add('      ,GTIN_Caixa');
          sql.Add('      ,GTIN_Unidade');
          sql.Add('      ,Quantidade_Unidade');
          sql.Add('      ,Quantidade_Volumes');
          sql.Add('      ,Origem');
          sql.Add('      ,Selecionado');
          sql.Add('      ,Reciclavel');
          sql.Add('      ,Desativado');
          sql.Add('      ,Custo_Seletivo');
          sql.Add('      ,FCP');
          sql.Add('      ,Producao_Nacional');
          sql.Add('      ,Materia_Prima');
          sql.Add('      ,Servico');
          sql.Add('      ,UM');
          sql.Add('      ,UM_Origem');
          sql.Add('      ,Aliquota_IPI');
          sql.Add('      ,Aliquota_II');
          sql.Add('      ,Dumping');
          sql.Add('      ,Requer_LI');
          sql.Add('from Produtos');
          sql.add('where Codigo_Fabricante = :Cod');
          sql.add('and Fabricante = :Fab');
          //sql.SaveToFile('c:\temp\Importar_PO_Produtos.sql');
     end;

     mExp := '';
     mFab := '';
     mMoe := '';
     for mLin := cLinhaIniCli.Value+1 to pred(Grade.RowCount) do begin
         // Procura o exportador na tabela de destinatarios pelo codigo de referência da planilha.
         if mExp <> Grade.Cells[PegaColuna('Exportador'), mLin] then begin
            with tmp do begin
                 sql.clear;
                 sql.add('select Codigo from Destinatarios where Codigo_Ref = :Ref');
                 parambyname('Ref').value := Grade.Cells[PegaColuna('Exportador'), mLin];
                 open;
                 mCodExp := fieldbyname('Codigo').asinteger;
                 mExp    := Grade.Cells[PegaColuna('Exportador'), mLin];
            end;
         end;
         // Procura o fabricante na tabela de destinatarios pelo codigo de referência da planilha.
         if mFab <> Grade.Cells[PegaColuna('Fabricante'), mLin] then begin
            with tmp do begin
                 sql.clear;
                 sql.add('select Codigo from Destinatarios where Codigo_Ref = :Ref');
                 parambyname('Ref').value := Grade.Cells[PegaColuna('Fabricante'), mLin];
                 open;
                 mCodFab := fieldbyname('Codigo').asinteger;
                 mFab    := Grade.Cells[PegaColuna('Exportador'), mLin];
            end;
         end;
         // Pegando o codigo da moeda.
         if mMoe <> Grade.Cells[PegaColuna('Moeda'), mLin] then begin
            with tmp do begin
                sql.clear;
                sql.add('select Codigo from Moedas where Simbolo = :Ref');
                parambyname('Ref').value := Grade.Cells[PegaColuna('Moeda'), mLin];
                open;
                mCodMoe := fieldbyname('Codigo').asinteger;
                mMoe    := Grade.Cells[PegaColuna('Moeda'), mLin];
            end;
         end;
         if Grade.Cells[PegaColuna('Descricao'), mLin] <> '' then begin;
            // Cadastra o Produto casa não exista no banco de dados ou atualiza se ja existe.
            with Produtos do begin
                 close;
                 paramByName('Cod').value := trim(Grade.Cells[PegaColuna('Codigo_Fabricante'), mLin]);
                 paramByName('Fab').value := mCodExp;
                 open;

                 // Se o produto ja esta cadastrado Altera se não Adiciona novo.
                 if recordcount > 0 then begin
                    Edit;
                 end else begin
                    Append;
                 end;
                     FieldByName('Codigo_Fabricante').value  := trim(Grade.Cells[PegaColuna('Codigo_Fabricante'), mLin]).ToUpper;
                     FieldByName('Fabricante').value         := mCodFab;
                     FieldByName('NCM').value                := trim(Grade.Cells[PegaColuna('NCM'), mLin]);
                     FieldByName('Peso_Liquido').value       := strtofloat(trim(Grade.Cells[PegaColuna('Peso_Liquido'), mLin]));
                     FieldByName('Peso_Bruto').value         := 0;
                     FieldByName('Descricao').value          := iif(PegaColuna('Descricao') <> -1, Trim(Grade.Cells[PegaColuna('Descricao'), mLin]), '');
                     FieldByName('Descricao_Reduzida').value := iif(PegaColuna('Descricao') <> -1, copy(Trim(Grade.Cells[PegaColuna('Descricao'), mLin]), 1, 60), '');
                     FieldByName('Descricao_Ingles').value   := '';
                     FieldByName('GTIN_Caixa').value         := 'SEM GTIN';
                     FieldByName('GTIN_Unidade').value       := 'SEM GTIN';
                     FieldByName('Quantidade_Unidade').value := 1;
                     FieldByName('Quantidade_Volumes').value := 1;
                     FieldByName('Origem').value             := 1;
                     FieldByName('Selecionado').value        := false;
                     FieldByName('Reciclavel').value         := false;
                     FieldByName('Desativado').value         := false;
                     FieldByName('Custo_Seletivo').value     := false;
                     FieldByName('FCP').value                := false;
                     FieldByName('Producao_Nacional').value  := false;
                     FieldByName('Materia_Prima').value      := false;
                     FieldByName('Servico').value            := false;
                     FieldByName('UM').value                 := trim(Grade.Cells[PegaColuna('UM'), mLin]).ToUpper;
                     FieldByName('UM_Origem').value          := trim(Grade.Cells[PegaColuna('UM'), mLin]).ToUpper();
                     FieldByName('Aliquota_IPI').value       := 0;
                     FieldByName('Aliquota_II').value        := 0;
                     FieldByName('Dumping').value            := false;
                     FieldByName('Requer_LI').value          := false;
                 post;
            end;

            // Importando os itens para o PO.
            with POItens do begin
                 Erro := '';
                 if trim(ApenasNumeros(Grade.Cells[PegaColuna('Valor_Unitario'), mLin])) = '' then Erro := '"Valor" do produto não informado na planilha.'+#13;
                 if trim(Grade.Cells[PegaColuna('Descricao'), mLin])                     = '' then Erro := '"Descrição" do produtos nãoinformado na planilha.'+#13;
                 if trim(ApenasNumeros(Grade.Cells[PegaColuna('Quantidade'), mLin]))     = '' then Erro := '"Quantidade" do produtos nãoinformado na planilha.'+#13;
                 if trim(ApenasNumeros(Grade.Cells[PegaColuna('NCM'), mLin]))            = '' then Erro := '"NCM" do produtos nãoinformado na planilha.'+#13;

                 if Erro = '' then begin
                    if Locate('Registro_PO;Codigo_Mercadoria', VarArrayOf([mRegistro, Produtos.FieldByName('Codigo').AsInteger]), [loCaseInsensitive]) then begin
                       edit;
                    end else begin
                       Append;
                            FieldByName('Item').value := GeraCodigo('POItens', 'Item');
                    end;
                    FieldByName('Registro_PO').value        := mRegistro;
                    FieldByName('Codigo_Mercadoria').value  := Produtos.FieldByName('Codigo').AsInteger;
                    FieldByName('Codigo_Fabricante').value  := Produtos.FieldByName('Codigo_Fabricante').asstring;
                    FieldByName('Valor_Unitario').value     := strtocurr(Grade.Cells[PegaColuna('Valor_Unitario'), mLin]);
                    FieldByName('Quantidade').value         := strtofloat(Grade.Cells[PegaColuna('Quantidade'), mLin]);
                    FieldByName('Quantidade_Unidade').value := 1;
                    FieldByName('Quantidade_Volumes').value := 1;
                    FieldByName('Peso_Liquido').value       := strtofloat(Grade.Cells[PegaColuna('Peso_Liquido'), mLin]);
                    FieldByName('NCM').value                := ApenasNumeros((Grade.Cells[PegaColuna('NCM'), mLin]));
                    FieldByName('Fabricante').value         := mCodFab;
                    FieldByName('Exportador').value         := mCodExp;
                    FieldByName('Posicao').value            := Grade.Cells[PegaColuna('Posicao'), mLin];
                    FieldByName('Ordem').value              := Grade.Cells[PegaColuna('Ordem'), mLin];
                    FieldByName('UM').value                 := Grade.Cells[PegaColuna('UM'), mLin];
                    FieldByName('Fatura').value             := Grade.Cells[PegaColuna('Fatura'), mLin];
                    FieldByName('Data_Entrega').value       := Grade.Cells[PegaColuna('Data_Entrega'), mLin];
                    FieldByName('Moeda').value              := mCodMoe;
                    Post;
                 end else begin
                    cLog.Lines.Add('Registro contém erro e não sera importado: '+#13);
                    cLog.Lines.Add('      '+Produtos.FieldByName('Codigo').Asstring+': '+ Erro);
                 end;
            end;
         end;
     end;
     bImportarCli.Enabled   := true;
     Showmessage('Importação do PO concluída com sucesso!');

end;

procedure TfComexPOImportar.cApagarCliClick(Sender: TObject);
begin
     if cApagarcLI.Checked then begin
        MessageDlg('Atenção!'+#13+'Essta opção apaga todos os itens existente desse "PO".', mtWarning, [mbOK]);
     end;
end;

procedure TfComexPOImportar.cApagarPOClick(Sender: TObject);
begin
(*
     if cApagarPO.Checked then begin
        MessageDlg('Atenção!'+#13+'Essta opção apaga todos os itens existente desse "PO".', mtWarning, [mbOK], 0);
     end;
*)
end;

procedure TfComexPOImportar.AbrePlan;
Var
   i: integer;
begin
      if Trim(cArqProd.text) <> '' then begin
         Screen.Cursor := crAppStart;
//         with Grade do begin
//              for i := 0 to pred(RowCount) do begin
//                  Grade.Clear;
//              end;
//         end;
//  UniImage1.LoadFromStream(AStream);
//         ImportaEXCEL(Grade, bArqProd.FileName, nil, 1, cLinhaIniCli.value, cLinhaFimCli.value, true);
//         AutoAjusteCol(Grade);
      end;
      Screen.Cursor := crDefault;
end;


procedure TfComexPOImportar.MontaMenu;
var
   NovoItem   : TUniMenuItem;
   MenuCampos : TUniPopupMenu;
   i          : Integer;
   mQuebra    : Integer;
begin
     if not POItens.Active then POItens.Open;

     MenuCampos := TUniPopupMenu.Create(Self);
     MenuCampos.OwnerDraw := False;

     // Separador
     NovoItem := TUniMenuItem.Create(MenuCampos);
     NovoItem.Caption := '-';
     MenuCampos.Items.Add(NovoItem);

     // Limpar
     NovoItem := TUniMenuItem.Create(MenuCampos);
     NovoItem.Caption := 'Limpar';
     NovoItem.OnClick := CapturaClick;
     MenuCampos.Items.Insert(0, NovoItem);

     // Popup no grid
     if Assigned(Grade) then THackControl(Grade).PopupMenu := MenuCampos;

     mQuebra := 0;

     // Campos do dataset
     for i := 0 to POItens.FieldCount - 1 do
     begin
         NovoItem := TUniMenuItem.Create(MenuCampos);

         NovoItem.Caption     := POItens.Fields[i].FieldName;
         NovoItem.Name        := 'MI_' + POItens.Fields[i].FieldName;
         NovoItem.Checked     := LayImp.Locate('Tabela;Campo',VarArrayOf(['POItens',POItens.Fields[i].FieldName]),[loCaseInsensitive]);

         NovoItem.AutoHotkeys := maParent;
         NovoItem.Enabled     := True;
         NovoItem.Visible     := True;
         NovoItem.OnClick     := CapturaClick;

         MenuCampos.Items.Add(NovoItem);

         Inc(mQuebra);

         if mQuebra = 25 then
         begin
            mQuebra := 0;
            NovoItem.Break := mbBreak;
         end;
     end;

     // Unidade
     NovoItem := TUniMenuItem.Create(MenuCampos);

     NovoItem.Caption     := 'Unidade';
     NovoItem.Name        := 'MI_Unidade';
     NovoItem.Checked     := LayImp.Locate('Tabela;Campo',VarArrayOf(['POItens', 'Unidade']),[loCaseInsensitive]);

     NovoItem.AutoHotkeys := maParent;
     NovoItem.Enabled     := True;
     NovoItem.Visible     := True;
     NovoItem.OnClick     := CapturaClick;

     MenuCampos.Items.Add(NovoItem);

     // Codigo_Fabricante
     NovoItem := TUniMenuItem.Create(MenuCampos);

     NovoItem.Caption     := 'Codigo_Fabricante';
     NovoItem.Name        := 'MI_Codigo_Fabricante';
     NovoItem.Checked     := LayImp.Locate('Tabela;Campo',VarArrayOf(['POItens','Codigo_Fabricante']),[loCaseInsensitive]);

     NovoItem.AutoHotkeys := maParent;
     NovoItem.Enabled     := True;
     NovoItem.Visible     := True;
     NovoItem.OnClick     := CapturaClick;

     MenuCampos.Items.Add(NovoItem);
end;

procedure TfComexPOImportar.CapturaClick(Sender: TObject);
var
   mCol
  ,mMn: Integer;
begin
      Grade.Cells[mColuna, 0] := ' ';
      if (RemoveCaracter('&', '', TMenuItem(Sender).Caption) <> 'Limpar') then begin
         // Limpa o campo de outra célula se já utilizado.
         for mCol := 0 to pred(Grade.ColCount) do begin
             if Grade.Cells[mCol, 0] = RemoveCaracter('&', '', TMenuItem(Sender).Caption) then begin
                Grade.Cells[mCol, 0] := ' ';
             end;
         end;
         Grade.Cells[mColuna, 0]   := RemoveCaracter('&', '', TMenuItem(Sender).Caption);
         TMenuItem(Sender).Checked := true;
      end;
end;

procedure TfComexPOImportar.SalvaLayout;
Var
    mCol: Integer;
begin
     with LayImp do begin
          sql.Clear;
          sql.Add('delete from LayoutImportacao where Tabela = ''POItens'' ');
          Execsql;
          sql.clear;
          sql.Add('select * from LayoutImportacao');
          sql.Add('where  Tabela = ''POItens'' ');
          sql.Add('order by Coluna');
          Open;
          first;
          for mCol := 0 to pred(Grade.ColCount) do begin
              if Trim(Grade.Cells[mCol, 0]) <> '' then begin
                 Append;
                      FieldByName('Tabela').value     := 'POItens';
                      FieldByName('Coluna').value     := inttostr(mCol);
                      FieldByName('Campo').value      := Grade.Cells[mCol, 0];
                      FieldByName('LinhaIni').value   := cLinhaIniCli.value;
                      FieldByName('LinhaFim').value   := cLinhaFimCli.value;
                      FieldByName('Apagar').value     := cApagarCli.Checked;
                 Post;
              end;
          end;
          Close;
     end;
end;

function TfComexPOImportar.PegaColuna(Campo: string): integer;
var
   c: integer;
begin
     PegaColuna := -1;
     for c := 0 to Grade.ColCount do begin
         if Grade.Cells[c, 0] = Campo then begin
            PegaColuna := c;
            break;
         end;
     end;
end;

function TfComexPOImportar.BuscaJson(NCM: string): boolean;
var
  jsonObj, jSubObj: TJSONObject;
  ja: TJSONArray;
  jv, js: TJSONValue;
  i,a : Integer;
  st: widestring;
  aJs: TStringList;
  mNCM,
  mSecret,
  mID: string;
  mToken: widestring;
  murl : string;
begin
      result := false;
     // BUSCA Arquivo na F5 Legend
//     mSecret := '42H4DBjGEqxAit4orYgXFD1eafrhOeEIBc4zCCnv';
//     mID     := '46';
     (*
     mToken  := 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6IjliNjUwYWE3ZGRiMzRhZDIwZDRiOWJiNDMyMGJjNDQ3NTJhMTg4MDUyZmQ5MzE4MzgyYmVlYTA4MzkwNDgwYzI5MjRkZWUwZTgwYjhhOGIyIn0.ey'+
                'JhdWQiOiI0NiIsImp0aSI6IjliNjUwYWE3ZGRiMzRhZDIwZDRiOWJiNDMyMGJjNDQ3NTJhMTg4MDUyZmQ5MzE4MzgyYmVlYTA4MzkwNDgwYzI5MjRkZWUwZTgwYjhhOGIyIiwiaWF0IjoxNjU1MzE5OTA3LCJu'+
                'YmYiOjE2NTUzMTk5MDcsImV4cCI6MTY4Njg1NTkwNywic3ViIjoiODQ2NCIsInNjb3BlcyI6W119.GyBGa5IaLHq3KvpmhYwbPgUCKN0dwqa_3jef1x5KO3DXxUNE8TLV0C0vj56kpPW6xbyHBiSFXh4yzxzZ8'+
                'YF8T-MTBNMUPEUtfOKGaugfyQACRgxZ-sxcHJMnAweQYvPvze0q0vQYKIFGqxZWWPRTiOO1r3-V397Ekcrw-1pQfbvhV8AR7QsDmyisDxRujbiubSs1tqhGS6V13OFz7mc2QsonTgLkhwBiyAorZG4SYvG2MOV'+
                'UsQ3q2_kS4oo2OHpvlrDiTM59p3BtKvdWR3saZZgM1gRU0NbBaTkSkV9cx_DPTI_lPGTFs_h5UgQBd_nhW2QIRbncuXOTQFXrXvsMB2uw70DPYVubRlbsHGL7N_WzBTotZFLUvH2Q8KOMyo0rFGZFHyK6V1hph'+
                '_wB-6egbnIugw9DTnktB-kh_H5re2aoBavwOOsxCoNN9kjiVggR0PMhL2jVuRB91967FNHJqrWaccfxkdAY3WOsJcCTLQaT3XZJ935wZFZGgESyoedZVTHfXnDLT8gsEsusblEHfp1GrJEcLn2kOXCUakj1-Iz'+
                'kLDUxAKZWeG1Nxe7KcSzm__m5HJWiLJR6vELHLRUbMq2OPHaDNs6-qNb5Exjm5GRHrzbjAI-PsjzAT0jt3kBbnNr0MktRJSCE3UF0NZ5l0A94_YBApwyhHISM40AuwM4';
     *)
     EComm.Open;
     EComm.Locate('Servico', 'F5Legend', [loCaseInsensitive]);

     mToken                  := EComm.FieldByName('Token').asstring;
     mSecret                 := EComm.FieldByName('Consumer_Secret').AsWideString;
     mID                     := EComm.FieldByName('Consumer_Key').asstring;
     murl                    := EComm.FieldByName('url').asstring;
     RAutentica.AccessToken  := mToken;
     RAutentica.ClientID     := mID;
     RAutentica.ClientSecret := mSecret;

     RClient.Params.AddHeader('Authorization', mToken);
//     RClient.BaseURL := Concat('https://www.ncmweb.com.br/api/ncmweb/v1/subitens/', FormatMaskText('####.##.##;0; ', NCM), '?aliquotas=true&indicadores=true&excecoes=true');
     RClient.BaseURL := Concat(murl, 'subitens/', FormatMaskText('####.##.##;0; ', NCM), '?aliquotas=true&indicadores=true&excecoes=true');

     try
         RRequest.Execute;
         st := RResponse.Content;
         cLog.Lines.Add('[ JSON ]-------------------------------------------------------------------------------------------------'+#13+st);
     except
         begin
              cLog.Lines.Add('[ ERRO NA CONEXÃO COM O SERVIÇO ]-------------------------------------------------------------------------'+#13+st);
              cLog.lines.Clear;
              cLog.Lines.Add('TOKEN  :'+#13+mToken);
              cLog.Lines.Add('');
              cLog.Lines.Add('SECRET :'+mSecret);
              cLog.Lines.Add('');
              cLog.Lines.Add('MID    :'+mid);
              cLog.Lines.Add('');
              cLog.Lines.Add('url    :'+murl);
              cLog.Lines.Add('');
              cLog.Lines.Add('Serviço:'+Concat(murl, 'subitens/', FormatMaskText('####.##.##;0; ', NCM), '?aliquotas=true&indicadores=true&excecoes=true'));
              cLog.Lines.Add('');
         end;
     end;
     jsonObj := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(st), 0) as TJSONObject;
     jv      := jsonObj.Get('data').JsonValue;
     ja      := jv as TJSONArray;

     tNCM.open;
     tNCM.EmptyDataSet;
     for i := 0 to pred(ja.Size) do begin
         jSubObj := (ja.Get(i) as TJSONObject);
         with tNCM do begin
              Append;
              for a := 0 to pred(jsubObj.Count) do begin
                  js := jSubObj.Get(a).JsonString;
                  jv := jSubObj.Get(a).JsonValue;

                  if uppercase(js.value) = 'NCM'    then begin
                     FieldByName(js.value).Value := ApenasNumeros(jv.Value);
                     mNCM := ApenasNumeros(jv.Value);
                  end;
                  if uppercase(js.value) = 'TEXTO'  then
                     FieldByName(js.value).Value := jv.Value;
                  if uppercase(js.value) = 'II'     then
                     FieldByName(js.value).Value := strtofloat(removecaracter('*', '', jv.Value));
                  if uppercase(js.value) = 'IPI'    then
                     FieldByName(js.value).Value := strtofloat(removecaracter('*', '', jv.Value));
                  if uppercase(js.value) = 'ICMS'   then
                     FieldByName(js.value).Value := jv.Value;
                  if (uppercase(js.value) = 'EX') and (jv.Value <> 'null') then
                     FieldByName(js.value).Value := strtobool(jv.Value);
                  if (uppercase(js.value) = 'NVE')  and (jv.Value <> 'null') then
                     FieldByName(js.value).Value := strtobool(jv.Value);
                  if (uppercase(js.value) = 'CEST') and (jv.Value <> 'null') then
                     FieldByName(js.value).Value := strtobool(jv.Value);
                  if (uppercase(js.value) = 'ANTD') and (jv.Value <> 'null') then
                     FieldByName(js.value).Value := strtobool(jv.Value);
                  if (uppercase(js.value) = 'CIDE') and (jv.Value <> 'null') then
                     FieldByName(js.value).Value := strtobool(jv.Value);
                  if (uppercase(js.value) = 'UM')   and (jv.Value <> 'null') then
                     FieldByName(js.value).Value := jv.Value;
                  if (uppercase(js.value) = 'LI')   and (jv.Value <> 'null') then
                     FieldByName(js.value).Value := jv.Value;
              end;
              Post;
              result := trim(mNCM) <> '';
         end;
     end;
end;

procedure TfComexPOImportar.bAdicionarClick(Sender: TObject);
begin
     Grade.Cells[Grade.Col, 0] := cCampos.Items[cCampos.ItemIndex];
     cCampos.Items.Delete(cCampos.ItemIndex);
end;

procedure TfComexPOImportar.bExcluirClick(Sender: TObject);
begin
     cCampos.Items.add(Grade.Cells[Grade.Col, 0]);
     Grade.Cells[Grade.Col, 0] := '';
end;

(*
procedure TfComexPOImportar.bSalvarClick(Sender: TObject);
begin
      with PO do begin
           {
           if (State = dsInsert) and (Existe(ProcessosImp, 'Processo', FieldByName('Processo').AsString)) then begin
              MessageDlg('Já existe um "Processo" cadastrado com esse codigo!'+#13+#13, mtError, [mbOK]);
              cProcesso.SetFocus;
              Abort;
           end;
           };
           try
               // Gera o registro em caso de inclusão.
               {
               if State = dsInsert then begin
                  FieldByName('Registro').Value := GeraCodigo('ProcessosImp', 'Registro');
               end;
               }
               Post;
               LigaBotoes(true);
               Alerta.Text := 'Registro salvo no banco de dados!'; 
               Alerta.Execute;
           except on E: Exception do
               MessageDlgN('Falha desconhecida, não pode salvar o registro corrente!'+#13+E.Message, mtError, [mbOK]);
           end;
      end;
end;
*)
//procedure TfComexPOImportar.bCancelarClick(Sender: TObject);
//begin
//      PO.Cancel;
//      LigaBotoes(true);
//end;
(*
procedure TfComexPOImportar.bEditarClick(Sender: TObject);
begin
     try
         LigaBotoes(false);
         PO.Edit;
         cProcesso.setfocus;
     except on E: Exception do
        MessageDlgN('Falha desconhecida, não pode editar o registro corrente!'+#13+E.Message, mtError, [mbOK]);
     end;
end;
*)


 (*
procedure TfComexPOImportar.LigaBotoes(Estado:boolean);
begin
     Navega.Enabled        := Estado;
     bEditar.Enabled       := Estado;
     bExcluir.Enabled      := Estado;
     bAdicionar.Enabled    := Estado;
     bCancelar.Enabled     := not Estado;
     bSalvar.Enabled       := not Estado;
end;
*)
procedure TfComexPOImportar.bFecharClick(Sender: TObject);
begin
      MainForm.PagePrincipal.Pages[MainForm.PagePrincipal.ActivePageIndex].free;
end;

procedure TfComexPOImportar.bPesquisaClick(Sender: TObject);
begin
//     PO.Cancel;
//     LigaBotoes(true);
//     Filtra(PO, 'Numero', cPesquisa.text);
end;
 
procedure TfComexPOImportar.bSairClick(Sender: TObject);
begin
     close;
end;

procedure TfComexPOImportar.POAfterPost(DataSet: TDataSet);
begin
//      LogDados(DataSet, DataSet.FieldByName('Numero').AsString, EstadoTabela(DataSet));
end;

procedure TfComexPOImportar.POBeforeDelete(DataSet: TDataSet);
begin
//      LogDados(DataSet, DataSet.FieldByName('Numero').AsString, 'Delete');
end;

procedure TfComexPOImportar.LerExcelParaGrid(const Arquivo: string; Grid: TUniStringGrid);
begin
     TAtlasLeitorXLSX.LerParaGrid(Arquivo, Grid, Trunc(cLinhaIniCli.Value), Trunc(cLinhaFimCli.Value));
end;

(*
procedure TfComexPOImportar.bArqProdCompleted(Sender: TObject; AStream: TFileStream);
var
   mArquivo, mLog, mPasta: string;
   mDestino: TFileStream;
   procedure GravaLog(pTexto: string);
   begin
        TFile.AppendAllText(mLog, FormatDateTime('dd/mm/yyyy hh:nn:ss.zzz', Now) + ' - ' + pTexto + sLineBreak, TEncoding.UTF8);
   end;
begin
     mArquivo := '';
     mLog     := TPath.Combine(TPath.GetTempPath, 'Atlas_ImportacaoExcel.log');

     try
        try
           GravaLog('INICIO DA IMPORTACAO');
           GravaLog('Arquivo recebido: ' + bArqProd.FileName);
           GravaLog('Tamanho do stream: ' + IntToStr(AStream.Size));

           if not SameText(ExtractFileExt(bArqProd.FileName), '.xlsx') then begin
              GravaLog('ERRO: Extensao invalida.');
              cLog.Lines.Add('Erro: somente arquivos XLSX são permitidos.');
              Exit;
           end;

           mPasta := TPath.Combine(TPath.GetTempPath, 'AtlasWeb\Importacoes');
           ForceDirectories(mPasta);
           mArquivo := TPath.Combine(mPasta, TGUID.NewGuid.ToString + '.xlsx');

           GravaLog('Destino: ' + mArquivo);
           AStream.Position := 0;
           mDestino         := TFileStream.Create(mArquivo, fmCreate);
           try
              mDestino.CopyFrom(AStream, AStream.Size);
           finally
              mDestino.Free;
           end;

           GravaLog('Arquivo salvo. Tamanho: ' + IntToStr(TFile.GetSize(mArquivo)));
           GravaLog('Iniciando leitura XLSX.');
           cLinhaFimCli.Value := TAtlasLeitorXLSX.ObterUltimaLinha(mArquivo);
           LerExcelParaGrid(mArquivo, Grade);
           GravaLog('Leitura XLSX concluida.');
           cArqProd.Text   := bArqProd.FileName;
           cCampos.Enabled := True;

           GravaLog('Linhas do grid: ' + IntToStr(Grade.RowCount));
           GravaLog('Colunas do grid: ' + IntToStr(Grade.ColCount));

           LimpaCampos;
//           AutoAjustarColunas(Grade);
           cLog.Lines.Add('Planilha carregada.');
        except
           on E: Exception do begin
              GravaLog('ERRO: ' + E.ClassName + ' - ' + E.Message);
              cLog.Lines.Add('Erro ao importar: ' + E.Message);
           end;
        end;
     finally
        if (mArquivo <> '') and FileExists(mArquivo) then begin
           try
              if DeleteFile(mArquivo) then
                 GravaLog('Arquivo temporario excluido: ' + mArquivo)
              else
                 GravaLog('AVISO: Nao foi possivel excluir o arquivo: ' + mArquivo);
           except
              on E: Exception do
                 cLog.Lines.Add('Aviso ao excluir arquivo temporário: ' + E.Message);
           end;
        end;
     end;
end;
*)

procedure TfComexPOImportar.bArqProdCompleted(Sender: TObject; AStream: TFileStream);
var
   mArquivo, mLog, mPasta: string;
   mDestino: TFileStream;
   procedure GravaLog(pTexto: string);
   begin
        if mLog = '' then Exit;
        try
           TFile.AppendAllText(mLog, FormatDateTime('dd/mm/yyyy hh:nn:ss.zzz', Now) + ' - ' + pTexto + sLineBreak, TEncoding.UTF8);
        except
           // Uma falha no log não interrompe a importação.
        end;
   end;
begin
     mArquivo := '';
     mLog     := '';
     try
        try
           // Verifica a pasta da sessão.
           if Trim(UniMainModule.mPathTemp) = '' then raise Exception.Create('Pasta temporária da sessão não definida.');

           // Pasta de importação exclusiva da sessão.
           mPasta := TPath.Combine(UniMainModule.mPathTemp, 'Importacoes');

           if not ForceDirectories(mPasta) then raise Exception.Create('Não foi possível criar a pasta de importação.');

           // Log individual da sessão.
           mLog := TPath.Combine(mPasta, 'Atlas_ImportacaoExcel.log');

           GravaLog('INICIO DA IMPORTACAO');
           GravaLog('Arquivo recebido: ' + bArqProd.FileName);
           GravaLog('Tamanho do stream: ' + IntToStr(AStream.Size));

           // Verifica a extensão do arquivo.
           if not SameText(ExtractFileExt(bArqProd.FileName), '.xlsx') then begin
              GravaLog('ERRO: Extensao invalida.');
              cLog.Lines.Add('Erro: somente arquivos XLSX são permitidos.');
              Exit;
           end;

           // Gera um nome exclusivo para o arquivo.
           mArquivo := TPath.Combine(mPasta, TGUID.NewGuid.ToString + '.xlsx');
           GravaLog('Destino: ' + mArquivo);

           // Salva o arquivo recebido.
           AStream.Position := 0;
           mDestino         := TFileStream.Create(mArquivo, fmCreate);
           try
              mDestino.CopyFrom(AStream, AStream.Size);
           finally
              mDestino.Free;
           end;

           GravaLog('Arquivo salvo. Tamanho: ' + IntToStr(TFile.GetSize(mArquivo)));
           GravaLog('Iniciando leitura XLSX.');

           // Identifica a última linha da planilha.
           cLinhaFimCli.Value := TAtlasLeitorXLSX.ObterUltimaLinha(mArquivo);

           // Carrega os dados no grid.
           LerExcelParaGrid(mArquivo, Grade);

           GravaLog('Leitura XLSX concluida.');

           cArqProd.Text   := ExtractFileName(bArqProd.FileName);
           cCampos.Enabled := True;

           GravaLog('Linhas do grid: ' + IntToStr(Grade.RowCount));
           GravaLog('Colunas do grid: ' + IntToStr(Grade.ColCount));

           LimpaCampos;

           cLog.Lines.Add('Planilha carregada.');
        except
           on E: Exception do begin
              GravaLog('ERRO: ' + E.ClassName + ' - ' + E.Message);
              cLog.Lines.Add('Erro ao importar: ' + E.Message);
           end;
        end;
     finally
        // Exclui o arquivo após a leitura.
        if (mArquivo <> '') and FileExists(mArquivo) then begin
           try
              if DeleteFile(mArquivo) then
                 GravaLog('Arquivo temporario excluido: ' + mArquivo)
              else
                 GravaLog('AVISO: Nao foi possivel excluir: ' + mArquivo);
           except
              on E: Exception do
                 cLog.Lines.Add('Aviso ao excluir arquivo temporário: ' + E.Message);
           end;
        end;
     end;
end;

procedure TfComexPOImportar.LimpaCampos;
var
   i, mIndice: Integer;
begin
     with Grade do begin
          for i := 0 to ColCount - 1 do begin
              if Trim(Cells[i, 0]) <> '' then begin
                 mIndice := cCampos.Items.IndexOf(Cells[i, 0]);
                 if mIndice >= 0 then begin
                    cCampos.Items.Delete(mIndice);
                 end;
              end;
          end;
     end;
end;



end.
