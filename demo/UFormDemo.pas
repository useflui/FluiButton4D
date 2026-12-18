unit UFormDemo;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.UITypes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.Imaging.pngimage,
  Vcl.Imaging.jpeg,
  FluiButton4D;

type
  TFormDemo = class(TForm)
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    pnlPreviewContainer: TPanel;
    pnlHeroCard: TPanel;
    lbPreviewTitle: TLabel;
    lbClickCounter: TLabel;
    lbPreviewHint: TLabel;
    pnlHeroStage: TPanel;
    lbEventStatus: TLabel;
    pnlVariantsCard: TPanel;
    lbVariantsTitle: TLabel;
    lbVariantsHint: TLabel;
    pnlShowcaseCard: TPanel;
    lbShowcaseTitle: TLabel;
    lbIconsRowCaption: TLabel;
    ScrollBox1: TScrollBox;
    gbVariantShape: TGroupBox;
    lbVariant: TLabel;
    lbSize: TLabel;
    lbShape: TLabel;
    lbRounding: TLabel;
    lbBorderWidth: TLabel;
    cbbVariant: TComboBox;
    cbbSize: TComboBox;
    cbbShape: TComboBox;
    tbarRounding: TTrackBar;
    tbarBorderWidth: TTrackBar;
    gbContent: TGroupBox;
    lbCaption: TLabel;
    lbLoadingText: TLabel;
    lbBadgeText: TLabel;
    lbGlyph: TLabel;
    lbIconPos: TLabel;
    lbIconSize: TLabel;
    lbIconSpacing: TLabel;
    edtCaption: TEdit;
    edtLoadingText: TEdit;
    edtBadgeText: TEdit;
    cbbGlyph: TComboBox;
    cbbIconPos: TComboBox;
    tbarIconSize: TTrackBar;
    tbarIconSpacing: TTrackBar;
    btnLoadPicture: TButton;
    btnClearPicture: TButton;
    gbMotion: TGroupBox;
    lbHoverEffect: TLabel;
    lbClickEffect: TLabel;
    chkMotionEnabled: TCheckBox;
    chkBorderBeam: TCheckBox;
    chkBeamOnHover: TCheckBox;
    cbbHoverEffect: TComboBox;
    cbbClickEffect: TComboBox;
    gbStates: TGroupBox;
    lbShadowAlpha: TLabel;
    chkLoading: TCheckBox;
    chkEnabled: TCheckBox;
    chkFocusRing: TCheckBox;
    chkShadow: TCheckBox;
    tbarShadowAlpha: TTrackBar;
    btnFocusPreview: TButton;
    btnSimulateLoad: TButton;
    gbColors: TGroupBox;
    lbButtonColor: TLabel;
    lbTextColor: TLabel;
    lbBorderColor: TLabel;
    lbHoverColor: TLabel;
    lbPressedColor: TLabel;
    lbFocusRingColor: TLabel;
    lbBadgeColor: TLabel;
    lbBadgeTextColor: TLabel;
    lbGradStart: TLabel;
    lbGradEnd: TLabel;
    lbGradDir: TLabel;
    cbButtonColor: TColorBox;
    cbTextColor: TColorBox;
    cbBorderColor: TColorBox;
    cbHoverColor: TColorBox;
    cbPressedColor: TColorBox;
    cbFocusRingColor: TColorBox;
    cbBadgeColor: TColorBox;
    cbBadgeTextColor: TColorBox;
    cbGradStart: TColorBox;
    cbGradEnd: TColorBox;
    cbbGradDir: TComboBox;
    btnResetColors: TButton;
    dlgOpenPicture: TOpenDialog;
    tmrHeroLoad: TTimer;
    tmrAsyncDemo: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure LiveConfigChange(Sender: TObject);
    procedure cbbSizeChange(Sender: TObject);
    procedure ColorConfigChange(Sender: TObject);
    procedure btnLoadPictureClick(Sender: TObject);
    procedure btnClearPictureClick(Sender: TObject);
    procedure btnFocusPreviewClick(Sender: TObject);
    procedure btnSimulateLoadClick(Sender: TObject);
    procedure btnResetColorsClick(Sender: TObject);
    procedure tmrHeroLoadTimer(Sender: TObject);
    procedure tmrAsyncDemoTimer(Sender: TObject);
  private
    FLoadedFontPath: string;
    FUpdatingUI: Boolean;
    FClickCount: Integer;
    FPreviewButton: TFluiButton;
    FAsyncSaveButton: TFluiButton;
    procedure RegisterGoogleSansFont;
    procedure UnregisterGoogleSansFont;
    procedure LoadFluiLogo;
    procedure AddDivider(AParent: TWinControl; ATop, AWidth: Integer);
    procedure CenterHeroButton;
    procedure BuildHeroPreview;
    procedure BuildVariantsGallery;
    procedure BuildShowcaseGallery;
    procedure SyncControlsFromPreview;
    procedure HandleButtonClick(Sender: TObject);
    procedure HandleAsyncSaveClick(Sender: TObject);
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  FLUI_FR_PRIVATE = $10;
  ACCENT_EMERALD  = $00699605; // #059669
  ACCENT_CYAN     = $00B29108; // #0891B2
  ACCENT_INDIGO   = $00E5464F; // #4F46E5

procedure TFormDemo.RegisterGoogleSansFont;
var
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  FLoadedFontPath := '';
  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[1] := LBaseDir + '..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[2] := LBaseDir + '..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[3] := LBaseDir + '..\..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      if AddFontResourceEx(PChar(LCandidates[I]), FLUI_FR_PRIVATE, nil) > 0 then
      begin
        FLoadedFontPath := LCandidates[I];
        Font.Name := 'Google Sans';
        lbTitleSettings.Font.Name := 'Google Sans';
      end;
      Break;
    end;
  end;
end;

procedure TFormDemo.UnregisterGoogleSansFont;
begin
  if FLoadedFontPath <> '' then
  begin
    RemoveFontResourceEx(PChar(FLoadedFontPath), FLUI_FR_PRIVATE, nil);
    FLoadedFontPath := '';
  end;
end;

procedure TFormDemo.LoadFluiLogo;
var
  LStream: TResourceStream;
  LPng: TPngImage;
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  if FindResource(HInstance, 'FLUI_LOGO', RT_RCDATA) <> 0 then
  begin
    LStream := TResourceStream.Create(HInstance, 'FLUI_LOGO', RT_RCDATA);
    try
      LPng := TPngImage.Create;
      try
        LPng.LoadFromStream(LStream);
        imgFlui.Picture.Assign(LPng);
        Exit;
      finally
        LPng.Free;
      end;
    finally
      LStream.Free;
    end;
  end;

  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'assets\FLUI-logo.png';
  LCandidates[1] := LBaseDir + '..\assets\FLUI-logo.png';
  LCandidates[2] := LBaseDir + '..\..\assets\FLUI-logo.png';
  LCandidates[3] := LBaseDir + '..\..\..\assets\FLUI-logo.png';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      imgFlui.Picture.LoadFromFile(LCandidates[I]);
      Exit;
    end;
  end;
end;

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  RegisterGoogleSansFont;
  LoadFluiLogo;
  FClickCount := 0;

  FUpdatingUI := True;
  try
    BuildHeroPreview;
    BuildVariantsGallery;
    BuildShowcaseGallery;
    SyncControlsFromPreview;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  UnregisterGoogleSansFont;
end;

procedure TFormDemo.AddDivider(AParent: TWinControl; ATop, AWidth: Integer);
var
  LShape: TShape;
begin
  LShape := TShape.Create(Self);
  LShape.Parent := AParent;
  LShape.Left := 18;
  LShape.Top := ATop;
  LShape.Width := AWidth;
  LShape.Height := 1;
  LShape.Brush.Color := FLUI_ZINC_100;
  LShape.Pen.Color := FLUI_ZINC_100;
end;

procedure TFormDemo.CenterHeroButton;
begin
  if FPreviewButton = nil then
    Exit;

  if FPreviewButton.Size = bsIcon then
  begin
    FPreviewButton.Width := 38;
    FPreviewButton.Height := 38;
  end
  else if FPreviewButton.Width < 190 then
    FPreviewButton.Width := 228;

  FPreviewButton.Left := (pnlHeroStage.ClientWidth - FPreviewButton.Width) div 2;
  FPreviewButton.Top := (pnlHeroStage.ClientHeight - FPreviewButton.Height) div 2;
end;

procedure TFormDemo.BuildHeroPreview;
begin
  FPreviewButton := TFluiButton.Create(Self);
  FPreviewButton.Parent := pnlHeroStage;
  FPreviewButton.Color := FLUI_ZINC_50;
  FPreviewButton.Font.Name := 'Google Sans';
  FPreviewButton.Font.Size := 10;
  FPreviewButton.Font.Style := [fsBold];
  FPreviewButton.Variant := bvDefault;
  FPreviewButton.Size := bsMedium;
  FPreviewButton.Shape := bshRounded;
  FPreviewButton.Rounding := 8;
  FPreviewButton.Caption := 'Confirmar Ação';
  FPreviewButton.LoadingText := 'Processando...';
  FPreviewButton.BadgeText := 'Pro';
  FPreviewButton.Glyph := bgSparkles;
  FPreviewButton.Width := 228;
  FPreviewButton.Motion.Enabled := True;
  FPreviewButton.Motion.HoverEffect := bheShimmer;
  FPreviewButton.Motion.ClickEffect := bceRipple;
  FPreviewButton.Motion.BorderBeamEnabled := True;
  FPreviewButton.Motion.BorderBeamOnHover := False;
  FPreviewButton.Motion.BorderBeamColorStart := FLUI_BLUE_600;
  FPreviewButton.Motion.BorderBeamColorEnd := FLUI_VIOLET_600;
  FPreviewButton.OnClick := HandleButtonClick;
  CenterHeroButton;
end;

procedure TFormDemo.BuildVariantsGallery;

  function CreateVariantBtn(ALeft, ATop, AWidth: Integer; const ACaption: string;
    AVariant: TFluiButtonVariant; AGlyph: TFluiButtonGlyph;
    AIconPos: TFluiButtonIconPosition = bipLeft): TFluiButton;
  begin
    Result := TFluiButton.Create(Self);
    Result.Parent := pnlVariantsCard;
    Result.Color := clWhite;
    Result.Font.Name := 'Google Sans';
    Result.Font.Size := 9;
    Result.Font.Style := [fsBold];
    Result.Variant := AVariant;
    Result.Size := bsMedium;
    Result.Caption := ACaption;
    Result.Glyph := AGlyph;
    Result.Icon.Position := AIconPos;
    Result.Icon.Size := 15;
    Result.SetBounds(ALeft, ATop, AWidth, 38);
    Result.OnClick := HandleButtonClick;
  end;

var
  LGradBtn: TFluiButton;
begin
  // Linha 1: Default, Secondary, Outline, Ghost
  CreateVariantBtn(18,  48, 124, 'Default',   bvDefault,   bgSparkles);
  CreateVariantBtn(150, 48, 126, 'Secondary', bvSecondary, bgSettings);
  CreateVariantBtn(284, 48, 124, 'Outline',   bvOutline,   bgDownload);
  CreateVariantBtn(416, 48, 126, 'Ghost',     bvGhost,     bgSearch);

  // Linha 2: Destructive, Link, Soft, Gradient
  CreateVariantBtn(18,  100, 124, 'Destructive', bvDestructive, bgTrash);
  CreateVariantBtn(150, 100, 126, 'Saiba Mais',  bvLink,        bgArrowRight, bipRight);
  CreateVariantBtn(284, 100, 124, 'Soft',        bvSoft,        bgSend);

  LGradBtn := CreateVariantBtn(416, 100, 126, 'Gradient', bvGradient, bgPlus);
  LGradBtn.GradientColorStart := FLUI_BLUE_600;
  LGradBtn.GradientColorEnd := FLUI_VIOLET_600;
  LGradBtn.GradientDirection := gdHorizontal;
  LGradBtn.Motion.BorderBeamEnabled := True;
  LGradBtn.Motion.BorderBeamOnHover := True;
  LGradBtn.Motion.HoverEffect := bheSpotlight;
end;

procedure TFormDemo.BuildShowcaseGallery;
var
  LBtn: TFluiButton;
  LGlyphs: array[0..9] of TFluiButtonGlyph;
  LHints: array[0..9] of string;
  I: Integer;
begin
  // Linha 1: Tamanhos (Small, Medium, Large, Icon)
  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Font.Name := 'Google Sans';
  LBtn.Font.Size := 9;
  LBtn.Variant := bvDefault;
  LBtn.Size := bsSmall;
  LBtn.Caption := 'Pequeno (32)';
  LBtn.SetBounds(18, 52, 112, 32);
  LBtn.OnClick := HandleButtonClick;

  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Font.Name := 'Google Sans';
  LBtn.Font.Size := 10;
  LBtn.Variant := bvSecondary;
  LBtn.Size := bsMedium;
  LBtn.Caption := 'Médio (38)';
  LBtn.SetBounds(138, 49, 114, 38);
  LBtn.OnClick := HandleButtonClick;

  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Font.Name := 'Google Sans';
  LBtn.Font.Size := 11;
  LBtn.Variant := bvOutline;
  LBtn.Size := bsLarge;
  LBtn.Caption := 'Grande (44)';
  LBtn.SetBounds(260, 46, 130, 44);
  LBtn.OnClick := HandleButtonClick;

  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Variant := bvDefault;
  LBtn.Size := bsIcon;
  LBtn.Glyph := bgPlus;
  LBtn.Hint := 'Adicionar item (bsIcon)';
  LBtn.ShowHint := True;
  LBtn.SetBounds(404, 49, 38, 38);
  LBtn.OnClick := HandleButtonClick;

  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Variant := bvOutline;
  LBtn.Size := bsIcon;
  LBtn.Glyph := bgSettings;
  LBtn.Hint := 'Configurações (bsIcon)';
  LBtn.ShowHint := True;
  LBtn.SetBounds(450, 49, 38, 38);
  LBtn.OnClick := HandleButtonClick;

  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Variant := bvDestructive;
  LBtn.Size := bsIcon;
  LBtn.Shape := bshPill;
  LBtn.Glyph := bgTrash;
  LBtn.Hint := 'Excluir (bsIcon + bshPill)';
  LBtn.ShowHint := True;
  LBtn.SetBounds(496, 49, 38, 38);
  LBtn.OnClick := HandleButtonClick;

  AddDivider(pnlShowcaseCard, 102, 524);

  // Linha 2: Formas, Ícone à Direita e Badge Pill
  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Font.Name := 'Google Sans';
  LBtn.Font.Size := 9;
  LBtn.Variant := bvSoft;
  LBtn.Shape := bshPill;
  LBtn.Glyph := bgSparkles;
  LBtn.Caption := 'Pílula (Pill)';
  LBtn.SetBounds(18, 114, 122, 38);
  LBtn.OnClick := HandleButtonClick;

  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Font.Name := 'Google Sans';
  LBtn.Font.Size := 9;
  LBtn.Variant := bvOutline;
  LBtn.Shape := bshSquare;
  LBtn.Glyph := bgArrowLeft;
  LBtn.Caption := 'Quadrado';
  LBtn.SetBounds(148, 114, 114, 38);
  LBtn.OnClick := HandleButtonClick;

  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Font.Name := 'Google Sans';
  LBtn.Font.Size := 9;
  LBtn.Variant := bvDefault;
  LBtn.Glyph := bgArrowRight;
  LBtn.Icon.Position := bipRight;
  LBtn.Caption := 'Avançar';
  LBtn.SetBounds(270, 114, 114, 38);
  LBtn.OnClick := HandleButtonClick;

  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Font.Name := 'Google Sans';
  LBtn.Font.Size := 9;
  LBtn.Variant := bvSecondary;
  LBtn.Caption := 'Notificações';
  LBtn.BadgeText := '12';
  LBtn.BadgeColor := FLUI_BLUE_600;
  LBtn.BadgeTextColor := clWhite;
  LBtn.SetBounds(392, 114, 150, 38);
  LBtn.OnClick := HandleButtonClick;

  AddDivider(pnlShowcaseCard, 164, 524);

  // Linha 3: Desabilitados e Ação Assíncrona com Spinner de 2 segundos
  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Font.Name := 'Google Sans';
  LBtn.Font.Size := 9;
  LBtn.Variant := bvDefault;
  LBtn.Glyph := bgCheck;
  LBtn.Caption := 'Desabilitado';
  LBtn.Enabled := False;
  LBtn.SetBounds(18, 176, 134, 38);

  LBtn := TFluiButton.Create(Self);
  LBtn.Parent := pnlShowcaseCard;
  LBtn.Color := clWhite;
  LBtn.Font.Name := 'Google Sans';
  LBtn.Font.Size := 9;
  LBtn.Variant := bvOutline;
  LBtn.Caption := 'Outline Desab.';
  LBtn.Enabled := False;
  LBtn.SetBounds(160, 176, 132, 38);

  FAsyncSaveButton := TFluiButton.Create(Self);
  FAsyncSaveButton.Parent := pnlShowcaseCard;
  FAsyncSaveButton.Color := clWhite;
  FAsyncSaveButton.Font.Name := 'Google Sans';
  FAsyncSaveButton.Font.Size := 9;
  FAsyncSaveButton.Variant := bvGradient;
  FAsyncSaveButton.GradientColorStart := ACCENT_EMERALD;
  FAsyncSaveButton.GradientColorEnd := ACCENT_CYAN;
  FAsyncSaveButton.GradientDirection := gdHorizontal;
  FAsyncSaveButton.Glyph := bgCheck;
  FAsyncSaveButton.Caption := 'Salvar Alterações (Loading 2s)';
  FAsyncSaveButton.LoadingText := 'Salvando alterações...';
  FAsyncSaveButton.SetBounds(300, 176, 242, 38);
  FAsyncSaveButton.OnClick := HandleAsyncSaveClick;

  AddDivider(pnlShowcaseCard, 224, 524);

  // Linha 4: Galeria compacta de todos os 10 ícones vetoriais GDI+
  LGlyphs[0] := bgPlus;        LHints[0] := 'bgPlus';
  LGlyphs[1] := bgCheck;       LHints[1] := 'bgCheck';
  LGlyphs[2] := bgTrash;       LHints[2] := 'bgTrash';
  LGlyphs[3] := bgDownload;    LHints[3] := 'bgDownload';
  LGlyphs[4] := bgArrowRight;  LHints[4] := 'bgArrowRight';
  LGlyphs[5] := bgArrowLeft;   LHints[5] := 'bgArrowLeft';
  LGlyphs[6] := bgSearch;      LHints[6] := 'bgSearch';
  LGlyphs[7] := bgSend;        LHints[7] := 'bgSend';
  LGlyphs[8] := bgSettings;    LHints[8] := 'bgSettings';
  LGlyphs[9] := bgSparkles;    LHints[9] := 'bgSparkles';

  for I := Low(LGlyphs) to High(LGlyphs) do
  begin
    LBtn := TFluiButton.Create(Self);
    LBtn.Parent := pnlShowcaseCard;
    LBtn.Color := clWhite;
    LBtn.Size := bsIcon;
    LBtn.Shape := bshRounded;
    LBtn.Glyph := LGlyphs[I];
    LBtn.Caption := LHints[I];
    LBtn.Hint := LHints[I];
    LBtn.ShowHint := True;
    if I mod 3 = 0 then
      LBtn.Variant := bvOutline
    else if I mod 3 = 1 then
      LBtn.Variant := bvSoft
    else
      LBtn.Variant := bvSecondary;
    if I = 9 then
    begin
      LBtn.Variant := bvDefault;
      LBtn.ButtonColor := ACCENT_INDIGO;
    end;
    LBtn.SetBounds(18 + I * 52, 254, 38, 38);
    LBtn.OnClick := HandleButtonClick;
  end;
end;

procedure TFormDemo.SyncControlsFromPreview;
begin
  if FPreviewButton = nil then
    Exit;

  cbbVariant.ItemIndex := Ord(FPreviewButton.Variant);
  cbbSize.ItemIndex := Ord(FPreviewButton.Size);
  cbbShape.ItemIndex := Ord(FPreviewButton.Shape);
  tbarRounding.Position := FPreviewButton.Rounding;
  lbRounding.Caption := Format('Arredondamento: %d px', [FPreviewButton.Rounding]);
  tbarBorderWidth.Position := Round(FPreviewButton.BorderWidth * 2.0);
  lbBorderWidth.Caption := Format('Espessura Borda: %.1f px', [FPreviewButton.BorderWidth]);

  edtCaption.Text := FPreviewButton.Caption;
  edtLoadingText.Text := FPreviewButton.LoadingText;
  edtBadgeText.Text := FPreviewButton.BadgeText;
  cbbGlyph.ItemIndex := Ord(FPreviewButton.Glyph);
  cbbIconPos.ItemIndex := Ord(FPreviewButton.Icon.Position);
  tbarIconSize.Position := FPreviewButton.Icon.Size;
  lbIconSize.Caption := Format('Tamanho Ícone: %d px', [FPreviewButton.Icon.Size]);
  tbarIconSpacing.Position := FPreviewButton.Icon.Spacing;
  lbIconSpacing.Caption := Format('Espaçamento: %d px', [FPreviewButton.Icon.Spacing]);

  chkLoading.Checked := FPreviewButton.Loading;
  chkEnabled.Checked := FPreviewButton.Enabled;
  chkFocusRing.Checked := FPreviewButton.ShowFocusRing;
  chkShadow.Checked := FPreviewButton.DropShadowEnabled;
  tbarShadowAlpha.Position := FPreviewButton.ShadowAlpha;
  lbShadowAlpha.Caption := Format('Opacidade da Sombra: %d', [FPreviewButton.ShadowAlpha]);

  chkMotionEnabled.Checked := FPreviewButton.Motion.Enabled;
  chkBorderBeam.Checked := FPreviewButton.Motion.BorderBeamEnabled;
  chkBeamOnHover.Checked := FPreviewButton.Motion.BorderBeamOnHover;
  cbbHoverEffect.ItemIndex := Ord(FPreviewButton.Motion.HoverEffect);
  cbbClickEffect.ItemIndex := Ord(FPreviewButton.Motion.ClickEffect);

  cbButtonColor.Selected := FPreviewButton.ButtonColor;
  cbTextColor.Selected := FPreviewButton.TextColor;
  cbBorderColor.Selected := FPreviewButton.BorderColor;
  cbHoverColor.Selected := FPreviewButton.HoverColor;
  cbPressedColor.Selected := FPreviewButton.PressedColor;
  cbFocusRingColor.Selected := FPreviewButton.FocusRingColor;
  cbBadgeColor.Selected := FPreviewButton.BadgeColor;
  cbBadgeTextColor.Selected := FPreviewButton.BadgeTextColor;
  cbGradStart.Selected := FPreviewButton.GradientColorStart;
  cbGradEnd.Selected := FPreviewButton.GradientColorEnd;
  cbbGradDir.ItemIndex := Ord(FPreviewButton.GradientDirection);
end;

procedure TFormDemo.LiveConfigChange(Sender: TObject);
begin
  if FUpdatingUI or (FPreviewButton = nil) then
    Exit;

  FUpdatingUI := True;
  try
    if cbbVariant.ItemIndex >= 0 then
      FPreviewButton.Variant := TFluiButtonVariant(cbbVariant.ItemIndex);
    if cbbShape.ItemIndex >= 0 then
      FPreviewButton.Shape := TFluiButtonShape(cbbShape.ItemIndex);

    FPreviewButton.Rounding := tbarRounding.Position;
    lbRounding.Caption := Format('Arredondamento: %d px', [tbarRounding.Position]);

    FPreviewButton.BorderWidth := tbarBorderWidth.Position * 0.5;
    lbBorderWidth.Caption := Format('Espessura Borda: %.1f px', [FPreviewButton.BorderWidth]);

    FPreviewButton.Caption := edtCaption.Text;
    FPreviewButton.LoadingText := edtLoadingText.Text;
    FPreviewButton.BadgeText := edtBadgeText.Text;

    if cbbGlyph.ItemIndex >= 0 then
      FPreviewButton.Glyph := TFluiButtonGlyph(cbbGlyph.ItemIndex);
    if cbbIconPos.ItemIndex >= 0 then
      FPreviewButton.Icon.Position := TFluiButtonIconPosition(cbbIconPos.ItemIndex);

    FPreviewButton.Icon.Size := tbarIconSize.Position;
    lbIconSize.Caption := Format('Tamanho Ícone: %d px', [tbarIconSize.Position]);

    FPreviewButton.Icon.Spacing := tbarIconSpacing.Position;
    lbIconSpacing.Caption := Format('Espaçamento: %d px', [tbarIconSpacing.Position]);

    FPreviewButton.Loading := chkLoading.Checked;
    FPreviewButton.Enabled := chkEnabled.Checked;
    FPreviewButton.ShowFocusRing := chkFocusRing.Checked;
    FPreviewButton.DropShadowEnabled := chkShadow.Checked;
    FPreviewButton.ShadowAlpha := Byte(tbarShadowAlpha.Position);
    lbShadowAlpha.Caption := Format('Opacidade da Sombra: %d', [tbarShadowAlpha.Position]);

    FPreviewButton.Motion.Enabled := chkMotionEnabled.Checked;
    FPreviewButton.Motion.BorderBeamEnabled := chkBorderBeam.Checked;
    FPreviewButton.Motion.BorderBeamOnHover := chkBeamOnHover.Checked;
    if cbbHoverEffect.ItemIndex >= 0 then
      FPreviewButton.Motion.HoverEffect := TFluiButtonHoverEffect(cbbHoverEffect.ItemIndex);
    if cbbClickEffect.ItemIndex >= 0 then
      FPreviewButton.Motion.ClickEffect := TFluiButtonClickEffect(cbbClickEffect.ItemIndex);

    if cbbGradDir.ItemIndex >= 0 then
      FPreviewButton.GradientDirection := TFluiGradientDirection(cbbGradDir.ItemIndex);

    if FPreviewButton.Icon.Position = bipTop then
    begin
      if FPreviewButton.Height < 58 then
        FPreviewButton.Height := 60;
      cbbSize.ItemIndex := Ord(FPreviewButton.Size);
    end;

    CenterHeroButton;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.cbbSizeChange(Sender: TObject);
begin
  if FUpdatingUI or (FPreviewButton = nil) then
    Exit;

  FUpdatingUI := True;
  try
    if cbbSize.ItemIndex >= 0 then
    begin
      FPreviewButton.Size := TFluiButtonSize(cbbSize.ItemIndex);
      if FPreviewButton.Size = bsCustom then
      begin
        FPreviewButton.Width := 260;
        FPreviewButton.Height := 52;
      end
      else if FPreviewButton.Size <> bsIcon then
      begin
        FPreviewButton.Width := 228;
      end;
      CenterHeroButton;
    end;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.ColorConfigChange(Sender: TObject);
begin
  if FUpdatingUI or (FPreviewButton = nil) then
    Exit;

  FPreviewButton.ButtonColor := cbButtonColor.Selected;
  FPreviewButton.TextColor := cbTextColor.Selected;
  FPreviewButton.BorderColor := cbBorderColor.Selected;
  FPreviewButton.HoverColor := cbHoverColor.Selected;
  FPreviewButton.PressedColor := cbPressedColor.Selected;
  FPreviewButton.FocusRingColor := cbFocusRingColor.Selected;
  FPreviewButton.BadgeColor := cbBadgeColor.Selected;
  FPreviewButton.BadgeTextColor := cbBadgeTextColor.Selected;
  FPreviewButton.GradientColorStart := cbGradStart.Selected;
  FPreviewButton.GradientColorEnd := cbGradEnd.Selected;
end;

procedure TFormDemo.btnLoadPictureClick(Sender: TObject);
begin
  if (FPreviewButton <> nil) and dlgOpenPicture.Execute then
  begin
    FPreviewButton.Icon.Picture.LoadFromFile(dlgOpenPicture.FileName);
    FPreviewButton.Icon.Visible := True;
    lbEventStatus.Caption := Format('Imagem carregada: %s', [ExtractFileName(dlgOpenPicture.FileName)]);
  end;
end;

procedure TFormDemo.btnClearPictureClick(Sender: TObject);
begin
  if FPreviewButton <> nil then
  begin
    FPreviewButton.Icon.Picture.Graphic := nil;
    lbEventStatus.Caption := 'Imagem personalizada removida (retornando ao ícone vetorial).';
  end;
end;

procedure TFormDemo.btnFocusPreviewClick(Sender: TObject);
begin
  if Assigned(FPreviewButton) and FPreviewButton.CanFocus then
  begin
    FPreviewButton.SetFocus;
    lbEventStatus.Caption := 'Foco ativo no Preview — pressione Space ou Enter para acionar!';
  end;
end;

procedure TFormDemo.btnSimulateLoadClick(Sender: TObject);
begin
  if FPreviewButton = nil then
    Exit;

  FPreviewButton.Loading := True;
  FUpdatingUI := True;
  try
    chkLoading.Checked := True;
  finally
    FUpdatingUI := False;
  end;
  lbEventStatus.Caption := 'Loading ativo no Preview (2s) — cliques bloqueados durante o carregamento...';
  tmrHeroLoad.Enabled := False;
  tmrHeroLoad.Enabled := True;
end;

procedure TFormDemo.btnResetColorsClick(Sender: TObject);
begin
  if FPreviewButton = nil then
    Exit;

  FPreviewButton.ResetCustomColors;
  FPreviewButton.FocusRingColor := FLUI_BLUE_600;
  FPreviewButton.GradientColorStart := FLUI_BLUE_600;
  FPreviewButton.GradientColorEnd := FLUI_VIOLET_600;

  FUpdatingUI := True;
  try
    SyncControlsFromPreview;
  finally
    FUpdatingUI := False;
  end;
  lbEventStatus.Caption := 'Cores personalizadas restauradas para o padrão da variante.';
end;

procedure TFormDemo.tmrHeroLoadTimer(Sender: TObject);
begin
  tmrHeroLoad.Enabled := False;
  if FPreviewButton <> nil then
  begin
    FPreviewButton.Loading := False;
    FUpdatingUI := True;
    try
      chkLoading.Checked := False;
    finally
      FUpdatingUI := False;
    end;
    lbEventStatus.Caption := 'Simulação de Loading concluída — botão interativo novamente!';
  end;
end;

procedure TFormDemo.tmrAsyncDemoTimer(Sender: TObject);
begin
  tmrAsyncDemo.Enabled := False;
  if FAsyncSaveButton <> nil then
  begin
    FAsyncSaveButton.Loading := False;
    lbEventStatus.Caption := 'Ação assíncrona concluída com sucesso após 2 segundos!';
  end;
end;

procedure TFormDemo.HandleButtonClick(Sender: TObject);
var
  LBtn: TFluiButton;
  LName: string;
begin
  Inc(FClickCount);
  lbClickCounter.Caption := Format('Cliques: %d', [FClickCount]);

  if Sender is TFluiButton then
  begin
    LBtn := TFluiButton(Sender);
    if LBtn.Caption <> '' then
      LName := LBtn.Caption
    else if LBtn.Hint <> '' then
      LName := LBtn.Hint
    else
      LName := 'TFluiButton';

    lbEventStatus.Caption := Format('OnClick (#%d): "%s"', [FClickCount, LName]);
  end;
end;

procedure TFormDemo.HandleAsyncSaveClick(Sender: TObject);
begin
  if (FAsyncSaveButton = nil) or FAsyncSaveButton.Loading then
    Exit;

  Inc(FClickCount);
  lbClickCounter.Caption := Format('Cliques: %d', [FClickCount]);
  FAsyncSaveButton.Loading := True;
  lbEventStatus.Caption := 'Salvando alterações (2s)... Cliques extras estão bloqueados!';
  tmrAsyncDemo.Enabled := False;
  tmrAsyncDemo.Enabled := True;
end;

end.
