unit Login;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, uniGUITypes, uniGUIAbstractClasses, uniGUIClasses, uniGUIRegClasses, uniGUIForm, uniGUIBaseClasses,
  uniBitBtn, Vcl.Imaging.jpeg, uniImage, uniPanel, uniEdit, uniComboBox, uniDBLookupComboBox, Vcl.Imaging.pngimage, Data.DB, uniLabel, uniDBGrid, uniMultiItem, uniDBComboBox,
  uniButton, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, FireDAC.Phys.Intf, FireDAC.DApt.Intf, uniMemo, uniSweetAlert, uniHTMLFrame, System.MaskUtils, AtlasSeguranca;

type
  TTelaLogin = class(TUniLoginForm)
    UniContainerPanel1: TUniContainerPanel;
    pLogin: TUniContainerPanel;
    iLogoAtlas: TUniImage;
    UniHTMLFrame1: TUniHTMLFrame;
    Clientes: TFDQuery;
    UniLabel1: TUniLabel;
    cLogUser: TUniEdit;
    cLogSenha: TUniEdit;
    bEntrar: TUniBitBtn;
    cEmpresa: TUniComboBox;
    lNomeComp: TUniLabel;
    procedure CredenciaisAlteradas(Sender: TObject);
    procedure cLogUserExit(Sender: TObject);
    procedure bEntrarClick(Sender: TObject);
    procedure UniLoginFormShow(Sender: TObject);
    procedure UniLoginFormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    FRegistros: array of Integer;
    FEmailConsultado: string;
    procedure CarregarEmpresas;
    procedure LimparEmpresas;
  public
    { Public declarations }
  end;

function TelaLogin: TTelaLogin;

implementation

{$R *.dfm}

uses uniGUIVars, MainModule, Main, Funcoes, ServerModule;

function TelaLogin: TTelaLogin;
begin
     Result := TTelaLogin(UniMainModule.GetFormInstance(TTelaLogin));
end;

procedure TTelaLogin.LimparEmpresas;
begin
     SetLength(FRegistros, 0);
     cEmpresa.Items.Clear;
     cEmpresa.ItemIndex := -1;
     cEmpresa.Enabled   := False;
     FEmailConsultado   := '';
end;

procedure TTelaLogin.CredenciaisAlteradas(Sender: TObject);
begin
     LimparEmpresas;
end;

procedure TTelaLogin.cLogUserExit(Sender: TObject);
begin
     CarregarEmpresas;
end;

procedure TTelaLogin.CarregarEmpresas;
var
   Q: TFDQuery;
   I: Integer;
   Email: string;
begin
     Email := Trim(cLogUser.Text);
     LimparEmpresas;
     if Email = '' then Exit;
     Q := TFDQuery.Create(nil);
     try
        try
           Q.Connection := UniMainModule.AtlasConect;
           Q.sql.clear;
           Q.sql.add('select Registro');
           Q.sql.add('      ,Empresa');
           Q.sql.add('      ,Empresa_CNPJ');
           Q.sql.add('from Clientes ');
           Q.sql.add('where Email = :pEmail');
           Q.sql.add('and Ativa = 1');
           Q.sql.add('and Inadimplente = 0 ');
           Q.sql.add('order by Empresa, Empresa_CNPJ, Registro');
           Q.parambyname('pEmail').AsString := Email;
           //Q.sql.SaveToFile('c:\temp\Login_Empresas.sql');
           Q.open;
           while not Q.Eof do begin
                 I := Length(FRegistros);
                 SetLength(FRegistros, I + 1);
                 FRegistros[I] := Q.FieldByName('Registro').AsInteger;
                 cEmpresa.Items.Add(Q.FieldByName('Empresa').AsString + ' - ' + FormatMaskText('##.###.###/####-##;0', Q.FieldByName('Empresa_CNPJ').AsString));
                 Q.Next;
           end;

           FEmailConsultado := Email;
           if Length(FRegistros) = 1 then begin
              cEmpresa.ItemIndex := 0;
              cEmpresa.Enabled   := False;
           end else begin
              cEmpresa.ItemIndex := -1;
              cEmpresa.Enabled   := Length(FRegistros) > 1;
           end;
        except
           on E: Exception do begin
              LimparEmpresas;
              UniSession.Log('ATLAS - FALHA CONSULTA EMPRESAS: '+E.ClassName);
              UniSession.AddJS('Ext.Msg.alert("Aviso", "Não foi possível consultar as empresas.");');
           end;
        end;
     finally
        Q.Free;
     end;
end;

procedure TTelaLogin.bEntrarClick(Sender: TObject);
var
   tTmp : TFDQuery;
   vFoto, vLogo : String;
   mLoginSQL : String;
   mSenhaSQL : String;
   mRegistro: Integer;
begin
     if (Trim(cLogUser.Text) = '') or
        (cLogSenha.Text = '') then begin
        UniSession.AddJS('Ext.Msg.alert("Aviso", "Informe o usuário e a senha!");');
        Exit;
     end;

     CarregarEmpresas;
     if (cEmpresa.ItemIndex < 0) or (cEmpresa.ItemIndex >= Length(FRegistros)) then begin
        UniSession.AddJS('Ext.Msg.alert("Aviso", "Selecione a empresa.");');
        Exit;
     end;
     bEntrar.Enabled := False;
     try
        try
           with Clientes do begin
                Close;
                SQL.Clear;
                SQL.Add('select *');
                SQL.Add('from Clientes');
                SQL.Add('where Email = :pEmail');
                SQL.Add('and Senha collate Latin1_General_CS_AS = :pSenha');
                SQL.Add('and Ativa = 1');
                SQL.Add('and Inadimplente = 0');
                SQL.Add('and isnull(Banco, '''') <> ''''');
                SQL.Add('and isnull(SQL_Usuario, '''') <> ''''');
                SQL.Add('and SQL_Senha is not null');
                mRegistro := FRegistros[cEmpresa.ItemIndex];
                SQL.Add('and Registro = :pRegistro');
                ParamByName('pRegistro').AsInteger := mRegistro;
                ParamByName('pEmail').AsString := Trim(cLogUser.Text);
                ParamByName('pSenha').AsString := cLogSenha.Text;
                Open;
                if IsEmpty then begin
                   UniSession.AddJS('Ext.Msg.alert("Aviso", "Usuário ou senha inválidos!");');
                   Exit;
                end;

                // Recuperar as credenciais SQL do cliente.
                mLoginSQL := Trim(FieldByName('SQL_Usuario').AsString);
                if SameText(mLoginSQL,'sa') then raise Exception.Create('Usuario SQL administrativo nao permitido.');
                mSenhaSQL := DescriptografarSenha(FieldByName('SQL_Senha').AsBytes);
                if (mLoginSQL = '') or (mSenhaSQL = '') then raise Exception.Create('Credenciais SQL nao configuradas.');

                with UniMainModule do begin
                     with Conecta do begin
                          Connected := False;
                          Params.Clear;
                          Params.Values['DriverID']   := 'MSSQL';
                          Params.Values['DriverName'] := 'MSSQL';
                          Params.Values['Port']       := '1433';
                          if NomeComputador = 'OMINIHOST' then
                             Params.Values['Server'] := Clientes.FieldByName('Server').AsString
                          else
                             Params.Values['Server'] := Clientes.FieldByName('Server_Prog').AsString;

                          Params.Values['Database']     := Clientes.FieldByName('Banco').AsString;
                          Params.Values['User_Name']    := mLoginSQL;
                          Params.Values['Password']     := mSenhaSQL;
//                          Params.Values['ODBCAdvanced'] := 'Encrypt=yes;TrustServerCertificate=no';
                          Params.Values['ODBCAdvanced'] := 'Encrypt=yes;TrustServerCertificate=yes';
                          LoginPrompt := False;
                          Connected   := True;
                     end;

                     // Validar o usuario no banco operacional.
                     tTmp := TFDQuery.Create(nil);
                     try
                        with tTmp do begin
                             Connection := Conecta;
                             SQL.Clear;
                             SQL.Add('select u.Foto');
                             SQL.Add('      ,e.Logo');
                             SQL.Add('      ,u.Matricula');
                             SQL.Add('      ,u.Idioma');
                             SQL.Add('from Usuarios u');
                             SQL.Add('inner join Empresas e on e.CNPJ = u.Empresa');
                             SQL.Add('where u.Email = :pEmail');
                             SQL.Add('and u.Empresa = :pEmp');
                             SQL.Add('and u.Chave = :pPass');
                             ParamByName('pEmail').AsString := Clientes.FieldByName('Email').AsString;
                             ParamByName('pEmp').AsString   := Clientes.FieldByName('Empresa_CNPJ').AsString;
                             ParamByName('pPass').AsString  := Clientes.FieldByName('Senha').AsString;
                             Open;
                             if IsEmpty then begin
                                UniSession.AddJS('Ext.Msg.alert("Aviso", "Usuário não autorizado para esta empresa!");');
                                Conecta.Connected := False;
                                Exit;
                             end;

                             vFoto      := FieldByName('Foto').AsString;
                             vLogo      := FieldByName('Logo').AsString;
                             mMatricula := FieldByName('Matricula').AsString;
                             mIdioma    := FieldByName('Idioma').AsString;
                        end;
                     finally
                        tTmp.Free;
                     end;

                     mEmpresaAtiva := Clientes.FieldByName('Empresa_CNPJ').AsString;
                     mUsuarioAtivo := Trim(cLogUser.Text);
                     mNomeEmpresa  := Clientes.FieldByName('Empresa').AsString;
                     mFotoUsuario  := IncludeTrailingPathDelimiter(UniServerModule.StartPath) + 'files\images\' + ExtractFileName(vFoto);
                     mLogoEmpresa  := IncludeTrailingPathDelimiter(UniServerModule.StartPath) + 'files\images\logos\' + ExtractFileName(vLogo);
                     mPathCliente  := 'C:\AtlasDados\'+Conecta.Params.Database+'\';
                     mPathTemp     := mPathCliente+'Temporarios\'+UniSession.SessionId+'\';
                end;

                ModalResult := mrOK;
                with MainForm do begin
                     lUser.Caption    := cLogUser.Text;
                     lEmpresa.Caption := FormatMaskText('##.###.###/####-##;0', Clientes.FieldByName('Empresa_CNPJ').AsString)+ ' - '+Clientes.FieldByName('Empresa').AsString;
                     if FileExists(UniMainModule.mLogoAtlas)   then iLogoAtlas.Picture.LoadFromFile(UniMainModule.mLogoAtlas);
                     if FileExists(UniMainModule.mLogoCyber)   then iLogoCyber.Picture.LoadFromFile(UniMainModule.mLogoCyber);
                     if FileExists(UniMainModule.mFotoUsuario) then iFoto.Picture.LoadFromFile(UniMainModule.mFotoUsuario);
                     if FileExists(UniMainModule.mLogoEmpresa) then iLogoEmpresa.Picture.LoadFromFile(UniMainModule.mLogoEmpresa);
                end;
           end;
        except
           on E: Exception do begin
              UniMainModule.Conecta.Connected := False;
              UniSession.Log('ATLAS - FALHA LOGIN OPERACIONAL: '+E.ClassName);
              UniSession.AddJS('Ext.Msg.alert("Aviso", "Não foi possível concluir o login. Contate o suporte.");');
           end;
        end;
     finally
        mSenhaSQL := '';
        mLoginSQL := '';
        Clientes.Close;
        bEntrar.Enabled := True;
     end;
end;

procedure TTelaLogin.UniLoginFormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
     bEntrarclick(self);
end;

procedure TTelaLogin.UniLoginFormShow(Sender: TObject);
begin
    LimparEmpresas;
    try
       UniMainModule.AtlasConect.Connected := True;
    except
       on E: Exception do begin
          UniSession.AddJS('Ext.Msg.alert("Erro de conexão", "Não foi possível conectar ao banco de dados. Contate o suporte.");');
       end;
    end;

    UniHTMLFrame1.HTML.Add(' <!DOCTYPE html> '+
                           ' <html> '+
                           ' <body> '+
                           '    <video width="'+ IntToStr(UniHTMLFrame1.Width) +'" height="'+ IntToStr(UniHTMLFrame1.Height) +'" autoplay muted loop controlsList="nodownload">'+
                           '    <source src="files/images/Earth.mp4" type="video/mp4"> '+
                           '    </video> '+
                           ' </body> '+
                           ' </html> ');

     pLogin.Left := (TelaLogin.Width - pLogin.Width) div 2;
     pLogin.Top  := (TelaLogin.Height- pLogin.Height) div 2;

     if FileExists(uniMainModule.mLogoAtlas) then begin
        iLogoAtlas.Picture.LoadFromFile(uniMainModule.mLogoAtlas);
     end;

     lNomeComp.Text :=  NomeComputador.ToUpper;

     {$IFDEF DEBUG}
         cLogUser.text  := '';
         cLogSenha.Text := '';
         if (NomeComputador = 'PROGRAMACAO1') or (NomeComputador = 'NOTE-DED') or (NomeComputador = 'DED-CASA') or (NomeComputador = 'OMINIHOST') then begin
            cLogUser.text  := 'administrador@cybersoftsistemas.com.br';
            cLogSenha.Text := '';
         end;
     {$ENDIF}
     if Trim(cLogUser.Text) <> '' then CarregarEmpresas;
end;

initialization
  RegisterAppFormClass(TTelaLogin);




end.
