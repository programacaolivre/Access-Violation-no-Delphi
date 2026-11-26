unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TFrmPrincipal = class(TForm)
    PnlTopo: TPanel;
    LblTitulo: TLabel;
    ChkSimularErro: TCheckBox;
    BtnCausa1ObjetoNil: TButton;
    BtnCausa2FormNaoCriado: TButton;
    BtnCausa3PonteiroInvalido: TButton;
    BtnExemploFuncaoObjeto: TButton;
    MemoLog: TMemo;
    procedure BtnCausa1ObjetoNilClick(Sender: TObject);
    procedure BtnCausa2FormNaoCriadoClick(Sender: TObject);
    procedure BtnCausa3PonteiroInvalidoClick(Sender: TObject);
    procedure BtnExemploFuncaoObjetoClick(Sender: TObject);
  private
    procedure RegistrarLog(const AMensagem: string);
    function GerarListaDeLogs: TStringList;
  public
  end;

var
  FrmPrincipal: TFrmPrincipal;

implementation

{$R *.dfm}

procedure TFrmPrincipal.RegistrarLog(const AMensagem: string);
begin
  MemoLog.Lines.Add(FormatDateTime('hh:nn:ss', Now) + ' - ' + AMensagem);
end;

function TFrmPrincipal.GerarListaDeLogs: TStringList;
begin
  // Cria o objeto na memoria e devolve para quem chamou a funcao
  Result := TStringList.Create;
  Result.Add('Log 1: Sistema iniciado com sucesso');
  Result.Add('Log 2: Conexao validada');
end;

procedure TFrmPrincipal.BtnCausa1ObjetoNilClick(Sender: TObject);
var
  LLista: TStringList;
  LCarregarDados: Boolean;
begin
  // REGRA DE OURO: Variaveis locais de objeto nao nascem nil por padrao
  // (podem carregar lixo da stack). Sempre inicialize := nil antes do try!
  LLista := nil;
  LCarregarDados := False;
  // Simula uma condicao de negocio que nao entrou no IF
  if ChkSimularErro.Checked then
  begin
    // ERRADO: O .Create ficou preso dentro de um IF, mas o codigo abaixo
    // tenta ler LLista.Count assumindo que o objeto sempre foi instanciado.
    try
      if LCarregarDados then
      begin
        LLista := TStringList.Create;
        LLista.Add('Programacao Livre');
      end;
      // BOOM! Dispara Access Violation (Read of address 00000000)
      RegistrarLog('Total: ' + IntToStr(LLista.Count));
    finally
      // Mesmo dando erro acima, o finally roda com seguranca porque LLista era nil
      FreeAndNil(LLista);
    end;
  end
  else
  begin
    // CERTO: Sempre verificar Assigned() quando a criacao depender de um IF
    try
      if LCarregarDados then
      begin
        LLista := TStringList.Create;
        LLista.Add('Programacao Livre');
      end;
      if Assigned(LLista) then
        RegistrarLog('Causa 1 OK - Total de itens: ' + IntToStr(LLista.Count))
      else
        RegistrarLog('Causa 1 OK - Lista nao precisou ser criada (Assigned = False).');
    finally
      FreeAndNil(LLista);
    end;
  end;
end;

procedure TFrmPrincipal.BtnCausa2FormNaoCriadoClick(Sender: TObject);
var
  LFrmCadastro: TForm;
begin
  LFrmCadastro := nil;
  if ChkSimularErro.Checked then
  begin
    // ERRADO: Simula acessar um formulario removido do Auto-Create forms
    // (Available Forms) sem dar .Create antes. Como vale nil, explode na hora.
    LFrmCadastro.Position := poScreenCenter;
    LFrmCadastro.ShowModal;
  end
  else
  begin
    // CERTO: Instanciar sob demanda e destruir no finally com FreeAndNil
    try
      LFrmCadastro := TForm.Create(nil);
      LFrmCadastro.Caption := 'Cadastro Instanciado com Seguranca';
      LFrmCadastro.Width := 380;
      LFrmCadastro.Height := 180;
      LFrmCadastro.Position := poScreenCenter;
      LFrmCadastro.ShowModal;
      RegistrarLog('Causa 2 OK - Formulario criado sob demanda e liberado.');
    finally
      FreeAndNil(LFrmCadastro);
    end;
  end;
end;

procedure TFrmPrincipal.BtnCausa3PonteiroInvalidoClick(Sender: TObject);
var
  LTextoVazio: string;
  LPonteiro: PChar;
  LBufferTemp: string;
begin
  if ChkSimularErro.Checked then
  begin
    // ERRADO: No Delphi, uma string vazia ('') tem ponteiro nil ($00000000).
    // Tentar gravar dentro dela invade endereco protegido (Write of address 00000000).
    LTextoVazio := '';
    LPonteiro := PChar(LTextoVazio);
    LPonteiro^ := 'A';
  end
  else
  begin
    // CERTO: Reservar espaco real na memoria com SetLength antes de passar
    // o ponteiro PChar para uma funcao da API do Windows (GetTempPath).
    SetLength(LBufferTemp, MAX_PATH);
    GetTempPath(MAX_PATH, PChar(LBufferTemp));
    RegistrarLog('Causa 3 OK - Pasta Temp: ' + string(PChar(LBufferTemp)));
  end;
end;

procedure TFrmPrincipal.BtnExemploFuncaoObjetoClick(Sender: TObject);
var
  LLogs: TStringList;
  LCaminhoArquivo: string;
begin

  MemoLog.Lines.Clear;
  LCaminhoArquivo := IncludeTrailingPathDelimiter(GetCurrentDir) + 'logs_teste.txt';

  // 1) POR QUE O .FREE AINDA EXISTE?
  // Quando voce usa o retorno direto de uma funcao que devolve objeto SEM guardar
  // em nenhuma variavel, nao existe onde gravar nil (FreeAndNil nem compila).
  // Nesses casos, usamos o .Free tradicional:
  with GerarListaDeLogs do
    try
      SaveToFile(LCaminhoArquivo);
      RegistrarLog('1) Retorno sem variavel -> Usou .Free direto e salvou logs_teste.txt');
    finally
      Free;
    end;

  // 2) PROVA VISUAL NA TELA: .FREE vs FREEANDNIL
  // Criamos o objeto e exibimos o endereco hexadecimal dele na memoria:
  LLogs := nil;
  LLogs := GerarListaDeLogs;
  RegistrarLog('2) Objeto criado -> Ponteiro: $' + IntToHex(NativeInt(LLogs), 8) +
               ' | Assigned = ' + BoolToStr(Assigned(LLogs), True));
  // O .Free libera a memoria no Windows, MAS deixa o endereco antigo na variavel!
  // Por isso o Assigned() continua retornando True (armadilha classica).
  LLogs.Free;

  // Verificando se esta assigned ainda após o .free!
  if(Assigned(LLogs))then
    ShowMessage('Objeto ainda em memoria');

  RegistrarLog('3) Apos .Free -> Ponteiro sujo: $' + IntToHex(NativeInt(LLogs), 8) +
               ' | Assigned = ' + BoolToStr(Assigned(LLogs), True) + ' (PERIGO!)');

  // 3) PADRAO OURO COM FREEANDNIL
  // Libera a memoria E zera a variavel para $00000000 (Assigned passa a ser False).
  LLogs := nil;
  try
    LLogs := GerarListaDeLogs;
  finally
    FreeAndNil(LLogs);
  end;

   // Verificando se esta assigned ainda após o .free!
  if(Assigned(LLogs))then
    ShowMessage('Objeto ainda em memoria');

  RegistrarLog('4) Apos FreeAndNil -> Ponteiro: $' + IntToHex(NativeInt(LLogs), 8) +
               ' | Assigned = ' + BoolToStr(Assigned(LLogs), True) + ' (SEGURO!)');
end;

end.
