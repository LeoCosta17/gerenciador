unit frmPrincipal;

{$mode objfpc}{$H+}

interface

uses
      Classes, SysUtils, SQLite3Conn, SQLDB, DB, Forms, Controls, Graphics,
			Dialogs, Menus, frmCadastroCliente, frmBuscaCliente;

type

			{ TFormPrincipal }

      TFormPrincipal = class(TForm)
						MainMenu1: TMainMenu;
						MenuItem1: TMenuItem;
						MenuItem2: TMenuItem;
						MenuItem3: TMenuItem;
						MenuItem4: TMenuItem;
						MenuItem5: TMenuItem;
						MenuItem6: TMenuItem;
						procedure MenuItem5Click(Sender: TObject);
						procedure MenuItem6Click(Sender: TObject);
      private

      public

      end;

var
      FormPrincipal: TFormPrincipal;

implementation

{$R *.lfm}

{ TFormPrincipal }


procedure TFormPrincipal.MenuItem5Click(Sender: TObject);
var
  FCadCliente:TFormCadastroCliente;
begin
  FCadCliente:= TFormCadastroCliente.Create(Application);
  try
    FCadCliente.ShowModal;
	finally
    FCadCliente.Free;
	end;
end;

procedure TFormPrincipal.MenuItem6Click(Sender: TObject);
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

