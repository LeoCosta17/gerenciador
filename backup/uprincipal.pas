unit uPrincipal;

{$mode objfpc}{$H+}

interface

uses
      Classes, SysUtils, SQLite3Conn, SQLDB, DB, Forms, Controls, Graphics,
			Dialogs, Menus, uCadastroCliente;

type

			{ TForm1 }

      TForm1 = class(TForm)
						MainMenu1: TMainMenu;
						MenuItem1: TMenuItem;
						MenuItem2: TMenuItem;
						MenuItem3: TMenuItem;
						MenuItem4: TMenuItem;
						MenuItem5: TMenuItem;
						MenuItem6: TMenuItem;
						SQLite3Connection1: TSQLite3Connection;
						SQLTransaction1: TSQLTransaction;
						procedure MenuItem5Click(Sender: TObject);
      private

      public

      end;

var
      Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }


procedure TForm1.MenuItem5Click(Sender: TObject);
var
  FCadCliente:uCadastroCliente.TForm2;
begin
  FCadCliente:= TForm2.Create(Application);
  try
    FCadCliente.ShowModal;
	finally
    FCadCliente.Free;
	end;
end;

end.

