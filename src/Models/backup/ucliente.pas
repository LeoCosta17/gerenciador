unit uCliente;

{$mode ObjFPC}{$H+}

interface

uses
      Classes, SysUtils;

type
  TCliente = class
  private
    FId:SmallInt;
    FNome:string;
    FTelefone:string;
    FCelular:string;
    FEndereco:string;
  public
    procedure Validar;
    property Id: SmallInt read FId write FId;
    property Nome: string read FNome write FNome;
    property Telefone: string read FTelefone write FTelefone;
    property Celular: string read FCelular write FCelular;
    property Endereco: string read FEndereco write FEndereco;
  end;

implementation
    procedure TCliente.Validar();
    begin
      if Trim(FNome)=''then
        raise Exception.Create('Nome do cliente é obrigatório.');
      if (Trim(FTelefone)='') and (Trim(FCelular)='') then
        raise Exception.Create('Necessário informar um contato do cliente (Telefone ou Celular).');
		end;

end.

