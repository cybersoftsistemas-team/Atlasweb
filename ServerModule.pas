unit ServerModule;

interface

uses
  Classes, SysUtils, uniGUIServer, uniGUITypes, ShellApi, Dialogs, uniSweetAlert;

type
  TUniServerModule = class(TUniGUIServerModule)
    procedure UniGUIServerModuleBeforeInit(Sender: TObject);
  private
    { Private declarations }
  protected
    procedure FirstInit; override;
  public
    { Public declarations }
  end;

  function UniServerModule: TUniServerModule;

implementation

{$R *.dfm}

uses
  UniGUIVars, Funcoes;

function UniServerModule: TUniServerModule;
begin
  Result:=TUniServerModule(UniGUIServerInstance);
end;

procedure TUniServerModule.FirstInit;
begin
    InitServerModule(Self);
end;

procedure TUniServerModule.UniGUIServerModuleBeforeInit(Sender: TObject);
begin
     UniPackagesRoot := ExtractFilePath(ParamStr(0)) + 'files\';
end;

initialization
  RegisterServerModuleClass(TUniServerModule);


end.
