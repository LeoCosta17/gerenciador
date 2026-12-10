unit dmConexao;

{$mode ObjFPC}{$H+}

interface

uses
      Classes, SysUtils, SQLite3Conn, SQLDB;

type

			{ TDataModuleConexao }

      TDataModuleConexao = class(TDataModule)
						SQLite3Connection1: TSQLite3Connection;
						SQLTransaction1: TSQLTransaction;
						procedure DataModuleCreate(Sender: TObject);
      private
        procedure CriarTabelas;

      public

      end;

var
      DataModuleConexao: TDataModuleConexao;

implementation

{$R *.lfm}

procedure TDataModuleConexao.DataModuleCreate(Sender: TObject);
begin
  CriarTabelas;
end;

procedure TDataModuleConexao.CriarTabelas;
begin
  if not SQLTransaction1.Active then
    SQLTransaction1.StartTransaction;

  try
  SQLite3Connection1.ExecuteDirect(
		    'CREATE TABLE IF NOT EXISTS CLIENTES (' +
		    '  ID INTEGER PRIMARY KEY AUTOINCREMENT,' +
		    '  NOME VARCHAR(100) NOT NULL,' +
		    '  TELEFONE VARCHAR(20) DEFAULT NULL,' +
		    '  CELULAR VARCHAR(20) DEFAULT NULL,' +
		    '  ENDERECO VARCHAR(255) DEFAULT NULL' +
		    ');'
  );

    SQLTransaction1.Commit;
	except
    on E: Exception do
    begin
      SQLTransaction1.Rollback;
      raise Exception.Create('Erro ao criar tabelas: ' + E.Message);
		end;
	end;
end;

end.

