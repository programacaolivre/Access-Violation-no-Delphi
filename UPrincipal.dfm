object FrmPrincipal: TFrmPrincipal
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Laboratorio Access Violation - Programacao Livre'
  ClientHeight = 400
  ClientWidth = 520
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object PnlTopo: TPanel
    Left = 0
    Top = 0
    Width = 520
    Height = 57
    Align = alTop
    BevelOuter = bvNone
    Color = 1579032
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 516
    object LblTitulo: TLabel
      Left = 16
      Top = 18
      Width = 381
      Height = 21
      Caption = 'Demo: Causas Reais de Access Violation no Delphi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object ChkSimularErro: TCheckBox
    Left = 16
    Top = 72
    Width = 480
    Height = 17
    Caption = 'MARCAR PARA SIMULAR O ERRO (Desmarcado = Executa codigo seguro)'
    Checked = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    State = cbChecked
    TabOrder = 1
  end
  object BtnCausa1ObjetoNil: TButton
    Left = 16
    Top = 104
    Width = 488
    Height = 35
    Caption = '1. Objeto nil (Criado Dentro de IF ou Apos FreeAndNil)'
    TabOrder = 2
    OnClick = BtnCausa1ObjetoNilClick
  end
  object BtnCausa2FormNaoCriado: TButton
    Left = 16
    Top = 148
    Width = 488
    Height = 35
    Caption = '2. Formulario em Available Forms Sem Instanciar'
    TabOrder = 3
    OnClick = BtnCausa2FormNaoCriadoClick
  end
  object BtnCausa3PonteiroInvalido: TButton
    Left = 16
    Top = 192
    Width = 488
    Height = 35
    Caption = '3. String Vazia em Ponteiro PChar (API Windows)'
    TabOrder = 4
    OnClick = BtnCausa3PonteiroInvalidoClick
  end
  object BtnExemploFuncaoObjeto: TButton
    Left = 16
    Top = 236
    Width = 488
    Height = 35
    Caption = '4. Bonus: Funcao Retornando Objeto (.Free vs FreeAndNil)'
    TabOrder = 5
    OnClick = BtnExemploFuncaoObjetoClick
  end
  object MemoLog: TMemo
    Left = 16
    Top = 284
    Width = 488
    Height = 100
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 6
  end
end
