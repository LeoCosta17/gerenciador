unit frmBuscaCliente;

{$mode ObjFPC}{$H+}

interface

uses
      Classes, SysUtils, SQLDB, DB, BufDataset, Forms, Controls, Graphics,
			Dialogs, ExtCtrls, DBGrids, StdCtrls, dmConexao, frmCadastroCliente;

type

			{ TFormBuscaCliente }

      TFormBuscaCliente = class(TForm)
						Button1: TButton;
						Button2: TButton;
						DataSource1: TDataSource;
						edtBusca: TEdit;
						gridClientes: TDBGrid;
						Label1: TLabel;
						Panel1: TPanel;
						Panel2: TPanel;
						RadioButton1: TRadioButton;
						RadioButton2: TRadioButton;
						RadioButton3: TRadioButton;
						RadioButton4: TRadioButton;
						RadioGroup1: TRadioGroup;
						SQLQuery1: TSQLQuery;
						SQLQuery1CELULAR: TStringField;
						SQLQuery1ENDERECO: TStringField;
						SQLQuery1ID: TAutoIncField;
						SQLQuery1NOME: TStringField;
						SQLQuery1TELEFONE: TStringField;
						procedure Button2Click(Sender: TObject);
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

procedure TFormBuscaCliente.Button2Click(Sender: TObject);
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

end.

