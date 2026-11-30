🌐 **Idioma / Language:** [Português (Brasil)](README.md) | [English](README.en.md)

# Acess-Violation-no-Delphi — Como Rastrear e Resolver Access Violation no Delphi

Projeto prático em VCL desenvolvido para reproduzir, rastrear dentro da IDE e corrigir causas reais frequentes de **Access Violation** (`$C0000005`) no Delphi, incluindo uma prova visual ao vivo comparando o endereço de memória entre `.Free` e `FreeAndNil`.

> 📖 **Artigo Completo no Blog:**  
> [Access Violation no Delphi: 5 Causas Reais e Como Resolver](https://programacaolivre.com.br/access-violation-delphi/)

---

## 🎯 O Que Este Projeto Demonstra (4 Botões Interativos)

1. **Objeto Criado Dentro de `if` e Lixo na Stack (`BtnCausa1ObjetoNil`):**
   * Mostra na prática por que referências locais de objetos têm valor indefinido na pilha (*stack*) se não forem inicializadas com `LObjeto := nil;` antes do `try`, desmistificando o comportamento do `Assigned()`.
2. **Formulário em "Available Forms" Não Instanciado (`BtnCausa2FormNaoCriado`):**
   * Demonstra como instanciar telas secundárias sob demanda (`TForm.Create(nil)`) e destruí-las com segurança no bloco `finally` usando `FreeAndNil`.
3. **`string` Vazia Passada como `PChar` para API do Windows (`BtnCausa3PonteiroInvalido`):**
   * Explica por que `''` possui ponteiro `nil` (`$00000000`) por baixo dos panos e como reservar buffer com `SetLength` antes de chamar APIs como `GetTempPath`.
4. **Prova Visual de Memória: `.Free` vs. `FreeAndNil` (`BtnExemploFuncaoObjeto`):**
   * Exibe na tela o endereço hexadecimal exato do ponteiro (`NativeInt`) antes e depois do `.Free` (mostrando o ponteiro sujo onde `Assigned()` continua retornando `True`) comparado ao `FreeAndNil` (que zera a variável para `$00000000`).
   * Mostra também o caso legítimo onde o `.Free` ainda é necessário (ao consumir o retorno direto de uma função que devolve objeto sem guardá-lo em variável).

---

## 🛠️ Fluxo de Depuração na IDE Abordado no Guia

- **Call Stack (`Ctrl + Alt + S` ou `View > Debug Windows > Call Stack`):** Dê um duplo clique na primeira linha pertencente a uma unit do seu projeto (marcada com bolinha azul) para ir direto à linha culpada no `.pas`.
- **Janela CPU / Disassembly (`Ctrl + Alt + C`):** Quando o erro estourar dentro do seu próprio `.pas` compilado com debug, leia o comentário em azul-claro logo acima da setinha azul e clique com o **Botão Direito > View Source (`Ctrl + V`)**.
- **Dica no RAD Studio 11+ (Perfil Windows 32-bit):** Vá em `Tools > Options > Debugger > Embarcadero Debuggers > OS Exceptions`, selecione **Access Violation** e mude **Handled by** de *User Program* para **Debugger** para exibir o botão **Break** na caixa de exceção.

---

## ✅ Compatibilidade & Padrão de Código

- **Validado em:** Embarcadero RAD Studio 11+ / Delphi Community Edition e **Delphi 10 Seattle** (alvos Windows 32-bit e 64-bit).
- **Compilação limpa:** Zero *hints* ou *warnings* (`W1035`).
- **Sintaxe clássica:** Sem variáveis inline (`var x :=`), sem rotinas obsoletas como `StrCopy`/`StrPCopy` e seguindo rigorosamente o padrão `:= nil` / `FreeAndNil`.

---

## 🚀 Como Executar na Sua Máquina

1. Clone ou baixe este repositório:
   ```bash
   git clone https://github.com/programacaolivre/Access-Violation-no-Delphi.git
   ```
2. Abra o arquivo `.dproj` no Delphi e pressione **`F9`** (executar em modo Debug).
3. Marque ou desmarque a caixa **"Simular Erro"** para comparar o disparo do erro (e treinar o rastreamento via **Break** / Call Stack / Janela CPU) com a execução protegida.

---

## 📄 Licença

Código disponibilizado sob licença MIT para fins educacionais e uso livre em projetos pessoais ou comerciais pelo hub **[Programação Livre](https://programacaolivre.com.br)**.
