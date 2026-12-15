unit uFrmPrincipal;

{$mode objfpc}{$H+}

interface

uses
      Classes, SysUtils, SQLite3Conn, SQLDB, DB, Forms, Controls, Graphics,
			Dialogs, Menus, uFrmCadastroCliente, uFrmBuscaCliente;

type

			{ TfrmPrincipal }

      TfrmPrincipal = class(TForm)
						MainMenu1: TMainMenu;
						MenuItem1: TMenuItem;
						MenuItem2: TMenuItem;
						MenuItem5: TMenuItem;
						MenuItem6: TMenuItem;
						procedure MenuItem5Click(Sender: TObject);
						procedure MenuItem6Click(Sender: TObject);
      private

      public

      end;

var
      frmPrincipal: TfrmPrincipal;

implementation

{$R *.lfm}

{ TfrmPrincipal }


procedure TfrmPrincipal.MenuItem5Click(Sender: TObject);
var
  FCadCliente:TfrmCadastroCliente;
begin
  FCadCliente:= TfrmCadastroCliente.Create(Application);
  try
    FCadCliente.ShowModal;
	finally
    FCadCliente.Free;
	end;
end;

procedure TfrmPrincipal.MenuItem6Click(Sender: TObject);
var
  FCadBuscaCliente:TFormBuscaCliente;
begin
  FCadBuscaCliente:=TFormBuscaCliente.Create(Application);
  try
    FCadBuscaCliente.ShowModal;
	finally
    FCadBuscaCliente.Free;
	end;
end;

end.

