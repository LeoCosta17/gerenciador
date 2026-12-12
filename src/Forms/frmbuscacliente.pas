unit frmBuscaCliente;

{$mode ObjFPC}{$H+}

interface

uses
      Classes, SysUtils, SQLDB, DB, BufDataset, Forms, Controls, Graphics,
			Dialogs, ExtCtrls, DBGrids, StdCtrls, dmConexao, frmCadastroCliente;

type

			{ TFormBuscaCliente }

      TFormBuscaCliente = class(TForm)
						btnBuscar: TButton;
						btnCadastrar: TButton;
						DataSource1: TDataSource;
						edtBusca: TEdit;
						gridClientes: TDBGrid;
						Label1: TLabel;
						Panel1: TPanel;
						Panel2: TPanel;
						rdTodos: TRadioButton;
						rdNome: TRadioButton;
						rdTelefone: TRadioButton;
						rdCelular: TRadioButton;
						rdEndereco: TRadioButton;
						RadioGroup1: TRadioGroup;
						SQLQuery1: TSQLQuery;
						SQLQuery1CELULAR: TStringField;
						SQLQuery1ENDERECO: TStringField;
						SQLQuery1ID: TAutoIncField;
						SQLQuery1NOME: TStringField;
						SQLQuery1TELEFONE: TStringField;
						procedure btnBuscarClick(Sender: TObject);
      procedure btnCadastrarClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      private

      public

      end;

var
      FormBuscaCliente: TFormBuscaCliente;

implementation

{$R *.lfm}

{ TFormBuscaCliente }


procedure TFormBuscaCliente.FormShow(Sender: TObject);
begin
   if not SQLQuery1.Active then
     SQLQuery1.Open;
end;

procedure TFormBuscaCliente.btnCadastrarClick(Sender: TObject);
var
  FCadCliente:TFormCadastroCliente;
begin
  FCadCliente:=TFormCadastroCliente.Create(Application);
  try
    FCadCliente.ShowModal;
	finally
    FCadCliente.Free;
	end;
end;

procedure TFormBuscaCliente.btnBuscarClick(Sender: TObject);
var
  Query, Busca, Filtro:String;
begin
  Query:= 'SELECT ID, NOME, TELEFONE, CELULAR, ENDERECO FROM CLIENTES';

  if rdNome.Checked then
  begin
    Filtro:=' WHERE NOME LIKE :busca'
	end
  else if rdTelefone.Checked then
  begin
    Filtro:=' WHERE TELEFONE LIKE :busca';
  end
  else if rdCelular.Checked then
  begin
    Filtro:=' WHERE CELULAR LIKE :busca'
  end
  else if rdEndereco.Checked then
  begin
    Filtro:='  WHERE ENDERECO LIKE :busca'
  end
  else
  begin
    rdTodos.Checked:=True;
    edtBusca.Text:='';
    SQLQuery1.Close;
    SQLQuery1.SQL.Text:=Query;
    SQLQuery1.Open;
    Exit;
  end;

  Busca:=Trim(edtBusca.Text);
  if Busca=''then
    ShowMessage('Buscas com filtro é necessário informar valores.');

  SQLQuery1.Close;
  SQLQuery1.SQL.Text := Query + Filtro;
  SQLQuery1.ParamByName('busca').AsString := '%' + Busca + '%';
  SQLQuery1.Open;
end;

end.

