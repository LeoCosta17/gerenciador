unit frmBuscaCliente;

{$mode ObjFPC}{$H+}

interface

uses
      Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls;

type

			{ TFormBuscaCliente }

      TFormBuscaCliente = class(TForm)
						Button1: TButton;
						Button2: TButton;
						edtBusca: TEdit;
						Label1: TLabel;
						Panel1: TPanel;
						Panel2: TPanel;
						RadioButton1: TRadioButton;
						RadioButton2: TRadioButton;
						RadioButton3: TRadioButton;
						RadioButton4: TRadioButton;
						RadioGroup1: TRadioGroup;
      private

      public

      end;

var
      FormBuscaCliente: TFormBuscaCliente;

implementation

{$R *.lfm}

end.

