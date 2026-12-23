unit Container;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, Data.DB, Vcl.Dialogs, vcl.Graphics, FireDAC.Comp.Client, FireDAC.Comp.DataSet, FireDAC.Stan.Param, uniGUIBaseClasses, 
  uniGUIClasses, uniGUIFrame, uniPanel, uniButton, uniSpeedButton, uniDBNavigator, uniSweetAlert, uniEdit, uniCheckBox, uniPageControl, uniDBGrid, uniDBEdit, 
  uniDBMemo, uniDBLookupComboBox, uniDBDateTimePicker, uniDBComboBox, uniComboBox, uniLabel, uniBasicGrid, Funcoes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, uniMemo, uniDateTimePicker, uniMultiItem, uniBitBtn, Vcl.Controls, Vcl.Forms;

type
  TfContainer = class(TUniFrame)
    Alerta: TUniSweetAlert;
    pBarraNav: TUniPanel;
    Navega: TUniDBNavigator;
    bAdicionar: TUniSpeedButton;
    bEditar: TUniSpeedButton;
    bExcluir: TUniSpeedButton;
    bSalvar: TUniSpeedButton;
    bCancelar: TUniSpeedButton;
    bPesquisa: TUniSpeedButton;
    bSair: TUniSpeedButton;
    pBarraPesq: TUniPanel;
    cPesquisa: TUniEdit;
    Pasta: TUniPageControl;
    aLista: TUniTabSheet;
    Grade: TUniDBGrid;
    aFicha: TUniTabSheet;
    Panel1: TUniPanel;
    pFicha: TUniPanel;
    cProcesso: TUniDBLookupComboBox;
    cNumero: TUniDBEdit;
    cTipoEmbarque: TUniDBComboBox;
    cConhecimento: TUniDBEdit;
    cTipo: TUniDBEdit;
    cTamanho: TUniDBEdit;
    cArmador: TUniDBEdit;
    cTerminal: TUniDBEdit;
    cData_Entrada: TUniDBDateTimePicker;
    cHora_Entrada: TUniDBEdit;
    cPrevisao_SaidaData: TUniDBDateTimePicker;
    cHora_Saida: TUniDBEdit;
    cFreeTime: TUniDBEdit;
    cValorDemurrage: TUniDBEdit;
    cTaxa: TUniDBEdit;
    cArmazem: TUniDBLookupComboBox;
    cTransportadora_Entrada: TUniDBLookupComboBox;
    cTransportadora_Entrega: TUniDBLookupComboBox;
    cDataEntrega: TUniDBDateTimePicker;
    cHora_Entrega: TUniDBEdit;
    cData_Pagamento: TUniDBDateTimePicker;
    cObservacao: TUniDBMemo;
    cDemurrage: TUniEdit;
    cTotalME: TUniEdit;
    cTotalReal: TUniEdit;
    Container: TFDQuery;
    Processos: TFDQuery;
    Armazens: TFDQuery;
    ArmazensCodigo: TIntegerField;
    ArmazensNome: TStringField;
    ArmazensCNPJ: TStringField;
    Transportadores: TFDQuery;
    ttmp: TFDQuery;
    tContainer: TFDQuery;
    dsContainer: TDataSource;
    dsProcessos: TDataSource;
    dsArmazens: TDataSource;
    dsTransportadores: TDataSource;
    cEmpresa: TUniDBLookupComboBox;
    Empresas: TFDQuery;
    dsEmpresas: TDataSource;
    cLacre: TUniDBEdit;
    cLacre_Adicional: TUniDBEdit;
    cCodigo_ISO: TUniDBEdit;
    cTara: TUniDBEdit;
    cPeso_Liquido: TUniDBEdit;
    cPeso_Bruto: TUniDBEdit;
    cVolumes: TUniDBEdit;
    cCubagem: TUniDBEdit;
    cTemperatura: TUniDBEdit;
    cEspecie: TUniDBEdit;
    procedure UniFrameCreate(Sender: TObject);
    procedure bSairClick(Sender: TObject);
    procedure bAdicionarClick(Sender: TObject);
    procedure bEditarClick(Sender: TObject);
    procedure bExcluirClick(Sender: TObject);
    procedure bSalvarClick(Sender: TObject);
    procedure bCancelarClick(Sender: TObject);
    procedure bPesquisaClick(Sender: TObject);
    procedure cPesquisaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cFreeTimeExit(Sender: TObject);
    procedure cHora_EntradaExit(Sender: TObject);
    procedure cProcessoChange(Sender: TObject);
    procedure cTravarClick(Sender: TObject);
    procedure cValorDemurrageChange(Sender: TObject);
    procedure cTipoEmbarqueExit(Sender: TObject);
    procedure cDataEntregaExit(Sender: TObject);
  private
    procedure CalculaDemurrage;
    procedure AtualizaTipoEmbarque;
  public
    mProcesso: String;
    mConhecimento: String;
    procedure AbrirDados;
  end;

implementation

uses MainModule, Main, ValidaCRUD;

{$R *.dfm}

procedure TfContainer.UniFrameCreate(Sender: TObject);
var
   i:integer;
begin
      // Alinhando todas as fichas de dados ao centro do form.
      for i := 0 to ComponentCount -1 do begin
          if Components[i] is TUniPanel then begin
             TuniPanel(Components[i]).Top   := 30;
             TuniPanel(Components[i]).Left  := (Pasta.Width - TuniPanel(Components[i]).Width) div 2;
             TuniPanel(Components[i]).color := clNone;
          end;
      end;

     LigaBotoes(self, true);
     Pasta.ActivePage := aLista;
     AbrirDados;
end;

procedure TfContainer.AbrirDados;
begin
     with Container do begin
          sql.clear;
          sql.add('select * from Container order by Processo, Numero');
          open;
     end;
     with Processos do begin
          sql.clear;
          sql.add('select Processo');
          sql.add('      ,Agencia_Maritima');
          sql.add('      ,Documento_Carga');
          sql.add('      ,Taxa_FOB');
          sql.add('from ProcessosImp');
          sql.add('where isnull(Desativado, 0) <> 1');
          sql.add('order by Processo');
          open;
     end;
     with Armazens do begin
          sql.clear;
          sql.add('select Codigo, Nome, CNPJ');
          sql.add('from Destinatarios');
          sql.add('where Armazem = 1');
          sql.add('order by Nome');
          open;
     end;
     with Transportadores do begin
          sql.clear;
          sql.add('select Codigo, Nome, CNPJ');
          sql.add('from Destinatarios');
          sql.add('where Transportador = 1');
          sql.add('order by Nome');
          open;
     end;
     with Empresas do begin
          sql.clear;
          sql.add('select Razao_Social');
          sql.add('      ,CNPJ');
          sql.add('      ,Unidade = case when isnull(Filial, 0) = 0 then ''MATRIZ'' else ''FILIAL ''+cast(Filial as char(3)) end');
          sql.add('      ,Fechamento_Financeiro');
          sql.add('      ,Estado');
          sql.add('from  Empresas');
          sql.add('where substring(CNPJ, 1, 8) = '+quotedstr(copy(UniMainModule.mEmpresaAtiva, 1, 8)) );
          sql.add('order by CNPJ, Filial');
          open;
     end;

     CalculaDemurrage;
end;

procedure TfContainer.bSairClick(Sender: TObject);
begin
     MainForm.PagePrincipal.Pages[MainForm.PagePrincipal.ActivePageIndex].Free;
end;

procedure TfContainer.bAdicionarClick(Sender: TObject);
var
  Origem: TFDQuery;
begin
     Origem := TFDQuery.Create(nil);
     try
        Origem.Connection := UniMainModule.Conecta;
        with Container do begin
             append;
             if Trim(mProcesso) <> '' then fieldbyname('Processo').AsString := mProcesso;
             if Trim(mConhecimento) <> '' then fieldbyname('Documento_Carga').AsString := mConhecimento;
        end;
        LigaBotoes(self, false);
        Pasta.ActivePageIndex := 1;
        pFicha.Enabled := true;
     finally
        Origem.Free;
     end;
end;

procedure TfContainer.bEditarClick(Sender: TObject);
begin
     if Container.IsEmpty then Exit;
     Container.Edit;
     LigaBotoes(self, false);
     Pasta.ActivePageIndex := 1;
     pFicha.Enabled := true;
end;

procedure TfContainer.bExcluirClick(Sender: TObject);
begin
     if Container.IsEmpty then Exit;
     LigaBotoes(self, true);
     MessageDlg('Deseja realmente excluir o container ' + Container.FieldByName('Numero').AsString + '?', mtConfirmation, mbYesNo,
                procedure(Comp: TComponent; ARes: Integer)
                begin
                     if ARes = mrYes then begin
                        Container.Delete;
                        Alerta.Text := 'Registro excluído do banco de dados!';
                        Alerta.Execute;
                     end;
                end);
end;

procedure TfContainer.bSalvarClick(Sender: TObject);
begin
     if not TValidaCRUD.ValidarFormulario(pFicha) then abort;
     if not VerificaContainer(cNumero.Text) then begin
        MessageDlg('Número do container incorreto!', mtError, [mbOK]);
        abort;
     end;
     if (Container.State = dsInsert) and (Existe(Container, 'Numero', Container.fieldbyname('Numero').asstring)) then begin
        MessageDlg('Número de Container já cadastrado!', mtError, [mbOK]);
        cNumero.SetFocus;
        Abort;
     end;

     try
        if Container.State in [dsInsert, dsEdit] then
           Container.Post;
        pFicha.Enabled := false;
        LigaBotoes(self, true);
        CalculaDemurrage;
     except
        on E: Exception do MessageDlg('Falha ao gravar container: ' + E.Message, mtError, [mbOK]);
     end;
end;

procedure TfContainer.bCancelarClick(Sender: TObject);
begin
     Container.Cancel;
     pFicha.Enabled := false;
     LigaBotoes(self, true);
end;

procedure TfContainer.bPesquisaClick(Sender: TObject);
var
  mPesquisa: String;
begin
     mPesquisa := UpperCase(Trim(cPesquisa.Text));
     if mPesquisa = '' then Exit;
     if not Container.Locate('Processo', mPesquisa, [loPartialKey, loCaseInsensitive]) then begin
        with ttmp do begin
             sql.clear;
             sql.add('select top 1 Numero from Container where Documento_Carga like :pPesquisa');
             ParamByName('pPesquisa').AsString := '%' + mPesquisa + '%';
             open;
             if IsEmpty then
                MessageDlg('Nenhum registro encontrado com número de Container ou Documento de Carga informado!', mtInformation, [mbOK])
             else
                Container.Locate('Numero', FieldByName('Numero').AsString, [loCaseInsensitive]);
        end;
     end;
     CalculaDemurrage;
end;

procedure TfContainer.cPesquisaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
     if Key = VK_RETURN then bPesquisaClick(Sender);
end;

procedure TfContainer.cFreeTimeExit(Sender: TObject);
begin
     if Container.State in [dsInsert, dsEdit] then
        if not Container.FieldByName('Data_Entrada').IsNull then
           Container.FieldByName('Data_Saida').AsDateTime :=
             Container.FieldByName('Data_Entrada').AsDateTime + Container.FieldByName('Free_Time').AsInteger;
end;

procedure TfContainer.cHora_EntradaExit(Sender: TObject);
begin
     if Container.State in [dsInsert, dsEdit] then
        if Trim(Container.FieldByName('Hora_Saida').AsString) = '' then
           Container.FieldByName('Hora_Saida').AsString := Container.FieldByName('Hora_Entrada').AsString;
end;

procedure TfContainer.cDataEntregaExit(Sender: TObject);
begin
     CalculaDemurrage;
end;

procedure TfContainer.cProcessoChange(Sender: TObject);
begin
     with Container do begin
          FieldByName('Armador').AsString               := Processos.FieldByName('Agencia_Maritima').AsString;
          FieldByName('Conhecimento_Embarque').AsString := Processos.FieldByName('Documento_Carga').AsString;
          AtualizaTipoEmbarque;
     end;
end;

procedure TfContainer.cTravarClick(Sender: TObject);
begin
     if Container.IsEmpty then Exit;
     with tContainer do begin
          sql.clear;
          sql.add('select * from Container where Numero = :pNumero');
          parambyName('pNumero').AsString := Container.FieldByName('Numero').AsString;
          open;
     end;
end;

procedure TfContainer.CalculaDemurrage;
var
  Dias: Integer;
  Valor: Currency;
  Taxa: Double;
begin
     with Container do begin
          if not Active or IsEmpty then Exit;
          if FieldByName('Previsao_SaidaData').IsNull then Exit;
          if FieldByName('Data_Entrega').IsNull then
             Dias := Trunc(Date) - Trunc(FieldByName('Previsao_SaidaData').AsDateTime)
          else
             Dias := Trunc(FieldByName('Data_Entrega').AsDateTime) - Trunc(FieldByName('Previsao_SaidaData').AsDateTime);
          if State in [dsInsert, dsEdit] then
             if FieldByName('Taxa').AsFloat = 0 then
                if Processos.Active and not Processos.IsEmpty then
                   FieldByName('Taxa').AsFloat := Processos.FieldByName('Taxa_FOB').AsFloat;
             
          Valor           := FieldByName('Valor_Demurrage').AsCurrency;
          Taxa            := FieldByName('Taxa').AsFloat;
          cDemurrage.Text := IntToStr(Dias);
          cTotalME.Text   := FormatFloat('#,##0.00', Valor * Dias);
          cTotalReal.Text := FormatFloat('#,##0.00', Valor * Dias * Taxa);
     end;
end;

procedure TfContainer.cValorDemurrageChange(Sender: TObject);
begin
     CalculaDemurrage;
end;

procedure TfContainer.AtualizaTipoEmbarque;
var
  Estado: Boolean;
begin
     Estado := UpperCase(cTipoEmbarque.Text) = 'LCL - INTEGRAL';
end;

procedure TfContainer.cTipoEmbarqueExit(Sender: TObject);
begin
     AtualizaTipoEmbarque;
end;



end.

