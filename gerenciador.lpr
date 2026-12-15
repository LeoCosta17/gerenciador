program gerenciador;

{$mode objfpc}{$H+}

uses
      {$IFDEF UNIX}
      cthreads,
      {$ENDIF}
      {$IFDEF HASAMIGA}
      athreads,
      {$ENDIF}
      Interfaces, // this includes the LCL widgetset
      Forms, uFrmPrincipal, uCliente, uFrmCadastroCliente, dmConexao,
uFrmBuscaCliente;

{$R *.res}

begin
      RequireDerivedFormResource:=True;
			Application.Scaled:=True;
      {$PUSH}{$WARN 5044 OFF}
      Application.MainFormOnTaskbar:=True;
      {$POP}
      Application.Initialize;
			Application.CreateForm(TDataModuleConexao, DataModuleConexao);
			Application.CreateForm(TfrmPrincipal, frmPrincipal);
      Application.Run;
end.

