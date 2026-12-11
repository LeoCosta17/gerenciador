unit dmConexao;

{$mode ObjFPC}{$H+}

interface

uses
      Classes, SysUtils, SQLite3Conn, SQLDB, sqlite3dyn;

type

			{ TDataModuleConexao }

      TDataModuleConexao = class(TDataModule)
						SQLite3Connection1: TSQLite3Connection;
						SQLTransaction1: TSQLTransaction;
						procedure DataModuleCreate(Sender: TObject);
      private
        procedure ConfigurarConexao;
        procedure CriarTabelas;

      public

      end;

var
      DataModuleConexao: TDataModuleConexao;

implementation

{$R *.lfm}

procedure TDataModuleConexao.DataModuleCreate(Sender: TObject);
begin
  ConfigurarConexao;
  CriarTabelas;
end;

procedure TDataModuleConexao.ConfigurarConexao;
var
  CaminhoPadrao: string;
begin
  if SQLite3Connection1.Connected then
    Exit;

  CaminhoPadrao := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) +
    'database' + DirectorySeparator + 'gerenciador.db';

  if FileExists(CaminhoPadrao) or (Trim(SQLite3Connection1.DatabaseName) = '') then
    SQLite3Connection1.DatabaseName := CaminhoPadrao;

  SQLite3Connection1.Params.Values['foreign_keys'] := 'ON';
  SQLite3Connection1.Connected := True;

  if Assigned(SQLite3Connection1.Handle) then
  begin
    sqlite3_busy_timeout(psqlite3(SQLite3Connection1.Handle), 5000);
    sqlite3_exec(psqlite3(SQLite3Connection1.Handle), 'PRAGMA journal_mode=WAL;', nil, nil, nil);
  end;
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

