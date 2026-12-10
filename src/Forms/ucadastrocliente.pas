unit uCadastroCliente;

{$mode ObjFPC}{$H+}

interface

uses
      Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

			{ TForm2 }

      TForm2 = class(TForm)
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
      Form2: TForm2;

implementation

{$R *.lfm}

{ TForm2 }

procedure TForm2.btnCancelarClick(Sender: TObject);
begin
  ModalResult:=mrCancel;
end;

end.

