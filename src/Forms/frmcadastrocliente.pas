unit frmCadastroCliente;

{$mode ObjFPC}{$H+}

interface

uses
      Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

			{ TFormCadastroCliente }

      TFormCadastroCliente = class(TForm)
						btnCancelar: TButton;
						Button2: TButton;
						edtEndereco: TEdit;
						edtCelular: TEdit;
						edtNome: TEdit;
						edtTelefone: TEdit;
						Label1: TLabel;
						Label2: TLabel;
						Label3: TLabel;
						Label4: TLabel;
						procedure btnCancelarClick(Sender: TObject);
      private

      public

      end;

var
      FormCadastroCliente: TFormCadastroCliente;

implementation

{$R *.lfm}

{ TFormCadastroCliente }

procedure TFormCadastroCliente.btnCancelarClick(Sender: TObject);
begin
  ModalResult:=mrCancel;
end;

end.

