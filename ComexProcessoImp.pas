unit ComexProcessoImp;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, uniGUITypes, uniGUIAbstractClasses, uniGUIClasses, uniDBComboBox, uniMultiItem,
  uniGUIFrame, UniPageControl, uniDBGrid, uniPanel, uniDBLookUpComboBox, uniDBCheckBox, uniScrollBox, uniSpeedButton, uniDateTimePicker, 
  uniDBDateTimePicker, uniButton, uniBitBtn, uniDBNavigator, uniEdit, uniDBEdit, uniDBMemo, uniBasicGrid, uniGUIBaseClasses, uniComboBox, UniGroupBox, uniSpinEdit, unimToggle,
  FireDAC.Comp.Client, Funcoes, Data.DB, uniSweetAlert, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.Menus, uniMainMenu, FireDAC.Comp.DataSet, uniRadioGroup, uniCheckBox, uniListBox, uniMemo, uniLabel, uniDBRadioGroup;

type
  TfComexProcessoImp = class(TUniFrame)
    aLista: TUniTabSheet;
    pBarraNav: TUniPanel;
    Navega: TUniDBNavigator;
    bAdicionar: TUniSpeedButton;
    bEditar: TUniSpeedButton;
    bExcluir: TUniSpeedButton;
    bGravar: TUniSpeedButton;
    bCancelar: TUniSpeedButton;
    bFechar: TUniSpeedButton;
    pBarraPesq: TUniPanel;
    bPesquisa: TUniSpeedButton;
    cPesquisa: TUniEdit;
    Pasta: TUnipageControl;
    Alerta: TUniSweetAlert;
    dstClientes: TDataSource;
    dstIncoterms: TDataSource;
    dstMestre: TDataSource;
    dstUsuarios: TDataSource;
    tClientes: TFDQuery;
    tIncoterms: TFDQuery;
    tMestre: TFDQuery;
    tUsuarios: TFDQuery;
    MenuCusto: TPopupMenu;
    mnDesmarcarCusto: TuniMenuItem;
    mnDesmarcarCustoEntrada: TuniMenuItem;
    mnDesmarcarCustoOutros: TuniMenuItem;
    mnDesmarcarCustoTodos: TuniMenuItem;
    mnDesmarcarCustoTodosEntrada: TuniMenuItem;
    mnDesmarcarCustoTodosOutros: TuniMenuItem;
    mnDesmarcarSeletivo: TuniMenuItem;
    mnDesmarcarSeletivoTodos: TuniMenuItem;
    mnMarcarCusto: TuniMenuItem;
    mnMarcarCustoEntrada: TuniMenuItem;
    mnMarcarCustoOutros: TuniMenuItem;
    mnMarcarCustoTodos: TuniMenuItem;
    mnMarcarCustoTodosEntrada: TuniMenuItem;
    mnMarcarCustoTodosOutros: TuniMenuItem;
    mnMarcarSeletivo: TuniMenuItem;
    mnMarcarSeletivoTodos: TuniMenuItem;
    N1: TuniMenuItem;
    N2: TuniMenuItem;
    N3: TuniMenuItem;
    TabSheet1: TuniTabSheet;
    TabSheet10: TuniTabSheet;
    TabSheet2: TuniTabSheet;
    TabSheet3: TuniTabSheet;
    TabSheet4: TuniTabSheet;
    TabSheet7: TuniTabSheet;
    TabSheet8: TuniTabSheet;
    TabSheet9: TuniTabSheet;
    ProcessosImp: TFDQuery;
    dsProcessosImp: TDataSource;
    GradeLista: TUniDBGrid;
    tBeneficio: TFDQuery;
    dstBeneficio: TDataSource;
    tModal: TFDQuery;
    dstModal: TDataSource;
    bAdicoes: TUniButton;
    tCondCambial: TFDQuery;
    dstCondCambial: TDataSource;
    tExportador: TFDQuery;
    dstExportador: TDataSource;
    tFuncaoProd: TFDQuery;
    dstFuncaoProd: TDataSource;
    tViaTransp: TFDQuery;
    dstViaTransp: TDataSource;
    tMoedas: TFDQuery;
    dstMoedas: TDataSource;
    UniScrollBox3: TUniScrollBox;
    UniPanel3: TUniPanel;
    cCondicao_Pgto: TUniDBEdit;
    cLocal_Embarque: TUniDBEdit;
    cLocal_Desembarque: TUniDBEdit;
    clUF_Desembaraco: TUniDBLookupComboBox;
    cMargem_Lucro: TUniDBEdit;
    cDesconto_Operacional: TUniDBEdit;
    cDesconto_Adicional: TUniDBEdit;
    clLocal_Desembaraco: TUniDBLookupComboBox;
    GroupBox6: TUniGroupBox;
    cFator_FaturamentoValor: TUniDBEdit;
    cFator_SISCOMEXValor: TUniDBEdit;
    cData_PrevRegistro: TUniDBDateTimePicker;
    cData_PrevFaturamento: TUniDBDateTimePicker;
    cCondicao_Pagamento: TUniDBEdit;
    cFator_FreteValor: TUniDBEdit;
    cData_PrevFrete: TUniDBDateTimePicker;
    clPrevisao_FreteTransportador: TUniDBLookupComboBox;
    cFator_FaturamentoValorReal: TUniDBEdit;
    cFator_SISCOMEXValorReal: TUniDBEdit;
    cFator_FreteValorReal: TUniDBEdit;
    cFator_ArmazemValor: TUniDBEdit;
    cData_PrevArmazem: TUniDBDateTimePicker;
    clPrevisao_ArmazemFornecedor: TUniDBLookupComboBox;
    cFator_ArmazemValorReal: TUniDBEdit;
    cMargem_LucroValor: TUniDBEdit;
    cDesconto_OperacionalValor: TUniDBEdit;
    cDesconto_AdicionalValor: TUniDBEdit;
    cVencimento_Cambio: TUniDBEdit;
    cPais_Origem: TUniDBLookupComboBox;
    cObservacao: TUniDBMemo;
    cCSTPIS: TUniDBLookupComboBox;
    cCSTCOFINS: TUniDBLookupComboBox;
    cBCCredito: TUniDBComboBox;
    cConsignatario_CNPJ: TUniDBEdit;
    tRecintoAdua: TFDQuery;
    dstRecintoAdua: TDataSource;
    cRecinto_Aduaneiro: TUniDBLookupComboBox;
    cConsignatario_UF: TUniDBLookupComboBox;
    tEstados: TFDQuery;
    dstEstados: TDataSource;
    tPaises: TFDQuery;
    dstPaises: TDataSource;
    tLocalDesemb: TFDQuery;
    dstLocalDesemb: TDataSource;
    tCSTPIS: TFDQuery;
    dstCSTPIS: TDataSource;
    tCSTCOFINS: TFDQuery;
    dstCSTCOFINS: TDataSource;
    Texto: TFDQuery;
    dsTexto: TDataSource;
    UniScrollBox4: TUniScrollBox;
    UniPanel4: TUniPanel;
    cTexto: TUniDBMemo;
    UniScrollBox5: TUniScrollBox;
    UniPanel5: TUniPanel;
    bDespesas: TUniSpeedButton;
    Grade2: TUniDBGrid;
    UniGroupBox1: TUniGroupBox;
    cPgtoSai: TUniFormattedNumberEdit;
    cPgtoSel: TUniFormattedNumberEdit;
    cPgtoEnt: TUniFormattedNumberEdit;
    cPgtoOut: TUniFormattedNumberEdit;
    UniGroupBox3: TUniGroupBox;
    cTotalMestreDespesas2: TUniFormattedNumberEdit;
    cTotalMestreCusto2: TUniFormattedNumberEdit;
    cMestreRecebimentos2: TUniFormattedNumberEdit;
    UniGroupBox4: TUniGroupBox;
    cTotalCusto2: TUniFormattedNumberEdit;
    cTotalRecebimentos2: TUniFormattedNumberEdit;
    cTotalPagamentos2: TUniFormattedNumberEdit;
    dstFinanceiro: TDataSource;
    tFinanceiro: TFDQuery;
    UniScrollBox6: TUniScrollBox;
    UniPanel6: TUniPanel;
    RxDBGrid1: TUniDBGrid;
    UniScrollBox7: TUniScrollBox;
    UniPanel7: TUniPanel;
    DBGrid2: TUniDBGrid;
    bCadastroContainer: TUniButton;
    UniScrollBox9: TUniScrollBox;
    UniPanel9: TUniPanel;
    cListaDOC: TUniListBox;
    bDocumento: TUniBitBtn;
    BitBtn2: TUniBitBtn;
    BitBtn1: TUniBitBtn;
    BitBtn3: TUniBitBtn;
    UniScrollBox10: TUniScrollBox;
    UniPanel10: TUniPanel;
    DBGrid1: TUniDBGrid;
    bHistorico: TUniButton;
    tPlano: TFDQuery;
    dstPlano: TDataSource;
    Empresas: TFDQuery;
    EmpresasRazao_Social: TStringField;
    EmpresasCNPJ: TStringField;
    EmpresasUnidade: TStringField;
    EmpresasFechamento_Financeiro: TDateField;
    EmpresasEstado: TStringField;
    dsEmpresas: TDataSource;
    MotivoEsp: TFDQuery;
    dsMotivoEsp: TDataSource;
    UniTabSheet1: TUniTabSheet;
    UniPanel2: TUniPanel;
    cConhecimento: TUniDBEdit;
    cAgencia_Maritima: TUniDBEdit;
    cNavio_DataPrevista: TUniDBDateTimePicker;
    clTipo_Mercadoria: TUniDBLookupComboBox;
    clVia_Transporte: TUniDBLookupComboBox;
    cDocumento_CargaTipo: TUniDBComboBox;
    cQuantidade: TUniDBEdit;
    cVolumes: TUniDBEdit;
    cPeso_Liquido: TUniDBEdit;
    cEspecie: TUniDBEdit;
    cPeso_Bruto: TUniDBEdit;
    cNavio_DataChegada: TUniDBDateTimePicker;
    cNome_Transporte: TUniDBEdit;
    cDocumento_Carga: TUniDBEdit;
    cData_BL: TUniDBDateTimePicker;
    UniTabSheet2: TUniTabSheet;
    UniPanel8: TUniPanel;
    PainelInterno1: TUniPanel;
    cFOB: TUniDBEdit;
    cFrete: TUniDBEdit;
    cAliquota_ICMS: TUniDBEdit;
    cSeguro: TUniDBEdit;
    cValor_ICMS: TUniDBEdit;
    cTaxa_FOB: TUniDBEdit;
    cTaxa_Frete: TUniDBEdit;
    cTaxa_Seguro: TUniDBEdit;
    cValor_PIS: TUniDBEdit;
    cValor_COFINS: TUniDBEdit;
    cII: TUniDBEdit;
    cValor_IPI: TUniDBEdit;
    clMoeda_FOB: TUniDBLookupComboBox;
    cFOB_ME: TUniDBEdit;
    clMoeda_Frete: TUniDBLookupComboBox;
    cFrete_ME: TUniDBEdit;
    clMoeda_Seguro: TUniDBLookupComboBox;
    cSeguro_ME: TUniDBEdit;
    cAd_Valorem: TUniDBEdit;
    cAdValorem: TUniFormattedNumberEdit;
    cValor_Dumping: TUniDBEdit;
    cTaxa_SISCOMEX: TUniDBEdit;
    cReducao_ICMS: TUniDBEdit;
    cFOB_MEAdicoes: TUniDBEdit;
    cFOB_Adicoes: TUniDBEdit;
    cReducao_BC: TUniDBEdit;
    cValor_PIS2: TUniDBEdit;
    cValor_COFINS2: TUniDBEdit;
    cAFRMM: TUniDBEdit;
    cFOB_SemADVal: TUniFormattedNumberEdit;
    cFOB_SemADValReal: TUniFormattedNumberEdit;
    cFrete_NacionalReal: TUniDBEdit;
    cFrete_NacionalME: TUniDBEdit;
    UniPanel1: TUniPanel;
    PainelInterno2: TUniPanel;
    cData_RegistroDeclaracao: TUniDBDateTimePicker;
    cNumero_Declaracao: TUniDBEdit;
    cData_DesembaracoDeclaracao: TUniDBDateTimePicker;
    cCanal: TUniDBComboBox;
    PainelInterno3: TUniPanel;
    cPreco_Venda: TUniDBCheckBox;
    cRateia_FretePeso: TUniDBCheckBox;
    cRemover_FreteNacBC: TUniDBCheckBox;
    UniPanel11: TUniPanel;
    cProcesso_Abertura: TUniDBDateTimePicker;
    cData: TUniDBDateTimePicker;
    cProcesso: TUniDBEdit;
    cEmpresa: TUniDBLookupComboBox;
    cProcesso_Mestre: TUniDBLookupComboBox;
    cReferencia_Cliente: TUniDBEdit;
    cReferencia_Despachante: TUniDBEdit;
    clResponsavel: TUniDBLookupComboBox;
    UniPanel13: TUniPanel;
    cIncentivo: TUniDBLookupComboBox;
    clCliente: TUniDBLookupComboBox;
    clModalidade_Importacao: TUniDBLookupComboBox;
    cMotivo_SituacaoEspecial: TUniDBLookupComboBox;
    cRegime_Aduaneiro: TUniDBLookupComboBox;
    Regimes: TFDQuery;
    dsRegimes: TDataSource;
    UniPanel14: TUniPanel;
    UniDBCheckBox1: TUniDBCheckBox;
    UniDBCheckBox4: TUniDBCheckBox;
    UniPanel15: TUniPanel;
    cICMS_DIferido: TUniDBCheckBox;
    UniDBCheckBox7: TUniDBCheckBox;
    UniPanel16: TUniPanel;
    UniDBCheckBox8: TUniDBCheckBox;
    UniDBCheckBox2: TUniDBCheckBox;
    UniTabSheet3: TUniTabSheet;
    cProcesso_Fechamento: TUniDBDateTimePicker;
    cData_Encerramento: TUniDBDateTimePicker;
    cReferencia_DataEntrega: TUniDBDateTimePicker;
    UniDBGrid1: TUniDBGrid;
    Invoice: TFDQuery;
    dsInvoice: TDataSource;
    ProcessosImpRegistro: TLargeintField;
    ProcessosImpEmpresa: TStringField;
    ProcessosImpProcesso: TStringField;
    ProcessosImpDUIMP: TStringField;
    ProcessosImpData_Registro: TDateField;
    ProcessosImpData_Desembaraco: TDateField;
    ProcessosImpData_Abertura: TDateField;
    ProcessosImpData_Fechamento: TDateField;
    ProcessosImpValor_FOB: TFMTBCDField;
    ProcessosImpValor_Frete: TFMTBCDField;
    ProcessosImpValor_Seguro: TFMTBCDField;
    ProcessosImpValor_II: TFMTBCDField;
    ProcessosImpICMS_DIferido: TBooleanField;
    ProcessosImpAliquota_ICMS: TFMTBCDField;
    ProcessosImpValor_ICMS: TFMTBCDField;
    ProcessosImpUF_Desembaraco: TStringField;
    ProcessosImpQuantidade: TFMTBCDField;
    ProcessosImpVolumes: TFMTBCDField;
    ProcessosImpEspecie: TStringField;
    ProcessosImpQuantidade_Liberada: TFMTBCDField;
    ProcessosImpQuantidade_Digitada: TFMTBCDField;
    ProcessosImpPeso_Bruto: TFMTBCDField;
    ProcessosImpPeso_Liquido: TFMTBCDField;
    ProcessosImpValor_FOBME: TFMTBCDField;
    ProcessosImpMoeda_FOB: TSmallintField;
    ProcessosImpTaxa_FOB: TFMTBCDField;
    ProcessosImpValor_FreteME: TFMTBCDField;
    ProcessosImpMoeda_Frete: TSmallintField;
    ProcessosImpTaxa_Frete: TFMTBCDField;
    ProcessosImpValor_SeguroME: TFMTBCDField;
    ProcessosImpMoeda_Seguro: TSmallintField;
    ProcessosImpTaxa_Seguro: TFMTBCDField;
    ProcessosImpCondicao_Pgto: TStringField;
    ProcessosImpTipo_Mercadoria: TIntegerField;
    ProcessosImpNome_Transporte: TStringField;
    ProcessosImpLocal_Embarque: TStringField;
    ProcessosImpLocal_Desembarque: TStringField;
    ProcessosImpConhecimento_Embarque: TStringField;
    ProcessosImpDocumento_Carga: TStringField;
    ProcessosImpData_DOC: TDateField;
    ProcessosImpAgencia_Maritima: TStringField;
    ProcessosImpNavio_DataPrevista: TDateField;
    ProcessosImpNavio_DataChegada: TDateField;
    ProcessosImpCliente: TIntegerField;
    ProcessosImpConta_Impostos: TStringField;
    ProcessosImpConta_Despesas: TStringField;
    ProcessosImpBloqueado: TBooleanField;
    ProcessosImpRE_Numero: TStringField;
    ProcessosImpRE_DataAverbacao: TDateField;
    ProcessosImpDespachante: TSmallintField;
    ProcessosImpCanal_SISCOMEX: TStringField;
    ProcessosImpValor_PIS: TFMTBCDField;
    ProcessosImpValor_COFINS: TFMTBCDField;
    ProcessosImpValor_IPI: TFMTBCDField;
    ProcessosImpVencimento_Cambio: TSmallintField;
    ProcessosImpCourrier: TBooleanField;
    ProcessosImpValor_AdValorem: TFMTBCDField;
    ProcessosImpBeneficio_Fiscal: TStringField;
    ProcessosImpTipo_Declaracao: TSmallintField;
    ProcessosImpNatureza_Exportacao: TSmallintField;
    ProcessosImpTipo_Conhecimento: TSmallintField;
    ProcessosImpConta_Adiantamento: TStringField;
    ProcessosImpModalidade: TSmallintField;
    ProcessosImpResponsavel: TStringField;
    ProcessosImpContainer_Numero: TStringField;
    ProcessosImpProcesso_Mestre: TStringField;
    ProcessosImpCNPJ_Importado: TStringField;
    ProcessosImpMargem_Lucro: TFMTBCDField;
    ProcessosImpDesconto_Operacional: TFMTBCDField;
    ProcessosImpDesconto_Adicional: TFMTBCDField;
    ProcessosImpData_Encerramento: TDateField;
    ProcessosImpData_BL: TDateField;
    ProcessosImpData_PrevFaturamento: TDateField;
    ProcessosImpData_PrevRegistro: TDateField;
    ProcessosImpLocal_Desembaraco: TIntegerField;
    ProcessosImpDesativado: TBooleanField;
    ProcessosImpValor_FatorFaturamento: TFMTBCDField;
    ProcessosImpValor_FatorSISCOMEX: TFMTBCDField;
    ProcessosImpValor_MargemLucro: TFMTBCDField;
    ProcessosImpValor_DescontoAdicional: TFMTBCDField;
    ProcessosImpValor_DescontoOperacional: TFMTBCDField;
    ProcessosImpValor_Dumping: TFMTBCDField;
    ProcessosImpPais_Origem: TSmallintField;
    ProcessosImpValor_TaxaSISCOMEX: TFMTBCDField;
    ProcessosImpReducao_ICMS: TFMTBCDField;
    ProcessosImpObservacao: TMemoField;
    ProcessosImpValor_FOBMEAdicoes: TFMTBCDField;
    ProcessosImpValor_FOBAdicoes: TFMTBCDField;
    ProcessosImpDA: TBooleanField;
    ProcessosImpReducao_BC: TFMTBCDField;
    ProcessosImpValor_PIS2: TFMTBCDField;
    ProcessosImpValor_COFINS2: TFMTBCDField;
    ProcessosImpMemorando_Exportacao: TIntegerField;
    ProcessosImpCT_Numero: TStringField;
    ProcessosImpCT_Data: TDateField;
    ProcessosImpCT_Modelo: TStringField;
    ProcessosImpCT_Serie: TStringField;
    ProcessosImpOrigem_Mercadoria: TSmallintField;
    ProcessosImpBanco: TSmallintField;
    ProcessosImpReducao_PIS: TFMTBCDField;
    ProcessosImpReducao_COFINS: TFMTBCDField;
    ProcessosImpPIS_NFEntrada: TFMTBCDField;
    ProcessosImpPIS_NFESaida: TFMTBCDField;
    ProcessosImpCOFINS_NFEntrada: TFMTBCDField;
    ProcessosImpCOFINS_NFESaida: TFMTBCDField;
    ProcessosImpPIS_Majorada: TFMTBCDField;
    ProcessosImpCOFINS_Majorada: TFMTBCDField;
    ProcessosImpSuspensao_Impostos: TBooleanField;
    ProcessosImpRemover_Valoracao: TBooleanField;
    ProcessosImpReferencia_Cliente: TStringField;
    ProcessosImpCondicao_Pagamento: TSmallintField;
    ProcessosImpData_PrevFrete: TDateField;
    ProcessosImpValor_FatorFrete: TFMTBCDField;
    ProcessosImpPrevisao_FreteTransportador: TSmallintField;
    ProcessosImpValor_FatorSISCOMEXReal: TFMTBCDField;
    ProcessosImpValor_FatorFreteReal: TFMTBCDField;
    ProcessosImpValor_FatorFaturamentoReal: TFMTBCDField;
    ProcessosImpData_PrevArmazem: TDateField;
    ProcessosImpValor_FatorArmazem: TFMTBCDField;
    ProcessosImpValor_FatorArmazemReal: TFMTBCDField;
    ProcessosImpPrevisao_ArmazemFornecedor: TSmallintField;
    ProcessosImpReferencia_DataEntrega: TDateField;
    ProcessosImpCST_PIS: TStringField;
    ProcessosImpCST_COFINS: TStringField;
    ProcessosImpCodigo_BCCredito: TStringField;
    ProcessosImpApuracao_PISCOFINS: TBooleanField;
    ProcessosImpConsignatario_UF: TStringField;
    ProcessosImpConsignatario_CNPJ: TStringField;
    ProcessosImpValor_AFRMM: TFMTBCDField;
    ProcessosImpPreco_Venda: TBooleanField;
    ProcessosImpProforma_Numero: TStringField;
    ProcessosImpProforma_Data: TDateField;
    ProcessosImpCondicao_Frete: TStringField;
    ProcessosImpSeguradora: TStringField;
    ProcessosImpProforma_DataTaxa: TDateField;
    ProcessosImpData_TaxaFatura: TDateField;
    ProcessosImpData: TDateField;
    ProcessosImpNotificar: TSmallintField;
    ProcessosImpURF_Despacho: TStringField;
    ProcessosImpReferencia_Despachante: TStringField;
    ProcessosImpVia_Transporte: TSmallintField;
    ProcessosImpRateia_FretePeso: TBooleanField;
    ProcessosImpRemover_FreteNacBC: TBooleanField;
    ProcessosImpValor_FreteNacionalME: TFMTBCDField;
    ProcessosImpValor_FreteNacionalReal: TFMTBCDField;
    ProcessosImpRecinto_Aduaneiro: TIntegerField;
    ProcessosImpAd_Valorem: TFMTBCDField;
    ProcessosImpArmazem: TSmallintField;
    ProcessosImpCIDE_ValorDevido: TFMTBCDField;
    ProcessosImpCIDE_ValorRecolher: TFMTBCDField;
    ProcessosImpEnquadramento_Operacao: TStringField;
    ProcessosImpEstoque_Bloqueado: TBooleanField;
    ProcessosImpExonerado: TBooleanField;
    ProcessosImpIndicador_InfCompl: TStringField;
    ProcessosImpIndicador_RecintoAlf: TSmallintField;
    ProcessosImpLocal_EmbarqueCod: TIntegerField;
    ProcessosImpNavio_Ordem: TIntegerField;
    ProcessosImpNavio_PrevSaida: TSQLTimeStampField;
    ProcessosImpNumero_BL: TStringField;
    ProcessosImpNumero_HouseBL: TStringField;
    ProcessosImpNumero_TFA: TStringField;
    ProcessosImpOrigem: TStringField;
    ProcessosImpPais: TSmallintField;
    ProcessosImpPrioridade_Carga: TIntegerField;
    ProcessosImpRecinto_AlfandegarioCod: TIntegerField;
    ProcessosImpTransporte_Viagem: TStringField;
    ProcessosImpTUP: TFMTBCDField;
    ProcessosImpUltima_Atualizacao: TSQLTimeStampField;
    ProcessosImpVia_EspecialTransp: TSmallintField;
    ProcessosImpDocumento_CargaTipo: TStringField;
    ProcessosImpMotivo_SituacaoEspecial: TStringField;
    ProcessosImpRegime_Aduaneiro: TSmallintField;
    aCEMercante: TUniTabSheet;
    PastaCE: TUniPageControl;
    aCEConhecimento: TUniTabSheet;
    aCETransporte: TUniTabSheet;
    ScrollCETransporte: TUniScrollBox;
    cCENavio: TUniDBEdit;
    cCENavio_IMO: TUniDBEdit;
    cCEViagem: TUniDBEdit;
    cCEBandeira: TUniDBEdit;
    cCEArmador: TUniDBEdit;
    cCEArmador_CNPJ: TUniDBEdit;
    cCEAgencia: TUniDBEdit;
    cCEAgencia_CNPJ: TUniDBEdit;
    cCEPorto_Embarque: TUniDBEdit;
    cCEPorto_Desembarque: TUniDBEdit;
    cCEPorto_Origem: TUniDBEdit;
    cCEPorto_Destino: TUniDBEdit;
    cCEPais_Origem: TUniDBEdit;
    cCEPais_Procedencia: TUniDBEdit;
    cCEData_Embarque: TUniDBEdit;
    cCEData_ChegadaPrevista: TUniDBEdit;
    cCEData_Chegada: TUniDBEdit;
    cCEData_Desembarque: TUniDBEdit;
    aCEPartes: TUniTabSheet;
    ScrollCEPartes: TUniScrollBox;
    cCEEmbarcador: TUniDBEdit;
    cCEEmbarcador_Endereco: TUniDBEdit;
    cCEConsignatario: TUniDBEdit;
    cCEConsignatario_CNPJ: TUniDBEdit;
    cCEConsignatario_CPF: TUniDBEdit;
    cCEConsignatario_Endereco: TUniDBEdit;
    cCENotificante: TUniDBEdit;
    cCENotificante_Endereco: TUniDBEdit;
    cCEAgente_Carga: TUniDBEdit;
    cCEAgente_Carga_CNPJ: TUniDBEdit;
    aCECarga: TUniTabSheet;
    ScrollCECarga: TUniScrollBox;
    cCEDescricao_Mercadoria: TUniDBMemo;
    cCEMarcas_Numeros: TUniDBMemo;
    cCEPeso_Bruto: TUniDBEdit;
    cCECubagem: TUniDBEdit;
    cCEQuantidade_Volumes: TUniDBEdit;
    cCETipo_Volume: TUniDBEdit;
    cCEQuantidade_Container: TUniDBEdit;
    cCECarga_Perigosa: TUniDBEdit;
    cCECarga_Refrigerada: TUniDBEdit;
    aCEFrete: TUniTabSheet;
    ScrollCEFrete: TUniScrollBox;
    cCEModalidade_Frete: TUniDBEdit;
    cCEMoeda_Frete: TUniDBEdit;
    cCEValor_Frete: TUniDBEdit;
    cCEValor_Despesas: TUniDBEdit;
    cCEValor_FreteTotal: TUniDBEdit;
    cCEValor_FretePrepaid: TUniDBEdit;
    cCEValor_FreteCollect: TUniDBEdit;
    cCELocal_Pagamento: TUniDBEdit;
    aCEAFRMM: TUniTabSheet;
    ScrollCEAFRMM: TUniScrollBox;
    cCEAFRMM_BaseCalculo: TUniDBEdit;
    cCEAFRMM_Aliquota: TUniDBEdit;
    cCEAFRMM_Valor: TUniDBEdit;
    cCEAFRMM_ValorPago: TUniDBEdit;
    cCEAFRMM_DataPagamento: TUniDBEdit;
    cCEAFRMM_Situacao: TUniDBEdit;
    cCEAFRMM_Isencao: TUniDBEdit;
    cCEAFRMM_Suspensao: TUniDBEdit;
    cCEAFRMM_Beneficio: TUniDBEdit;
    cCEAFRMM_TUM: TUniDBEdit;
    aCEControle: TUniTabSheet;
    ScrollCEControle: TUniScrollBox;
    cCEBloqueado: TUniDBEdit;
    cCEMotivo_Bloqueio: TUniDBMemo;
    cCEPendencias: TUniDBMemo;
    cCEPresenca_Carga: TUniDBEdit;
    cCEData_PresencaCarga: TUniDBEdit;
    cCERecinto_Aduaneiro: TUniDBEdit;
    cCEURF_Despacho: TUniDBEdit;
    cCEDUIMP: TUniDBEdit;
    cCEDI: TUniDBEdit;
    cCEObservacoes: TUniDBMemo;
    cCEOrigem_Dados: TUniDBEdit;
    cCEData_Consulta: TUniDBEdit;
    cCEData_Inclusao: TUniDBEdit;
    cCEData_Alteracao: TUniDBEdit;
    cCERetorno_JSON: TUniDBMemo;
    aCEDetItens: TUniTabSheet;
    NavCEItens: TUniDBNavigator;
    GradeCEItens: TUniDBGrid;
    aCEDetFretes: TUniTabSheet;
    NavCEFretes: TUniDBNavigator;
    GradeCEFretes: TUniDBGrid;
    aCEDetEventos: TUniTabSheet;
    NavCEEventos: TUniDBNavigator;
    GradeCEEventos: TUniDBGrid;
    CEMercante: TFDQuery;
    dsCEMercante: TDataSource;
    CEMercanteItens: TFDQuery;
    dsCEMercanteItens: TDataSource;
    CEMercanteFretes: TFDQuery;
    dsCEMercanteFretes: TDataSource;
    CEMercanteEventos: TFDQuery;
    dsCEMercanteEventos: TDataSource;
    UniPanel12: TUniPanel;
    UniPanel18: TUniPanel;
    UniPanel19: TUniPanel;
    UniPanel20: TUniPanel;
    UniPanel21: TUniPanel;
    UniPanel22: TUniPanel;
    UniPanel23: TUniPanel;
    cCENumero: TUniDBEdit;
    cCENumero_Master: TUniDBEdit;
    cCETipo: TUniDBEdit;
    cCECategoria: TUniDBEdit;
    cCESituacao: TUniDBEdit;
    cCEConhecimento: TUniDBEdit;
    cCEConhecimento_Master: TUniDBEdit;
    cCEData_Emissao: TUniDBEdit;
    cCEData_Registro: TUniDBEdit;
    cCERUC: TUniDBEdit;
    cCEManifesto: TUniDBEdit;
    cCEEscala: TUniDBEdit;
    GradeCE: TUniDBGrid;
    UniPanel17: TUniPanel;
    UniDBNavigator1: TUniDBNavigator;
    UniSpeedButton1: TUniSpeedButton;
    UniSpeedButton2: TUniSpeedButton;
    UniSpeedButton3: TUniSpeedButton;
    UniSpeedButton4: TUniSpeedButton;
    UniSpeedButton5: TUniSpeedButton;
    UniSpeedButton6: TUniSpeedButton;
    UniButton1: TUniButton;
    procedure CEAntesInserir(DataSet: TDataSet);
    procedure CEAntesGravar(DataSet: TDataSet);
    procedure CENovoRegistro(DataSet: TDataSet);
    procedure UniFrameCreate(Sender: TObject);
    procedure bCancelarClick(Sender: TObject);
    procedure LigaBotoes(Estado:boolean);
    procedure bGravarClick(Sender: TObject);
    procedure bExcluirClick(Sender: TObject);
    procedure bAdicionarClick(Sender: TObject);
    procedure bEditarClick(Sender: TObject);
    procedure bFecharClick(Sender: TObject);
    procedure bPesquisaClick(Sender: TObject);
    procedure cPesquisaKeyDown(Sender: TObject; var Key: Word;Shift: TShiftState);
    procedure ProcessosImpBeforePost(DataSet: TDataSet);
    procedure ProcessosImpBeforeDelete(DataSet: TDataSet);
//    procedure cFrete_NacionalMEChange(Sender: TObject);
//    procedure clLocal_DesembaracoCodigoExit(Sender: TObject);
//    procedure RxDBGrid1DblClick(Sender: TObject);
//    procedure DBGrid2DblClick(Sender: TObject);
//    procedure DBGrid2DblClick(Sender: TObject);
//    procedure GradeListaDblClick(Sender: TObject);
    procedure clModalidade_ImportacaoExit(Sender: TObject);
    procedure cProcesso_MestreExit(Sender: TObject);
//    procedure clVia_TransporteExit(Sender: TObject);
    procedure cData_RegistroDeclaracaoChange(Sender: TObject);
    procedure cData_RegistroDeclaracaoExit(Sender: TObject);
    procedure cAliquota_ICMSChange(Sender: TObject);
    procedure cTaxa_FOBChange(Sender: TObject);
//    procedure clMoeda_FOBExit(Sender: TObject);
    procedure cFOB_MEChange(Sender: TObject);
//    procedure clMoeda_FreteExit(Sender: TObject);
    procedure cFrete_MEChange(Sender: TObject);
    procedure cProcessoChange(Sender: TObject);
    procedure cProcessoExit(Sender: TObject);
    procedure clClienteExit(Sender: TObject);
    procedure cProcesso_AberturaChange(Sender: TObject);
    procedure cNumero_DeclaracaoChange(Sender: TObject);
    procedure cVolumesChange(Sender: TObject);
//    procedure cEspecieChange(Sender: TObject);
//    procedure clMoeda_SeguroExit(Sender: TObject);
//    procedure cReducao_ICMSChange(Sender: TObject);
//    procedure cReducao_BCChange(Sender: TObject);
//    procedure Grade2DblClick(Sender: TObject);
//    procedure DBGrid1DblClick(Sender: TObject);
    procedure cListaDOCDblClick(Sender: TObject);
    procedure ProcessosImpAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.dfm}

uses MainModule, Main;

procedure TfComexProcessoImp.CEAntesInserir(DataSet: TDataSet);
begin
  if not ProcessosImp.Active or ProcessosImp.IsEmpty or (ProcessosImp.State <> dsBrowse) then raise Exception.Create('Grave o processo antes de incluir o CE.');
  if DataSet <> CEMercante then if not CEMercante.Active or CEMercante.IsEmpty or (CEMercante.State <> dsBrowse) then raise Exception.Create('Grave o CE antes de incluir os detalhes.');
end;

procedure TfComexProcessoImp.CENovoRegistro(DataSet: TDataSet);
begin
  if DataSet = CEMercante then
    DataSet.FieldByName('Registro_Processo').AsLargeInt := ProcessosImpRegistro.AsLargeInt
  else
    DataSet.FieldByName('Registro_CEMercante').AsInteger := CEMercante.FieldByName('Registro').AsInteger;
end;

procedure TfComexProcessoImp.CEAntesGravar(DataSet: TDataSet);
var S: string; I: Integer;
begin
  CEAntesInserir(DataSet);
  if DataSet = CEMercante then begin
    S := Trim(DataSet.FieldByName('Numero').AsString);
    if Length(S) <> 15 then
      raise Exception.Create('Informe os 15 digitos do CE Mercante.');
    for I := 1 to Length(S) do
      if not CharInSet(S[I], ['0'..'9']) then
        raise Exception.Create('O CE deve conter apenas numeros.');
    DataSet.FieldByName('Numero').AsString := S;
    DataSet.FieldByName('Data_Alteracao').AsDateTime := Now;
    if DataSet.State = dsInsert then
      DataSet.FieldByName('Data_Inclusao').AsDateTime := Now;
  end;
end;

procedure TfComexProcessoImp.bAdicionarClick(Sender: TObject);
begin
      with ProcessosImp do begin
           try
               LigaBotoes(false);
               Append;
                    FieldByName('Empresa').Value := UniMainModule.mEmpresaAtiva;
               Texto.Append;
           except
               MessageDlg('Falha desconhecida, não pode adicionar um novo registro!', mtError, []);
           end;
      end;
end;

procedure TfComexProcessoImp.bExcluirClick(Sender: TObject);
begin
     with ProcessosImp do begin
          MessageDlg('Deseja realmente excluir estes dados?'+#13+#13+FieldByName('Processo').AsString, mtConfirmation,mbYesNo,
                    procedure(Comp:TComponent; ARes: Integer)
                    begin
                          if ARes = mrYes then begin
                             Delete;
                             Alerta.Text := 'Registro excluído do banco de dados!';
                             Alerta.Execute;
                          end;
                    end);
     end;
end;

procedure TfComexProcessoImp.bGravarClick(Sender: TObject);
begin
      with ProcessosImp do begin
           if (State = dsInsert) and (Existe(ProcessosImp, 'Processo', FieldByName('Processo').AsString)) then begin
              MessageDlg('Já existe um "Processo" cadastrado com esse codigo!'+#13+#13, mtError, [mbOK]);
              cProcesso.SetFocus;
              Abort;
           end;
           if Trim(FieldByName('Processo').AsString) = '' then begin
              MessageDlg('O campo "Processo" não pode ficar em branco!', mtError, [mbOK]);
              cProcesso.SetFocus;
              Abort;
           end;
           if Trim(FieldByName('Processo').AsString) = '' then begin
              MessageDlg('O campo "Processo" não pode ficar em branco!', mtError, [mbOK]);
              cProcesso.SetFocus;
              Abort;
           end;
           try
               // Gera o registro em caso de inclusão.
//               if State = dsInsert then begin
//                  FieldByName('Registro').Value := GeraCodigo('ProcessosImp', 'Registro');
//               end;
               Post;
               Texto.Post;
               LigaBotoes(true);
               Alerta.Text := 'Registro salvo no banco de dados!'; 
               Alerta.Execute;
           except
               MessageDlg('Falha desconhecida, não pode salvar o registro corrente!', mtError, []);
           end;
      end;
end;

procedure TfComexProcessoImp.bCancelarClick(Sender: TObject);
begin
      ProcessosImp.Cancel;
      Texto.Cancel;
      LigaBotoes(true);
end;

procedure TfComexProcessoImp.bEditarClick(Sender: TObject);
begin
     try
         LigaBotoes(false);
         ProcessosImp.Edit;
         Texto.Edit;
         cProcesso.setfocus;
     except
        MessageDlg('Falha desconhecida, não pode editar o registro corrente!', mtError, []);
     end;
end;

procedure TfComexProcessoImp.bFecharClick(Sender: TObject);
begin
      MainForm.PagePrincipal.Pages[MainForm.PagePrincipal.ActivePageIndex].free;
end;

procedure TfComexProcessoImp.LigaBotoes(Estado:boolean);
begin
     Navega.Enabled     := Estado;
     bEditar.Enabled    := Estado;
     bExcluir.Enabled   := Estado;
     bAdicionar.Enabled := Estado;
     bCancelar.Enabled  := not Estado;
     bGravar.Enabled    := not Estado;
     uniPanel1.Enabled  := not Estado;
     uniPanel2.Enabled  := not Estado;
     uniPanel3.Enabled  := not Estado;
     uniPanel4.Enabled  := not Estado;
     uniPanel5.Enabled  := not Estado;
     uniPanel6.Enabled  := not Estado;
     uniPanel7.Enabled  := not Estado;
     uniPanel8.Enabled  := not Estado;
     uniPanel9.Enabled  := not Estado;
     uniPanel10.Enabled := not Estado;
     aCEMercante.TabVisible := Estado;
     if not Estado then Pasta.ActivePageIndex := 1;
end;

procedure TfComexProcessoImp.UniFrameCreate(Sender: TObject);
var
  i:integer;
begin
      GradeLista.Enabled := false;
      GradeLista.DataSource.DataSet.DisableControls;
      
      // Alinhando todas as ficha de dados ao centro do form.
      for i := 0 to ComponentCount -1 do begin
          if (Components[i] is TUniPanel) and (Components[i].tag = 0) then begin
             TuniPanel(Components[i]).Top   := 30;
             TuniPanel(Components[i]).Left  := ((Pasta.Width - TuniPanel(Components[i]).Width) div 2);
             TuniPanel(Components[i]).Color := clNone
          end;
      end;

      LigaBotoes(true);
      Pasta.ActivePageIndex := 0;

      with ProcessosImp do begin
           sql.clear;
           sql.add('select *');
           sql.add('from   ProcessosImp');
           sql.add('order by Processo');
           open;
      end;
      with MotivoEsp do begin
           sql.clear;
           sql.add('select * from MotivoSituacao order by Codigo');
           Open;
      end;
      with tMestre do begin
           sql.Clear;
           sql.Add('select Processo from ProcessosImp where(ltrim(rtrim(Processo_Mestre)) = '''' or Processo_Mestre is null)');
           sql.Add('order by Processo');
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
      with tBeneficio do begin
           sql.Clear;
           sql.Add('select Codigo, Estado, Nome from BeneficioFiscal');
           sql.Add('order by Nome');
           open;
      end;
      with tIncoterms do begin
           sql.Clear;
           sql.Add('select Codigo, Descricao from Incoterms');
           sql.Add('order by Descricao');
           open;
      end;
      with tClientes do begin
           sql.Clear;
           sql.Add('select Codigo, Nome from Destinatarios where Cliente = 1');
           sql.Add('order by Nome');
           open;
      end;
      with tExportador  do begin
           sql.Clear;
           sql.Add('select Codigo, Nome from Destinatarios where Exportador = 1');
           sql.Add('order by Nome');
           open;
      end;
      with tModal do begin
           sql.Clear;
           sql.Add('select Codigo, Descricao from ModalidadeImportacao');
           sql.Add('order by Descricao');
           open;
      end;
      with tUsuarios do begin
           sql.Clear;
           sql.Add('select Matricula, Nome from Usuarios');
           sql.Add('order by Nome');
           open;
      end;
      with tCondCambial do begin
           sql.Clear;
           sql.Add('select Codigo, Descricao from CondicaoCambial');
           sql.Add('order by Descricao');
           open;
      end;
      with tFuncaoProd do begin
           sql.Clear;
           sql.Add('select Codigo, Descricao from FuncaoProduto');
           sql.Add('order by Descricao');
           open;
      end;
      with tViaTransp do begin
           sql.Clear;
           sql.Add('select Codigo, Descricao from ViaTransporte');
           sql.Add('order by Descricao');
           open;
      end;
      with tMoedas do begin
           sql.Clear;
           sql.Add('select Codigo, Nome, Simbolo from Moedas');
           sql.Add('order by Nome');
           open;
      end;
      with tRecintoAdua do begin
           sql.Clear;
           sql.Add('select Codigo, Nome from RecintoAduaneiro');
           sql.Add('order by Nome');
           open;
      end;
      with tEstados do begin
           sql.Clear;
           sql.Add('select UF, Nome from Estados');
           sql.Add('order by Nome');
           open;
      end;
      with tPaises do begin
           sql.Clear;
           sql.Add('select Codigo, Nome from Paises');
           sql.Add('order by Nome');
           open;
      end;
      with tLocalDesemb do begin
           sql.Clear;
           sql.Add('select Codigo, Nome from Paises');
           sql.Add('order by Nome');
           open;
      end;
      with tCSTPIS do begin
           sql.Clear;
           sql.Add('select Codigo, Descricao from CSTPIS');
           sql.Add('order by Descricao');
           open;
      end;
      with tCSTCOFINS do begin
           sql.Clear;
           sql.Add('select Codigo, Descricao from CSTCOFINS');
           sql.Add('order by Descricao');
           open;
      end;
      with tCSTCOFINS do begin
           sql.Clear;
           sql.Add('select Codigo, Descricao from CSTCOFINS');
           sql.Add('order by Descricao');
           open;
      end;
      with Regimes do begin
           sql.Clear;
           sql.Add('select Codigo, Descricao from RegimesAduaneiros');
           sql.Add('order by Descricao');
           open;
      end;
      with Invoice do begin
           sql.clear;
           sql.add('select inv.Numero');
           sql.add('      ,inv.Data');
           sql.add('      ,inv.Total_FaturaME');
           sql.add('      ,inv.Total_Fatura');
           sql.add('      ,inv.Condicao_Cambio');
           sql.add('      ,Exportador = dst.Nome');
           sql.add('      ,inv.Numero_ROF');
           sql.add('      ,inv.Data_Vencimento');
           sql.add('      ,inv.INCOTERMS');
           sql.add('from Invoice inv');
           sql.add('inner join Destinatarios dst on  dst.Codigo = inv.Exportador');
           open;
      end;
{
      CEMercante.Open;
      CEMercanteItens.Open;
      CEMercanteFretes.Open;
      CEMercanteEventos.Open;
      }
      GradeLista.Enabled := true;
      GradeLista.DataSource.DataSet.EnableControls;
end;

procedure TfComexProcessoImp.cPesquisaKeyDown(Sender: TObject; var Key: Word;Shift: TShiftState);
begin
     if Key = VK_RETURN then begin
        bPesquisa.Click;
     end;
end;

procedure TfComexProcessoImp.bPesquisaClick(Sender: TObject);
begin
     ProcessosImp.Cancel;
     LigaBotoes(true);
     //Pesquisa(ProcessosImp, 'Processo', 'Processo', cPesquisa.text)
     Filtra(ProcessosImp, 'Processo', cPesquisa.text)
end;

procedure TfComexProcessoImp.ProcessosImpBeforePost(DataSet: TDataSet);
begin
     LogDados(DataSet, DataSet.FieldByName('Processo').AsString, EstadoTabela(DataSet));
end;

procedure TfComexProcessoImp.ProcessosImpAfterScroll(DataSet: TDataSet);
begin
      with Texto do begin 
           sql.clear;
           sql.add('select * from ProcessosTexto where Processo = :pProc');
           parambyname('pProc').asstring := ProcessosImp.FieldByName('Processo').AsString;
           Open;
      end;
      with tFinanceiro do begin 
           sql.clear;
           sql.add('select Pagamento    = sum(case when Tipo = ''P'' then Valor_Total else 0 end)');
           sql.add('      ,Recebimentos = sum(case when Tipo = ''R'' then Valor_Total else 0 end)');
           sql.add('      ,Entrada      = sum(case when Tipo = ''P'' and custo_entrada  = 1 then Valor_Total else 0 end)');
           sql.add('      ,Saida        = sum(case when Tipo = ''P'' and Custo_Saida    = 1 then Valor_Total else 0 end)');
           sql.add('      ,Seletivo     = sum(case when Tipo = ''P'' and Custo_Seletivo = 1 then Valor_Total else 0 end)');
           sql.add('      ,Outros       = sum(case when Tipo = ''P'' and custo_outros   = 1 then Valor_Total else 0 end)');
           sql.add('from  pagarreceber');
           sql.add('where Processo = :pProc');
           parambyname('pProc').asstring := ProcessosImp.FieldByName('Processo').AsString;
           Open;
           cPgtoEnt.Value := FieldByName('Entrada').AsCurrency;
           cPgtoSai.Value := FieldByName('Saida').AsCurrency;
           cPgtoOut.Value := FieldByName('Outros').AsCurrency;
           cPgtoSel.Value := FieldByName('Seletivo').AsCurrency;
      end;
end;

procedure TfComexProcessoImp.ProcessosImpBeforeDelete(DataSet: TDataSet);
begin
      LogDados(DataSet, DataSet.FieldByName('Processo').AsString, 'Delete');
end;

procedure TfComexProcessoImp.clModalidade_ImportacaoExit(Sender: TObject);
begin
//      With Dados do begin
//           If ProcessosDOCModalidade_Importacao.AsInteger = 1 then begin
//              ProcessosDOCConsignatario_CNPJ.Value := EmpresasCNPJ.AsString;
//              ProcessosDOCConsignatario_UF.Value   := EmpresasEstado.AsString;
//           End;
//      End;     
end;

procedure TfComexProcessoImp.cProcesso_MestreExit(Sender: TObject);
begin
//      With Dados do begin
//           If (ProcessosDOC.State = dsInsert) and (Trim(ProcessosDOCProcesso_Mestre.AsString) <> '') then begin
//              ProcessosDOCIncoterms.Value            := tMestreIncoterms.Value;
//              ProcessosDOCRecinto_Alfandegario.Value := tMestreRecinto_Alfandegario.Value;
//              ProcessosDOCUF_Desembaraco.Value       := tMestreUF_Desembaraco.Value;
//              ProcessosDOCEspecie.Value              := tMestreEspecie.Value;
//              ProcessosDOCMoeda_FOB.Value            := tMestreMoeda_FOB.Value;
//              ProcessosDOCMoeda_Frete.Value          := tMestreMoeda_Frete.Value;
//              ProcessosDOCMoeda_Seguro.Value         := tMestreMoeda_Seguro.Value;
//              ProcessosDOCTipo_Mercadoria.Value      := tMestreTipo_Mercadoria.Value;
//              ProcessosDOCVia_Transporte.Value       := tMestreVia_Transporte.Value;
//              ProcessosDOCNome_Transporte.Value      := tMestreNome_Transporte.Value;
//              ProcessosDOCOrigem.Value               := tMestreOrigem.Value;
//              ProcessosDOCLocal_Embarque.Value       := tMestreLocal_Embarque.Value;
//              ProcessosDOCLocal_Desembarque.Value    := tMestreLocal_Desembarque.Value;
//              ProcessosDOCNumero_DOC.Value           := tMestreNumero_DOC.Value;
//              ProcessosDOCAgencia_Maritima.Value     := tMestreAgencia_Maritima.Value;
//
//              If not tMestre.FieldByName('Data_DOC').IsNull           then ProcessosDOCData_DOC.Value           := tMestreData_DOC.Value;
//              If not tMestre.FieldByName('Navio_DataPrevista').IsNull then ProcessosDOCNavio_DataPrevista.Value := tMestreNavio_DataPrevista.Value;
//              If not tMestre.FieldByName('Navio_DataChegada').IsNull  then ProcessosDOCNavio_DataChegada.Value  := tMestreNavio_DataChegada.Value;
//              If not tMestre.FieldByName('Data_Fatura').IsNull        then ProcessosDOCData_Fatura.Value        := tMestreData_Fatura.Value;
//              If not tMestre.FieldByName('Data_BL').IsNull            then ProcessosDOCData_BL.Value            := tMestreData_BL.Value;
//
//              ProcessosDOCCliente.Value                 := tMestreCliente.Value;
//              ProcessosDOCConta_Impostos.Value          := tMestreConta_Impostos.Value;
//              ProcessosDOCConta_Despesas.Value          := tMestreConta_Despesas.Value;
//              ProcessosDOCConta_Adiantamento.Value      := tMestreConta_Adiantamento.Value;
//              ProcessosDOCFornecedor.Value              := tMestreFornecedor.Value;
//              ProcessosDOCDocumento_Carga.Value         := tMestreDocumento_Carga.Value;
//              ProcessosDOCincentivo_Fiscal.Value        := tMestreincentivo_Fiscal.Value;
//              ProcessosDOCPais.Value                    := tMestrePais.Value;
//              ProcessosDOCModalidade_Importacao.Value   := tMestreModalidade_Importacao.Value;
//              ProcessosDOCContainer_Numero.Value        := tMestreContainer_Numero.Value;
//              ProcessosDOCLocal_DesembaracoCodigo.Value := tMestreLocal_DesembaracoCodigo.Value;
//              ProcessosDOCCodigo_PaisOrigem.Value       := tMestreCodigo_PaisOrigem.Value;
//           End;
//      End;
end;

procedure TfComexProcessoImp.cData_RegistroDeclaracaoChange(Sender: TObject);
begin
//      cDataRegistro_DI.Color := clWindow;
end;

procedure TfComexProcessoImp.cData_RegistroDeclaracaoExit(Sender: TObject);
begin
//      With Dados do Begin
//           If Trim(ProcessosDOCMoeda_FOB.AsString) <> '' then begin
//              If Cotacao.Locate('Moeda;Data', VarArrayOf([ProcessosDOCMoeda_FOB.Value, ProcessosDOCData_RegistroDeclaracao.Value]), [loCaseInsensitive]) = True then begin
//                 ProcessosDOCTaxa_FOB.Value := CotacaoValor.Value;
//                 ProcessosDOCFOB.Value      := (ProcessosDOCFOB_ME.Value * CotacaoValor.Value );
//              End;
//           End;
//           If Trim(ProcessosDOCMoeda_Frete.AsString) <> '' then begin
//              If Cotacao.Locate('Moeda;Data', VarArrayOf([ProcessosDOCMoeda_Frete.Value, ProcessosDOCData_RegistroDeclaracao.Value]), [loCaseInsensitive]) = True then begin
//                 ProcessosDOCTaxa_Frete.Value := CotacaoValor.Value;
//                 ProcessosDOCFrete.Value      := (ProcessosDOCFrete_ME.Value * CotacaoValor.Value);
//              End;
//           End;
//           If Trim(ProcessosDOCMoeda_Seguro.AsString) <> '' then begin
//              If Cotacao.Locate('Moeda;Data', VarArrayOf([ProcessosDOCMoeda_Seguro.Value, ProcessosDOCData_RegistroDeclaracao.Value]), [loCaseInsensitive]) = True then begin
//                 ProcessosDOCTaxa_Seguro.Value := CotacaoValor.Value;
//                 ProcessosDOCSeguro.Value      := (ProcessosDOCSeguro_ME.Value * CotacaoValor.Value );
//              End;
//           End;
//      End;
end;

procedure TfComexProcessoImp.cAliquota_ICMSChange(Sender: TObject);
begin
//     cICMS.Color := clWindow;
end;

procedure TfComexProcessoImp.cTaxa_FOBChange(Sender: TObject);
begin
//     with Dados do Begin
//          if ProcessosDOC.State = dsEdit then begin
//             Adicoes.SQL.Clear;
//             Adicoes.SQl.Add('SELECT * FROM Adicoes WHERE(DI = :pDI)');
//             Adicoes.ParamByName('pDI').AsString := ProcessosDOCNumero_Declaracao.Value;
//             Adicoes.Open;
//
//             Janela_Processamento := TJanela_Processamento.Create(Self);
//             Janela_Processamento.Progresso.Max      := Adicoes.RecordCount;
//             Janela_Processamento.Progresso.Position := 0;
//             Janela_Processamento.lProcesso.Caption  := 'Ajustando o valor dos itens da DI...';
//             Janela_Processamento.Show;
//
//             Adicoes.First;
//             while not Adicoes.Eof do begin
//                   Adicoes.Edit;
//                           AdicoesValor_UnitarioReal.Value := ( AdicoesValor_Unitario.Value * ProcessosDOCTaxa_FOB.Value);
//                   Adicoes.Post;
//                   Adicoes.Next;
//                   Janela_Processamento.Progresso.Position := Janela_Processamento.Progresso.Position + 1;
//                   Application.ProcessMessages;
//             end;
//             Janela_Processamento.Close;
//          end;
//     end;
end;

procedure TfComexProcessoImp.cFOB_MEChange(Sender: TObject);
begin
//     cFOBME.Color := clWindow;
end;

procedure TfComexProcessoImp.cFrete_MEChange(Sender: TObject);
begin
//     cFreteME.Color := clWindow;
end;

procedure TfComexProcessoImp.cProcessoChange(Sender: TObject);
//Var
//   i, mDiferenca: Integer;
begin
//       With Dados do begin
//            mDI := ProcessosDOCNumero_Declaracao.AsString;
//            If mFechou = false then begin
//               cProcesso.Color   := clWindow;
//               titens.Connection :=  Dados.Banco_Empresas;
//               tItens.SQL.Clear;
//               tItens.SQL.Add('SELECT COUNT(*) AS Itens FROM Adicoes WHERE(DI = :pDI) AND (DI <> '''') ');
//               tItens.ParamByName('pDI').AsString := ProcessosDOCNumero_Declaracao.Value;
//               tItens.Open;
//               bAdicoes.Caption := '&Itens DI ['+formatfloat('0000', tItens.FieldByName('Itens').Asinteger)+']';
//               tItens.Close;
//               cAdValorem.Value := (ProcessosDOCAd_Valorem.Value / ProcessosDOCTaxa_FOB.Value);
//
//               tItens.SQL.Clear;
//               tItens.SQL.Add('SELECT SUM(Valor_SemAdValorem * Quantidade) AS Valor FROM Adicoes WHERE(DI = :pDI) AND (DI <> '''') ');
//               tItens.ParamByName('pDI').AsString := ProcessosDOCNumero_Declaracao.Value;
//               tItens.Open;
//
//               cFOB_SemAdVal.Value     := tItens.FieldByName('Valor').AsCurrency;
//               cFOB_SemAdValReal.Value := cFOB_SemAdVal.Value * ProcessosDOCTaxa_FOB.Value;
//
//               Produtos.SQL.Clear;
//               Produtos.SQL.Add('SELECT * FROM Produtos WHERE(Codigo IN(SELECT DISTINCT Codigo_Mercadoria FROM Adicoes WHERE(DI = :pDI)))');
//               Produtos.ParamByName('pDI').AsString := ProcessosDOCNumero_Declaracao.Value;
//               Produtos.Open;
//            End;
//            
//            If PageControl1.ActivePageIndex = 2 then begin
//               ProcessosTexto.SQL.Clear;
//               ProcessosTexto.SQL.Add('SELECT *');
//               ProcessosTexto.SQL.Add('FROM   ProcessosTexto');
//               ProcessosTexto.SQL.Add('WHERE  Processo = :pProcesso');
//               ProcessosTexto.ParamByName('pProcesso').AsString := ProcessosDOCProcesso.AsString;
//               ProcessosTexto.Open;
//            End;
//
//            // Verifica o vencimento do contrato com os clientes.
//            Configuracao.Open;
//            lVencimentoContrato.Visible := false;
//            mDiferenca := StrtoInt(DifDias(Date, ClientesVencimento_Contrato.AsDateTime));
//            If (Trim(cCliente.Text) <> '') and (Trim(RemoveCaracter('/', '', ClientesVencimento_Contrato.AsString)) <> '') then begin
//               If (mDiferenca <= ConfiguracaoAviso_VencimentoContrato.AsInteger) and (mDiferenca > 0) then begin
//                  lVencimentoContrato.Visible := true;
//                  lVencimentoContrato.Caption := 'Contrato com o cliente esta vencendo em ' + PoeZero(2, mDiferenca)+' dia(s).';
//               End;
//               If (mDiferenca <= ConfiguracaoAviso_VencimentoContrato.AsInteger) and (mDiferenca = 0) then begin
//                  lVencimentoContrato.Visible := true;
//                  lVencimentoContrato.Caption := 'Contrato com o cliente esta vencendo hoje.';
//               End;
//               If (mDiferenca < 0) then begin
//                  mDiferenca := mDiferenca * -1;
//                  lVencimentoContrato.Visible := true;
//                  lVencimentoContrato.Caption := 'Contrato com o cliente esta vencido à ' + PoeZero(2, mDiferenca)+' dia(s).';
//               End;
//            End;
//
//            ProcessosDOCDoc.SQL.Clear;
//            ProcessosDOCDoc.SQL.Add('SELECT * FROM ProcessosDocumentosDocs WHERE Processo = :pProcesso');
//            ProcessosDOCDoc.ParamByName('pProcesso').AsString := ProcessosDOCProcesso.AsString;
//            ProcessosDOCDoc.Open;
//
//            cListaDoc.Items.Clear;
//            for i := 1 to ProcessosDOCDoc.RecordCount do begin
//                cListaDoc.Items.Add(ProcessosDOCDocDocumento.AsString);
//                ProcessosDOCDoc.Next;
//            end;
//       End;
end;

procedure TfComexProcessoImp.cProcessoExit(Sender: TObject);
begin
//       Screen.Cursor := crSQLWait;
//       With Dados do Begin
//            If (ProcessosDOC.State = dsInsert) or (ProcessosDOC.State = dsEdit) then
//                ProcessosDOCProcesso.Value := Trim(ProcessosDOCProcesso.Value);
//
//            If ProcessosDOCAd_Valorem.AsCurrency > 0 then
//               cAdValorem.Value := (ProcessosDOCAd_Valorem.Value / ProcessosDOCTaxa_FOB.Value);
//       End;
//       TotalizaDespesas;
//       Screen.Cursor := crDefault;
end;

procedure TfComexProcessoImp.clClienteExit(Sender: TObject);
begin
//      With Dados do begin
//           If (ProcessosDOC.State = dsInsert) or (ProcessosDOC.State = dsEdit) then begin
//              If ProcessosDOCMargem_Lucro.AsFloat              = 0 then ProcessosDOCMargem_Lucro.Value              := ClientesMargem_Lucro.Value;
//              If ProcessosDOCMargem_LucroValor.AsFloat         = 0 then ProcessosDOCMargem_LucroValor.Value         := ClientesMargem_LucroValor.Value;
//              If ProcessosDOCDesconto_Operacional.AsFloat      = 0 then ProcessosDOCDesconto_Operacional.Value      := ClientesDesconto_Operacional.Value;
//              If ProcessosDOCDesconto_OperacionalValor.AsFloat = 0 then ProcessosDOCDesconto_OperacionalValor.Value := ClientesDesconto_OperacionalValor.Value;
//              If ProcessosDOCDesconto_Adicional.AsFloat        = 0 then ProcessosDOCDesconto_Adicional.Value        := ClientesDesconto_Adicional.Value;
//              If ProcessosDOCDesconto_AdicionalValor.AsFloat   = 0 then ProcessosDOCDesconto_AdicionalValor.Value   := ClientesDesconto_AdicionalValor.Value;
//              If ProcessosDOCCondicao_Pagamento.AsInteger      = 0 then ProcessosDOCCondicao_Pagamento.Value        := ClientesCondicao_Pagamento.Value;
//           End;
//           If (ProcessosDOC.State = dsInsert) then begin
//              //ProcessosDOCFator_FaturamentoValor.Value := ProcessosDOCFator_FaturamentoValor.Value * ProcessosDOCFOB.Value;
//           End;
//      End;
end;

procedure TfComexProcessoImp.cProcesso_AberturaChange(Sender: TObject);
begin
//      cDataAbertura.Color := clWindow;
end;

procedure TfComexProcessoImp.cNumero_DeclaracaoChange(Sender: TObject);
begin
//      bAdicoes.Enabled := (Dados.ProcessosDOCNumero_Declaracao.Value <> '') or (Dados.ProcessosDOCCourrier.AsBoolean = true) ;
//      CDI.Color := clWindow;
end;

procedure TfComexProcessoImp.cVolumesChange(Sender: TObject);
begin
//     cVolumes.Color := clWindow;
end;

procedure TfComexProcessoImp.cListaDOCDblClick(Sender: TObject);
begin
//      ShellExecute(Handle, 'Open', PChar(cListaDoc.Items[cListaDoc.ItemIndex]), '', '', SW_ShowNormal);
end;


end.
