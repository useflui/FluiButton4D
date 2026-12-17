<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI Button 4D Logo" width="280">
</p>

<h1 align="center">FluiButton4D</h1>

<p align="center">
  <strong>Componente moderno de botão para Delphi VCL inspirado no UIAble Button (Shadcn + Base UI), com renderização GDI+ anti-aliased, 8 variantes visuais, 10 ícones vetoriais embutidos, estado de carregamento com spinner animado, badge pill e acessibilidade completa por teclado.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%20Anti--Aliasing-blue.svg" alt="GDI+">
  <img src="https://img.shields.io/badge/Palette-FLUI-2563EB.svg" alt="Palette FLUI">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/Platform-Windows-lightgrey.svg" alt="Windows">
</p>

---

## 📸 Demonstração

Veja o **FluiButton4D** em ação no projeto de demonstração interativo:

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração Interativa FluiButton4D" width="850">
</p>

---

## 🌟 Destaques e Recursos

- 🎨 **8 Variantes Visuais (`TFluiButtonVariant`):** `bvDefault` (primário sólido Zinc-900 ou cor personalizada), `bvSecondary` (Zinc-100), `bvOutline` (borda Zinc-200 com hover suave), `bvGhost` (transparente com destaque no hover), `bvDestructive` (Red-600 `#DC2626`), `bvLink` (estilo hiperlink com sublinhado no hover), `bvSoft` (fundo suave azulado Blue-50 com texto Blue-600) e `bvGradient` (gradiente linear GDI+ com 4 direções).
- 📐 **5 Tamanhos e 3 Formas:** Tamanhos pré-definidos `bsSmall` (32 px), `bsMedium` (38 px), `bsLarge` (44 px), `bsIcon` (38×38 quadrado somente ícone) e `bsCustom`, combinados com `bshRounded` (`Rounding`), `bshPill` e `bshSquare`.
- 🖼️ **Ícones Vetoriais GDI+ e Imagens Personalizadas:** Subpropriedade `Icon` (`TFluiButtonIcon`) com suporte a `TPicture` (PNG com canal alfa, JPG, BMP, ICO) nas posições `bipLeft`, `bipRight`, `bipTop` e `bipIconOnly`, além de **10 ícones vetoriais nítidos em GDI+** (`TFluiButtonGlyph`) prontos para uso sem assets externos.
- ⏳ **Estado de Carregamento (`Loading` / `LoadingText`):** Renderiza um spinner rotativo suave em 60fps via GDI+ (`TTimer` protegido em design-time), preserva a largura/layout do botão e bloqueia cliques repetidos enquanto ativo.
- 🏷️ **Badge Pill Integrada:** Exiba contadores ou rótulos curtos (`BadgeText`, `BadgeColor`, `BadgeTextColor`) com adaptação automática de contraste conforme a variante.
- ⌨️ **Acessibilidade e Diálogos VCL:** Suporte completo a estados `Hover`, `Pressed`, `Focused` (anel de foco nítido `ShowFocusRing` / `FocusRingColor`), `Disabled` (opacidade reduzida e não interativo), `TabStop := True`, ativação via `Space` / `Enter`, `ModalResult`, `Default`, `Cancel`, `CM_DIALOGKEY`, atalhos `Alt+Tecla` (`CM_DIALOGCHAR`) e cursor automático (`crHandPoint` / `crDefault`).

---

## 📦 Instalação

1. Abra o Delphi IDE (Delphi XE até Delphi 12 Athens).
2. Abra o pacote `FluiButton4D.dpk` localizado na raiz do projeto.
3. No painel **Project Manager**, clique com o botão direito em `FluiButton4D.bpl`:
   - Selecione **Build** (ou `Shift + F9`).
   - Selecione **Install**.
4. O componente **`TFluiButton`** será registrado na paleta de componentes sob a categoria **FLUI**.
5. Adicione o caminho da pasta `src` ao **Library Path** do Delphi:
   - Acesse **Tools > Options > Language > Delphi > Library**.
   - Em **Selected Platform** (Win32 / Win64), adicione `...\FluiButton4D\src` ao campo **Library Path**.

---

## 📋 Propriedades do Componente

### 🎨 Variante, Dimensões, Bordas e Sombra

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Variant` | `TFluiButtonVariant` | `bvDefault` | Estilo visual do botão (`bvDefault`, `bvSecondary`, `bvOutline`, `bvGhost`, `bvDestructive`, `bvLink`, `bvSoft`, `bvGradient`). |
| `Size` | `TFluiButtonSize` | `bsMedium` | Tamanho pré-definido (`bsSmall` 32 px, `bsMedium` 38 px, `bsLarge` 44 px, `bsIcon` 38×38, `bsCustom`). |
| `Shape` | `TFluiButtonShape` | `bshRounded` | Formato dos cantos (`bshRounded`, `bshPill`, `bshSquare`). |
| `Rounding` | `Integer` | `8` | Raio de arredondamento em pixels quando `Shape = bshRounded`. |
| `BorderWidth` | `Single` | `1.0` | Espessura da borda desenhada em GDI+ (0,0 a 6,0 px). |
| `ButtonColor` | `TColor` | `clNone` | Cor de preenchimento personalizada (`clNone` usa o padrão da variante). |
| `TextColor` | `TColor` | `clNone` | Cor personalizada do texto e ícone vetorial (`clNone` usa contraste automático). |
| `BorderColor` | `TColor` | `clNone` | Cor personalizada da borda (`clNone` usa padrão da variante). |
| `HoverColor` | `TColor` | `clNone` | Cor de fundo ao passar o mouse (`clNone` calcula variação automática). |
| `PressedColor` | `TColor` | `clNone` | Cor de fundo ao pressionar (`clNone` calcula variação automática). |
| `FocusRingColor` | `TColor` | `$00EB6325` | Cor do anel externo de foco de 2 px (Blue-600 `#2563EB`). |
| `ShowFocusRing` | `Boolean` | `True` | Exibe o anel de foco externo quando o botão está focado. |
| `DropShadowEnabled` | `Boolean` | `True` | Renderiza sombra suave de elevação sob botões sólidos/contornados. |
| `ShadowAlpha` | `Byte` | `32` | Intensidade alfa da sombra (0 a 255). |
| `GradientColorStart` | `TColor` | `$00EB6325` | Cor inicial do gradiente na variante `bvGradient` (Blue-600). |
| `GradientColorEnd` | `TColor` | `$00ED3A7C` | Cor final do gradiente na variante `bvGradient` (Violet-600). |
| `GradientDirection` | `TFluiGradientDirection` | `gdHorizontal` | Direção do gradiente (`gdHorizontal`, `gdVertical`, `gdDiagonalTLBR`, `gdDiagonalBLTR`). |

---

### 🖼️ Ícones (`Icon` e `Glyph`)

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Glyph` | `TFluiButtonGlyph` | `bgNone` | Ícone vetorial GDI+ nativo (`bgPlus`, `bgCheck`, `bgTrash`, `bgDownload`, `bgArrowRight`, `bgArrowLeft`, `bgSearch`, `bgSend`, `bgSettings`, `bgSparkles`). |
| `Icon.Picture` | `TPicture` | `nil` | Imagem personalizada (PNG com transparência, JPG, BMP, ICO) com precedência sobre `Glyph`. |
| `Icon.Visible` | `Boolean` | `True` | Controla a visibilidade do ícone/glyph. |
| `Icon.Position` | `TFluiButtonIconPosition` | `bipLeft` | Posição do ícone (`bipLeft`, `bipRight`, `bipTop`, `bipIconOnly`). |
| `Icon.Size` | `Integer` | `16` | Tamanho do ícone em pixels (8 a 64 px). |
| `Icon.Spacing` | `Integer` | `8` | Espaçamento em pixels entre o ícone e o texto. |

---

### ⏳ Loading, Badge e Diálogo

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Loading` | `Boolean` | `False` | Ativa o spinner GDI+ rotativo, bloqueia cliques e ajusta o cursor para padrão. |
| `LoadingText` | `string` | `''` | Texto opcional exibido durante o carregamento (vazio mantém o `Caption`). |
| `BadgeText` | `string` | `''` | Texto curto da badge pill exibida ao lado do rótulo (ex.: `'12'`, `'Novo'`). |
| `BadgeColor` | `TColor` | `clNone` | Cor de fundo da badge pill (`clNone` adapta-se automaticamente à variante). |
| `BadgeTextColor` | `TColor` | `clNone` | Cor do texto da badge pill (`clNone` garante contraste automático). |
| `ModalResult` | `TModalResult` | `mrNone` | Resultado modal propagado ao formulário pai no evento `Click`. |
| `Default` | `Boolean` | `False` | Responde à tecla `Enter` em diálogos via `CM_DIALOGKEY`. |
| `Cancel` | `Boolean` | `False` | Responde à tecla `Esc` em diálogos via `CM_DIALOGKEY`. |

---

## 🧩 Tipos e Enumeradores

```pascal
type
  TFluiButtonVariant = (
    bvDefault,      // Primário sólido (Zinc-900 ou cor personalizada)
    bvSecondary,    // Preenchimento Zinc-100 com texto Zinc-900
    bvOutline,      // Fundo branco/transparente com borda Zinc-200
    bvGhost,        // Transparente com preenchimento Zinc-100 no hover
    bvDestructive,  // Ação destrutiva Red-600 (#DC2626) com texto branco
    bvLink,         // Estilo hiperlink com sublinhado no hover
    bvSoft,         // Fundo suave Blue-50 com texto Blue-600
    bvGradient      // Gradiente linear GDI+ configurável
  );

  TFluiButtonSize = (
    bsSmall,        // Altura 32 px
    bsMedium,       // Altura 38 px
    bsLarge,        // Altura 44 px
    bsIcon,         // 38 x 38 px (somente ícone)
    bsCustom        // Largura e altura livres
  );

  TFluiButtonShape = (
    bshRounded,     // Cantos arredondados conforme Rounding
    bshPill,        // Pílula totalmente arredondada
    bshSquare       // Cantos retos (0 px)
  );

  TFluiButtonGlyph = (
    bgNone, bgPlus, bgCheck, bgTrash, bgDownload,
    bgArrowRight, bgArrowLeft, bgSearch, bgSend,
    bgSettings, bgSparkles
  );
```

---

## 💻 Exemplo de Uso via Código

```pascal
uses
  FluiButton4D, Vcl.Graphics;

procedure TFormPrincipal.CriarBotaoSalvar;
var
  BtnSalvar: TFluiButton;
begin
  BtnSalvar := TFluiButton.Create(Self);
  BtnSalvar.Parent := Self;
  BtnSalvar.SetBounds(24, 24, 210, 38);

  // Variante Gradiente + Ícone Vetorial + Badge
  BtnSalvar.Variant := bvGradient;
  BtnSalvar.GradientColorStart := FLUI_BLUE_600;
  BtnSalvar.GradientColorEnd := FLUI_VIOLET_600;
  BtnSalvar.GradientDirection := gdHorizontal;
  BtnSalvar.Shape := bshRounded;
  BtnSalvar.Rounding := 8;

  BtnSalvar.Caption := 'Salvar Alterações';
  BtnSalvar.LoadingText := 'Salvando...';
  BtnSalvar.Glyph := bgCheck;
  BtnSalvar.BadgeText := 'Ctrl+S';
  BtnSalvar.Default := True;
  BtnSalvar.OnClick := BtnSalvarClick;
end;
```

---

## 🖥️ Projeto Demo

O repositório inclui uma aplicação de demonstração interativa completa no padrão visual **FLUI** dentro da pasta [`demo/`](demo/):

- **Barra lateral rolável (`Configurações | Props`):** Controles em tempo real para Variante, Tamanho, Forma, Arredondamento, Espessura da Borda, Texto, Texto de Loading, Badge, Ícone Vetorial, Posição/Tamanho/Espaçamento do Ícone, carregamento de imagem externa (`TPicture`), Loading, Enabled, Focus Ring, Sombra, Cores personalizadas e Gradiente.
- **Painel de Pré-visualização (`#F8F8F8`):**
  1. **Pré-visualização ao Vivo:** Botão principal centralizado com contador de cliques, status de eventos e atalhos para testar Focus Ring e Loading de 2 segundos.
  2. **Galeria das 8 Variantes:** Todos os estilos UIAble interativos lado a lado.
  3. **Tamanhos, Formas, Ícones, Badge, Desabilitado e Loading Assíncrono:** Demonstração completa incluindo ação assíncrona simulada de 2 segundos com bloqueio automático de cliques e galeria de todos os 10 ícones vetoriais GDI+.
- **Identidade Visual FLUI:** Logo oficial (`assets/FLUI-logo.png`) embutida como recurso `RCDATA` no executável e fonte **Google Sans** registrada privadamente em runtime via `AddFontResourceEx`.

### Compilação via Linha de Comando (Delphi 10.3 Rio)

```bat
call "C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\rsvars.bat"
brcc32 FluiButton4D.rc
dcc32 -B -Q -N0build -LEbuild -LNbuild FluiButton4D.dpk
brcc32 demo\DemoButton.rc
dcc32 -B -Q -Usrc -Edemo\Win32\Debug -N0demo\Win32\Debug demo\DemoButton.dpr
```

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** Compatível com Delphi XE até Delphi 12 Athens (validado em Delphi 10.3 Rio `dcc32` com 0 erros, 0 warnings e 0 hints).
- **Framework:** VCL (Visual Component Library).
- **Bibliotecas Requeridas:** `rtl`, `vcl`, `vclimg`, `Winapi.GDIPAPI`, `Winapi.GDIPOBJ` (GDI+ nativo do Windows, zero dependências externas).

---

## 📄 Licença

Este projeto é disponibilizado sob a licença **MIT**. Sinta-se livre para usar, estudar, modificar e distribuir em projetos pessoais e comerciais.
