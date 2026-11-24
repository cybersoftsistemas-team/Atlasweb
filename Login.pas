unit Login;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, uniGUITypes, uniGUIAbstractClasses, uniGUIClasses, uniGUIRegClasses, uniGUIForm, uniGUIBaseClasses,
  uniBitBtn, Vcl.Imaging.jpeg, uniImage, uniPanel, uniEdit, uniComboBox, uniDBLookupComboBox, Vcl.Imaging.pngimage, Data.DB, uniLabel, uniDBGrid, uniMultiItem, uniDBComboBox,
  uniButton, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, FireDAC.Phys.Intf, FireDAC.DApt.Intf, uniMemo, uniSweetAlert, uniHTMLFrame, System.MaskUtils;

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
    lNomeComp: TUniLabel;
    procedure bEntrarClick(Sender: TObject);
    procedure UniLoginFormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

function TelaLogin: TTelaLogin;

implementation

{$R *.dfm}

uses
  uniGUIVars, MainModule, Main, Funcoes;

function TelaLogin: TTelaLogin;
begin
//     keybd_event(VK_F11, 0, 0, 0);
//     keybd_event(VK_F11, 0, KEYEVENTF_KEYUP, 0);
     Result := TTelaLogin(UniMainModule.GetFormInstance(TTelaLogin));
end;

procedure TTelaLogin.bEntrarClick(Sender: TObject);
var
  tTmp: TFDQuery;
  vFoto, vLogo: string;
begin
     if (Trim(cLogUser.Text) = '') or (cLogSenha.Text = '') then begin
        UniSession.AddJS('Ext.Msg.alert("Aviso", "Informe o usuário e a senha!");');
        Exit;
     end;
     bEntrar.Enabled := False;
     try
         try
            // Validando o login do usuário.
            with Clientes do begin
                 Close;
                 SQL.Clear;
                 SQL.Add('select *');
                 SQL.Add('from Clientes');
                 SQL.Add('where Email = :pEmail');
                 SQL.Add('and Senha collate Latin1_General_CS_AS = :pSenha');
                 SQL.Add('and Ativa = 1');
                 SQL.Add('and Inadimplente = 0');
                 SQL.Add('and isnull(Banco, '''') <> '''' ');
                 ParamByName('pEmail').AsString := Trim(cLogUser.Text);
                 ParamByName('pSenha').AsString := cLogSenha.Text;
                 //SQL.SaveToFile('c:\temp\Clientes_WEB.sql');
                 Open;

                 if IsEmpty then begin
                    UniSession.AddJS('Ext.Msg.alert("Aviso", "Usuário ou senha inválidos!");');
                    Exit;
                 end;

                 with UniMainModule do begin
                      with Conecta do begin
                           Connected := false;
                           Params.Clear;
                           Params.Values['DriverID']   := 'MSSQL';
                           Params.Values['DriverName'] := 'MSSQL';
                           Params.Values['Port']       := '1433';
                           if NomeComputador = 'OMINIHOST' then begin
                              Params.Values['Server'] := Clientes.FieldByName('Server').AsString;
                           end else begin
                              Params.Values['Server'] := Clientes.FieldByName('Server_Prog').AsString;
                           end;
                           Params.Values['Database']     := Clientes.FieldByName('Banco').AsString;
                           Params.Values['User_Name']    := 'sa';
                           Params.Values['Password']     := 'cybersoft@123';
                           Params.Values['ODBCAdvanced'] := 'Encrypt=yes;TrustServerCertificate=yes';

                           LoginPrompt := false;
                           Connected   := true;
                      end;

                      // Pegando a foto do usuario no cadastro de usuarios.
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
                              //SQL.SaveToFile('c:\temp\Usuarios_temp.sql');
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
                 end;

                 ModalResult := mrOK;
                 with MainForm do begin
                      lUser.Caption    := cLogUser.Text;
                      lEmpresa.Caption := FormatMaskText('##.###.###/####-##;0', Clientes.FieldByName('Empresa_CNPJ').AsString) + ' - ' + Clientes.FieldByName('Empresa').AsString;
                      if FileExists(UniMainModule.mLogoAtlas) then begin
                         iLogoAtlas.Picture.LoadFromFile(UniMainModule.mLogoAtlas);
                      end;
                      if FileExists(UniMainModule.mLogoCyber) then begin
                         iLogoCyber.Picture.LoadFromFile(UniMainModule.mLogoCyber);
                      end;
                      if FileExists(vFoto) then begin
                         iFoto.Picture.LoadFromFile(vFoto);
                      end;
                      if FileExists(vLogo) then begin
                         iLogoEmpresa.Picture.LoadFromFile(vLogo);
                      end;
                 end;
            end;
         except on E: Exception do
             begin
                 UniMainModule.Conecta.Connected := False;
                 UniSession.AddJS('Ext.Msg.alert("Aviso", "Não foi possível concluir o login. Verifique a conexão ou contate o suporte.");');
             end;
         end;
     finally
        bEntrar.Enabled := True;
     end;
end;

procedure TTelaLogin.UniLoginFormShow(Sender: TObject);
begin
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
     (*
     UniHTMLFrame1.HTML.Clear;
     UniHTMLFrame1.HTML.Add(
       '<!DOCTYPE html>' +
       '<html>' +
       '<head>' +
       '<style>' +

       'html,body {' +
       ' margin:0;' +
       ' width:100%;' +
       ' height:100%;' +
       ' overflow:hidden;' +
       ' background:#001020;' +
       '}' +

       '.fundo {' +
       ' position:absolute;' +
       ' inset:0;' +
       ' background:url("files/images/Conexões Globais em Azul Neon.png") center/cover no-repeat;' +
       '}' +

       '.efeitos {' +
       ' position:absolute;' +
       ' inset:0;' +
       ' width:100%;' +
       ' height:100%;' +
       ' pointer-events:none;' +
       '}' +

       '</style>' +
       '</head>' +
       '<body>' +

       '<div class="fundo"></div>' +

       '<svg class="efeitos" viewBox="0 0 1920 1080" preserveAspectRatio="none">' +

       '<defs>' +
       ' <filter id="brilho" x="-100%" y="-100%" width="300%" height="300%">' +
       '  <feGaussianBlur stdDeviation="7"/>' +
       ' </filter>' +

       ' <path id="rota1" d="M-100 780 C350 450 650 980 1050 650 S1650 400 2020 600"/>' +
       ' <path id="rota2" d="M-100 880 C450 600 700 1050 1150 750 S1700 520 2020 720"/>' +
       ' <path id="rota3" d="M-100 650 C400 300 800 850 1250 480 S1700 250 2020 420"/>' +
       '</defs>' +

       '<use href="#rota1" fill="none" stroke="#00BFFF" stroke-width="1" opacity="0.18"/>' +
       '<use href="#rota2" fill="none" stroke="#00BFFF" stroke-width="1" opacity="0.15"/>' +
       '<use href="#rota3" fill="none" stroke="#00BFFF" stroke-width="1" opacity="0.12"/>' +

       '<circle r="30" fill="#00BFFF" opacity="0.6" filter="url(#brilho)">' +
       ' <animateMotion dur="7s" repeatCount="indefinite">' +
       '  <mpath href="#rota1"/>' +
       ' </animateMotion>' +
       '</circle>' +

       '<circle r="5" fill="#B0FFFF">' +
       ' <animateMotion dur="7s" repeatCount="indefinite">' +
       '  <mpath href="#rota1"/>' +
       ' </animateMotion>' +
       '</circle>' +

       '<circle r="25" fill="#008CFF" opacity="0.5" filter="url(#brilho)">' +
       ' <animateMotion dur="10s" repeatCount="indefinite">' +
       '  <mpath href="#rota2"/>' +
       ' </animateMotion>' +
       '</circle>' +

       '<circle r="4" fill="#80EFFF">' +
       ' <animateMotion dur="10s" repeatCount="indefinite">' +
       '  <mpath href="#rota2"/>' +
       ' </animateMotion>' +
       '</circle>' +

       '<circle r="20" fill="#00FFFF" opacity="0.5" filter="url(#brilho)">' +
       ' <animateMotion dur="13s" repeatCount="indefinite">' +
       '  <mpath href="#rota3"/>' +
       ' </animateMotion>' +
       '</circle>' +

       '<circle r="3" fill="#FFFFFF">' +
       ' <animateMotion dur="13s" repeatCount="indefinite">' +
       '  <mpath href="#rota3"/>' +
       ' </animateMotion>' +
       '</circle>' +

       '</svg>' +
       '</body>' +
       '</html>'
     );
     *)


     pLogin.Left := (TelaLogin.Width - pLogin.Width) div 2;
     pLogin.Top  := (TelaLogin.Height- pLogin.Height) div 2;

     if FileExists(uniMainModule.mLogoAtlas) then begin
        iLogoAtlas.Picture.LoadFromFile(uniMainModule.mLogoAtlas);
     end;

     lNomeComp.Text :=  NomeComputador.ToUpper;

     //-----------------------------[ REMOVER APÓS TESTES ]--------------------------------\\
     cLogUser.text  := '';
     cLogSenha.Text := '';
     if (NomeComputador = 'PROGRAMACAO1') or (NomeComputador = 'NOTE-DED') or (NomeComputador = 'DED-CASA') or (NomeComputador = 'OMINIHOST') then begin
        cLogUser.text  := 'administrador@cybersoftsistemas.com.br';
        cLogSenha.Text := 'Cybersoft@123';
     end;
end;

initialization
  RegisterAppFormClass(TTelaLogin);

end.
