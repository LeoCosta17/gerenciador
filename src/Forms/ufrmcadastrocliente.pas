unit uFrmCadastroCliente;

{$mode ObjFPC}{$H+}

interface

uses
      Classes, SysUtils, SQLDB, Forms, Controls, Graphics, Dialogs, StdCtrls,
			MaskEdit, uCliente,dmConexao;

type

			{ TfrmCadastroCliente }

      TfrmCadastroCliente = class(TForm)
						btnCancelar: TButton;
						Button2: TButton;
						edtEndereco: TEdit;
						edtNome: TEdit;
						Label1: TLabel;
						Label2: TLabel;
						Label3: TLabel;
						Label4: TLabel;
						edtTelefone: TMaskEdit;
						edtCelular: TMaskEdit;
						SQLQuery1: TSQLQuery;
						procedure btnCancelarClick(Sender: TObject);
						procedure Button2Click(Sender: TObject);
      private
        procedure CadastrarCliente(ACliente: TCliente);
      public

      end;

var
      frmCadastroCliente: TfrmCadastroCliente;

implementation

{$R *.lfm}

{ TfrmCadastroCliente }

procedure TfrmCadastroCliente.btnCancelarClick(Sender: TObject);
begin
  ModalResult:=mrCancel;
end;

procedure TfrmCadastroCliente.Button2Click(Sender: TObject);
var
  Cliente: TCliente;
begin
  Cliente:=TCliente.Create;
  try
    try
	    Cliente.Nome:=Trim(edtNome.Text);
	    Cliente.Telefone:=Trim(edtTelefone.Text);
	    Cliente.Celular:=Trim(edtCelular.Text);
	    Cliente.Endereco:=Trim(edtEndereco.Text);
      Cliente.Validar;
      CadastrarCliente(Cliente);
      ShowMessage('Cliente cadastrado com sucesso!');
      ModalResult := mrOk; // Fecha o formulário indicando sucesso
    except
      on E: Exception do
        ShowMessage('Erro ao cadastrar novo cliente: '+ E.Message);
    end;
	finally
    Cliente.Free;
	end;
end;

procedure TfrmCadastroCliente.CadastrarCliente(ACliente: TCliente);
begin
  if not DataModuleConexao.SQLTransaction1.Active then
    DataModuleConexao.SQLTransaction1.StartTransaction;
  try
    SQLQuery1.SQL.Text:='INSERT INTO CLIENTES(NOME, TELEFONE, CELULAR, ENDERECO)'+
		' VALUES(:nome, :telefone, :celular, :endereco)';

    SQLQuery1.ParamByName('nome').AsString:=ACliente.Nome;
    SQLQuery1.ParamByName('telefone').AsString:=ACliente.Telefone;
    SQLQuery1.ParamByName('celular').AsString:=ACliente.Celular;
	  SQLQuery1.ParamByName('endereco').AsString:=ACliente.Endereco;

    SQLQuery1.ExecSQL;
    DataModuleConexao.SQLTransaction1.Commit;
  except
    DataModuleConexao.SQLTransaction1.Rollback;
    raise;
	end;
end;

end.

