🌐 **Language / Idioma:** [English](README.en.md) | [Português (Brasil)](README.md)

# Acess-Violation-no-Delphi — Debugging & Preventing Access Violations in Delphi

Practical Delphi VCL demonstration project built to reproduce, trace inside the IDE, and fix common real-world causes of **Access Violation** (`$C0000005`) errors, including a live visual proof comparing `.Free` vs. `FreeAndNil` memory pointers.

> 📖 **Full Technical Guide (Portuguese):**  
> [Access Violation no Delphi: 5 Causas Reais e Como Resolver](https://programacaolivre.com.br/access-violation-delphi/)

---

## 🎯 What This Demo Project Covers (4 Interactive Buttons)

1. **Conditional Object Creation & Stack Garbage (`BtnCausa1ObjetoNil`):**
   * Reproduces why local object variables hold undefined stack values if not initialized with `LObj := nil;` before `try`, and exposes the common misconception around `Assigned()`.
2. **Uninstantiated "Available Forms" (`BtnCausa2FormNaoCriado`):**
   * Demonstrates safely instantiating secondary forms on demand (`TForm.Create(nil)`) and releasing them inside a `finally` block using `FreeAndNil`.
3. **Empty `string` Passed as `PChar` to WinAPI (`BtnCausa3PonteiroInvalido`):**
   * Shows why `''` evaluates to a `nil` pointer (`$00000000`) in Delphi and how pre-allocating buffer space with `SetLength` prevents write violations in Windows API calls (`GetTempPath`).
4. **Live Memory Proof: `.Free` vs. `FreeAndNil` (`BtnExemploFuncaoObjeto`):**
   * Displays the exact hexadecimal pointer address (`NativeInt`) before and after calling `.Free` (leaving a dangling pointer where `Assigned()` still returns `True`) versus `FreeAndNil` (which safely resets the pointer to `$00000000`).
   * Also demonstrates when `.Free` is still legitimately required (consuming an object returned directly by a function without storing it in a variable).

---

## 🛠️ IDE Debugging Workflow Covered in the Guide

- **Call Stack (`Ctrl + Alt + S` or `View > Debug Windows > Call Stack`):** Double-click the first project unit line (marked with a blue dot) to jump straight to the offending `.pas` line.
- **CPU Disassembly (`Ctrl + Alt + C`):** When crashing inside your own debug-compiled `.pas` unit, read the light-blue Pascal source header right above the blue arrow and click **Right-Click > View Source (`Ctrl + V`)**.
- **RAD Studio 11+ (Windows 32-bit Profile Tip):** Go to `Tools > Options > Debugger > Embarcadero Debuggers > OS Exceptions`, select **Access Violation**, and switch **Handled by** from *User Program* to **Debugger** so the **Break** button appears immediately.

---

## ✅ Compatibility & Code Standards

- **Tested on:** Embarcadero RAD Studio 11+ / Delphi Community Edition and **Delphi 10 Seattle** (Windows 32-bit and 64-bit targets).
- **Clean compilation:** Zero hints or compiler warnings (`W1035` clean).
- **Classic Object Pascal syntax:** No inline variables (`var x :=`), no deprecated `StrCopy`/`StrPCopy` routines, and strict `:= nil` / `FreeAndNil` lifecycle management.

---

## 🚀 How to Run

1. Clone or download this repository:
   ```bash
   git clone https://github.com/programacaolivre/Access-Violation-no-Delphi.git
   ```
2. Open the `.dproj` file in Delphi and press **`F9`** (Run in Debug mode).
3. Toggle the **"Simular Erro"** checkbox to compare the crashing behavior (and inspect it with **Break** / Call Stack / CPU Window) against the safe implementation.

---

## 📄 License

Source code provided under the MIT License for educational and commercial use by **[Programação Livre](https://programacaolivre.com.br)**.
