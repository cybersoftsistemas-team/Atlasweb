unit ServerModule;

interface

uses
  Classes, SysUtils, uniGUIServer, uniGUITypes, ShellApi, Dialogs, uniSweetAlert;

type
  TUniServerModule = class(TUniGUIServerModule)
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

initialization
  RegisterServerModuleClass(TUniServerModule);


end.
