unit FluiButton4D;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  Winapi.ActiveX,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.UITypes,
  System.Math,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.ExtCtrls,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ;

const
  FLUI_ZINC_950   = $000B0909; // #09090B
  FLUI_ZINC_900   = $001B1818; // #18181B
  FLUI_ZINC_800   = $002A2727; // #27272A
  FLUI_ZINC_700   = $00463F3F; // #3F3F46
  FLUI_ZINC_500   = $007A7171; // #71717A
  FLUI_ZINC_300   = $00D8D4D4; // #D4D4D8
  FLUI_ZINC_200   = $00E7E4E4; // #E4E4E7
  FLUI_ZINC_100   = $00F5F4F4; // #F4F4F5
  FLUI_ZINC_50    = $00FAFAFA; // #FAFAFA
  FLUI_BLUE_700   = $00D84E1D; // #1D4ED8
  FLUI_BLUE_600   = $00EB6325; // #2563EB
  FLUI_BLUE_100   = $00FEEADB; // #DBEAFE
  FLUI_BLUE_50    = $00FFF6EF; // #EFF6FF
  FLUI_RED_800    = $001B1B99; // #991B1B
  FLUI_RED_700    = $001C1CB9; // #B91C1C
  FLUI_RED_600    = $002626DC; // #DC2626
  FLUI_EMERALD    = $00699605; // #059669
  FLUI_VIOLET_600 = $00ED3A7C; // #7C3AED

  WM_FLUI_MOTION_CONFIG = WM_USER + 751;

type
  TFluiButtonVariant = (
    bvDefault,
    bvSecondary,
    bvOutline,
    bvGhost,
    bvDestructive,
    bvLink,
    bvSoft,
    bvGradient
  );

  TFluiButtonSize = (
    bsSmall,
    bsMedium,
    bsLarge,
    bsIcon,
    bsCustom
  );

  TFluiButtonShape = (
    bshRounded,
    bshPill,
    bshSquare
  );

  TFluiGradientDirection = (
    gdHorizontal,
    gdVertical,
    gdDiagonalTLBR,
    gdDiagonalBLTR
  );

  TFluiButtonIconPosition = (
    bipLeft,
    bipRight,
    bipTop,
    bipIconOnly
  );

  TFluiButtonGlyph = (
    bgNone,
    bgPlus,
    bgCheck,
    bgTrash,
    bgDownload,
    bgArrowRight,
    bgArrowLeft,
    bgSearch,
    bgSend,
    bgSettings,
    bgSparkles
  );

  TFluiButtonHoverEffect = (
    bheNone,
    bheLift,
    bheShimmer,
    bheSpotlight,
    bheBorderBeam
  );

  TFluiButtonClickEffect = (
    bceNone,
    bceRipple,
    bcePressBounce,
    bcePulse,
    bceBorderBeamBurst
  );

  TFluiButtonMotion = class(TPersistent)
  private
    FOwner: TPersistent;
    FEnabled: Boolean;
    FHoverEffect: TFluiButtonHoverEffect;
    FClickEffect: TFluiButtonClickEffect;
    FShimmerOnClick: Boolean;
    FBorderBeamEnabled: Boolean;
    FBorderBeamOnHover: Boolean;
    FBorderBeamColorStart: TColor;
    FBorderBeamColorEnd: TColor;
    FBorderBeamWidth: Single;
    FBorderBeamDurationMs: Integer;
    FRippleColor: TColor;
    FRippleAlpha: Byte;
    FOnChange: TNotifyEvent;
    procedure SetEnabled(const Value: Boolean);
    procedure SetHoverEffect(const Value: TFluiButtonHoverEffect);
    procedure SetClickEffect(const Value: TFluiButtonClickEffect);
    procedure SetShimmerOnClick(const Value: Boolean);
    procedure SetBorderBeamEnabled(const Value: Boolean);
    procedure SetBorderBeamOnHover(const Value: Boolean);
    procedure SetBorderBeamColorStart(const Value: TColor);
    procedure SetBorderBeamColorEnd(const Value: TColor);
    procedure SetBorderBeamWidth(const Value: Single);
    function IsBorderBeamWidthStored: Boolean;
    procedure SetBorderBeamDurationMs(const Value: Integer);
    procedure SetRippleColor(const Value: TColor);
    procedure SetRippleAlpha(const Value: Byte);
    procedure Changed;
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(AOwner: TPersistent);
    procedure Assign(Source: TPersistent); override;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  published
    property Enabled: Boolean read FEnabled write SetEnabled default True;
    property HoverEffect: TFluiButtonHoverEffect read FHoverEffect write SetHoverEffect default bheShimmer;
    property ClickEffect: TFluiButtonClickEffect read FClickEffect write SetClickEffect default bceRipple;
    property ShimmerOnClick: Boolean read FShimmerOnClick write SetShimmerOnClick default True;
    property BorderBeamEnabled: Boolean read FBorderBeamEnabled write SetBorderBeamEnabled default False;
    property BorderBeamOnHover: Boolean read FBorderBeamOnHover write SetBorderBeamOnHover default False;
    property BorderBeamColorStart: TColor read FBorderBeamColorStart write SetBorderBeamColorStart default FLUI_BLUE_600;
    property BorderBeamColorEnd: TColor read FBorderBeamColorEnd write SetBorderBeamColorEnd default FLUI_VIOLET_600;
    property BorderBeamWidth: Single read FBorderBeamWidth write SetBorderBeamWidth stored IsBorderBeamWidthStored;
    property BorderBeamDurationMs: Integer read FBorderBeamDurationMs write SetBorderBeamDurationMs default 2200;
    property RippleColor: TColor read FRippleColor write SetRippleColor default clWhite;
    property RippleAlpha: Byte read FRippleAlpha write SetRippleAlpha default 120;
  end;

  TFluiButtonIcon = class(TPersistent)
  private
    FOwner: TPersistent;
    FPicture: TPicture;
    FVisible: Boolean;
    FPosition: TFluiButtonIconPosition;
    FSize: Integer;
    FSpacing: Integer;
    FOnChange: TNotifyEvent;
    procedure SetPicture(const Value: TPicture);
    procedure SetVisible(const Value: Boolean);
    procedure SetPosition(const Value: TFluiButtonIconPosition);
    procedure SetSize(const Value: Integer);
    procedure SetSpacing(const Value: Integer);
    procedure PictureChanged(Sender: TObject);
    procedure Changed;
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(AOwner: TPersistent);
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  published
    property Picture: TPicture read FPicture write SetPicture;
    property Visible: Boolean read FVisible write SetVisible default True;
    property Position: TFluiButtonIconPosition read FPosition write SetPosition default bipLeft;
    property Size: Integer read FSize write SetSize default 16;
    property Spacing: Integer read FSpacing write SetSpacing default 8;
  end;

  TFluiButton = class(TCustomControl)
  private
    FVariant: TFluiButtonVariant;
    FSize: TFluiButtonSize;
    FShape: TFluiButtonShape;
    FRounding: Integer;
    FBorderWidth: Single;

    FButtonColor: TColor;
    FTextColor: TColor;
    FBorderColor: TColor;
    FHoverColor: TColor;
    FPressedColor: TColor;
    FFocusRingColor: TColor;
    FShowFocusRing: Boolean;
    FDropShadowEnabled: Boolean;
    FShadowAlpha: Byte;

    FGradientColorStart: TColor;
    FGradientColorEnd: TColor;
    FGradientDirection: TFluiGradientDirection;

    FIcon: TFluiButtonIcon;
    FGlyph: TFluiButtonGlyph;
    FMotion: TFluiButtonMotion;

    FMotionTimer: TTimer;
    FLastMotionTick: Cardinal;
    FMousePos: TPoint;
    FHasMousePos: Boolean;
    FLiftProgress: Single;
    FShimmerActive: Boolean;
    FShimmerStartTick: Cardinal;
    FRippleActive: Boolean;
    FRippleStartTick: Cardinal;
    FRippleOrigin: TGPPointF;
    FPulseActive: Boolean;
    FPulseStartTick: Cardinal;
    FBounceActive: Boolean;
    FBounceStartTick: Cardinal;
    FBeamPhase: Single;
    FBeamBurstActive: Boolean;
    FBeamBurstStartTick: Cardinal;

    FLoading: Boolean;
    FLoadingText: string;
    FSpinnerTimer: TTimer;
    FSpinnerAngle: Single;

    FBadgeText: string;
    FBadgeColor: TColor;
    FBadgeTextColor: TColor;

    FModalResult: TModalResult;
    FDefault: Boolean;
    FCancel: Boolean;

    FHovered: Boolean;
    FPressed: Boolean;
    FMouseDownCaptured: Boolean;
    FSpacePressed: Boolean;
    FUpdatingSize: Boolean;

    procedure SetVariant(const Value: TFluiButtonVariant);
    procedure SetSize(const Value: TFluiButtonSize);
    procedure SetShape(const Value: TFluiButtonShape);
    procedure SetRounding(const Value: Integer);
    procedure SetBorderWidth(const Value: Single);
    function IsBorderWidthStored: Boolean;

    procedure SetButtonColor(const Value: TColor);
    procedure SetTextColor(const Value: TColor);
    procedure SetBorderColor(const Value: TColor);
    procedure SetHoverColor(const Value: TColor);
    procedure SetPressedColor(const Value: TColor);
    procedure SetFocusRingColor(const Value: TColor);
    procedure SetShowFocusRing(const Value: Boolean);
    procedure SetDropShadowEnabled(const Value: Boolean);
    procedure SetShadowAlpha(const Value: Byte);

    procedure SetGradientColorStart(const Value: TColor);
    procedure SetGradientColorEnd(const Value: TColor);
    procedure SetGradientDirection(const Value: TFluiGradientDirection);

    procedure SetIcon(const Value: TFluiButtonIcon);
    procedure SetGlyph(const Value: TFluiButtonGlyph);
    procedure IconChanged(Sender: TObject);
    procedure SetMotion(const Value: TFluiButtonMotion);
    procedure MotionChanged(Sender: TObject);

    function IsBorderBeamActive: Boolean;
    procedure TriggerClickMotion(AX, AY: Single);
    procedure TriggerShimmerMotion;
    procedure TriggerBounceMotion;
    procedure EnsureMotionTimer;
    procedure UpdateMotionTimer;
    procedure MotionTimerTick(Sender: TObject);
    function PointOnRoundedRect(const ARect: TGPRectF; ARadius, AFraction: Single): TGPPointF;
    function LerpGDIPColor(AColorA, AColorB: TColor; AT: Single; AAlpha: Byte): TGPColor;
    procedure DrawMotionOverlay(AGraphics: TGPGraphics; const ABodyRect: TGPRectF;
      ARadius, AOpacity: Single; AIsDarkFill: Boolean);
    procedure DrawBorderBeam(AGraphics: TGPGraphics; const ABodyRect: TGPRectF;
      ARadius, AOpacity: Single);
    procedure DrawClickPulse(AGraphics: TGPGraphics; const ABodyRect: TGPRectF;
      ARadius, AOpacity: Single);

    procedure SetLoading(const Value: Boolean);
    procedure SetLoadingText(const Value: string);
    procedure UpdateSpinnerTimer;
    procedure SpinnerTimerTick(Sender: TObject);

    procedure SetBadgeText(const Value: string);
    procedure SetBadgeColor(const Value: TColor);
    procedure SetBadgeTextColor(const Value: TColor);

    procedure SetDefault(const Value: Boolean);
    procedure SetCancel(const Value: Boolean);

    procedure ApplySizePreset;
    function GetEffectiveRadius(const ARect: TGPRectF): Single;
    function CreateRoundedRectPath(const ARect: TGPRectF; ARadius: Single): TGPGraphicsPath;
    function CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
    function GetGDIPlusFontStyle(AStyle: TFontStyles): Integer;
    function ColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;
    function AdjustBrightness(AColor: TColor; ADelta: Integer): TColor;
    function IsDarkColor(AColor: TColor): Boolean;

    procedure ResolveColors(out AHasFill: Boolean; out AFillColor: TColor;
      out AUseGradient: Boolean; out AGradStart, AGradEnd: TColor;
      out AHasBorder: Boolean; out ABorderColor: TColor;
      out ATextColor: TColor; out AUnderline: Boolean);
    procedure ResolveBadgeColors(ATextColor: TColor; out ABgColor, AFgColor: TColor);

    procedure DrawDropShadow(AGraphics: TGPGraphics; const ABodyRect: TGPRectF;
      ARadius, AOpacity: Single);
    procedure DrawFocusRing(AGraphics: TGPGraphics; const ABodyRect: TGPRectF;
      ARadius, AOpacity: Single);
    procedure DrawSpinner(AGraphics: TGPGraphics; const ARect: TGPRectF;
      AColor: TColor; AOpacity: Single);
    procedure DrawVectorGlyph(AGraphics: TGPGraphics; AGlyph: TFluiButtonGlyph;
      const ARect: TGPRectF; AColor: TColor; AOpacity: Single);
    procedure DrawCustomPicture(AGraphics: TGPGraphics; const ARect: TGPRectF;
      AOpacity: Single);
    procedure DrawBadgePill(AGraphics: TGPGraphics; const ARect: TGPRectF;
      const AText: string; ABgColor, AFgColor: TColor; AOpacity: Single);
    function HasActivePicture: Boolean;
    function HasVisualIcon: Boolean;
  protected
    procedure Loaded; override;
    procedure Paint; override;
    procedure Resize; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyUp(var Key: Word; Shift: TShiftState); override;
    procedure DoEnter; override;
    procedure DoExit; override;

    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure CMDialogKey(var Message: TCMDialogKey); message CM_DIALOGKEY;
    procedure CMDialogChar(var Message: TCMDialogChar); message CM_DIALOGCHAR;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure WMSetCursor(var Message: TWMSetCursor); message WM_SETCURSOR;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMFluiMotionConfig(var Message: TMessage); message WM_FLUI_MOTION_CONFIG;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Click; override;
    procedure ResetCustomColors;
  published
    property Variant: TFluiButtonVariant read FVariant write SetVariant default bvDefault;
    property Size: TFluiButtonSize read FSize write SetSize default bsMedium;
    property Shape: TFluiButtonShape read FShape write SetShape default bshRounded;
    property Rounding: Integer read FRounding write SetRounding default 8;
    property BorderWidth: Single read FBorderWidth write SetBorderWidth stored IsBorderWidthStored;

    property ButtonColor: TColor read FButtonColor write SetButtonColor default clNone;
    property TextColor: TColor read FTextColor write SetTextColor default clNone;
    property BorderColor: TColor read FBorderColor write SetBorderColor default clNone;
    property HoverColor: TColor read FHoverColor write SetHoverColor default clNone;
    property PressedColor: TColor read FPressedColor write SetPressedColor default clNone;
    property FocusRingColor: TColor read FFocusRingColor write SetFocusRingColor default FLUI_BLUE_600;
    property ShowFocusRing: Boolean read FShowFocusRing write SetShowFocusRing default True;
    property DropShadowEnabled: Boolean read FDropShadowEnabled write SetDropShadowEnabled default True;
    property ShadowAlpha: Byte read FShadowAlpha write SetShadowAlpha default 32;

    property GradientColorStart: TColor read FGradientColorStart write SetGradientColorStart default FLUI_BLUE_600;
    property GradientColorEnd: TColor read FGradientColorEnd write SetGradientColorEnd default FLUI_VIOLET_600;
    property GradientDirection: TFluiGradientDirection read FGradientDirection write SetGradientDirection default gdHorizontal;

    property Icon: TFluiButtonIcon read FIcon write SetIcon;
    property Glyph: TFluiButtonGlyph read FGlyph write SetGlyph default bgNone;
    property Motion: TFluiButtonMotion read FMotion write SetMotion;

    property Loading: Boolean read FLoading write SetLoading default False;
    property LoadingText: string read FLoadingText write SetLoadingText;

    property BadgeText: string read FBadgeText write SetBadgeText;
    property BadgeColor: TColor read FBadgeColor write SetBadgeColor default clNone;
    property BadgeTextColor: TColor read FBadgeTextColor write SetBadgeTextColor default clNone;

    property ModalResult: TModalResult read FModalResult write FModalResult default mrNone;
    property Default: Boolean read FDefault write SetDefault default False;
    property Cancel: Boolean read FCancel write SetCancel default False;

    property Action;
    property Align;
    property Anchors;
    property Caption;
    property Color;
    property Constraints;
    property Cursor default crHandPoint;
    property Enabled;
    property Font;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop default True;
    property Visible;

    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
  end;

procedure Register;

implementation

function ClampByte(AValue: Integer): Byte;
begin
  if AValue < 0 then
    Result := 0
  else if AValue > 255 then
    Result := 255
  else
    Result := Byte(AValue);
end;

{ TFluiButtonIcon }

constructor TFluiButtonIcon.Create(AOwner: TPersistent);
begin
  inherited Create;
  FOwner := AOwner;
  FPicture := TPicture.Create;
  FPicture.OnChange := PictureChanged;
  FVisible := True;
  FPosition := bipLeft;
  FSize := 16;
  FSpacing := 8;
end;

destructor TFluiButtonIcon.Destroy;
begin
  FPicture.Free;
  inherited Destroy;
end;

function TFluiButtonIcon.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

procedure TFluiButtonIcon.Assign(Source: TPersistent);
var
  LSrc: TFluiButtonIcon;
begin
  if Source is TFluiButtonIcon then
  begin
    LSrc := TFluiButtonIcon(Source);
    FPicture.Assign(LSrc.FPicture);
    FVisible := LSrc.FVisible;
    FPosition := LSrc.FPosition;
    FSize := LSrc.FSize;
    FSpacing := LSrc.FSpacing;
    Changed;
  end
  else
    inherited Assign(Source);
end;

procedure TFluiButtonIcon.Changed;
begin
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TFluiButtonIcon.PictureChanged(Sender: TObject);
begin
  Changed;
end;

procedure TFluiButtonIcon.SetPicture(const Value: TPicture);
begin
  FPicture.Assign(Value);
end;

procedure TFluiButtonIcon.SetVisible(const Value: Boolean);
begin
  if FVisible <> Value then
  begin
    FVisible := Value;
    Changed;
  end;
end;

procedure TFluiButtonIcon.SetPosition(const Value: TFluiButtonIconPosition);
begin
  if FPosition <> Value then
  begin
    FPosition := Value;
    Changed;
  end;
end;

procedure TFluiButtonIcon.SetSize(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := Max(8, Min(64, Value));
  if FSize <> LClamped then
  begin
    FSize := LClamped;
    Changed;
  end;
end;

procedure TFluiButtonIcon.SetSpacing(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := Max(0, Min(32, Value));
  if FSpacing <> LClamped then
  begin
    FSpacing := LClamped;
    Changed;
  end;
end;

{ TFluiButtonMotion }

constructor TFluiButtonMotion.Create(AOwner: TPersistent);
begin
  inherited Create;
  FOwner := AOwner;
  FEnabled := True;
  FHoverEffect := bheShimmer;
  FClickEffect := bceRipple;
  FShimmerOnClick := True;
  FBorderBeamEnabled := False;
  FBorderBeamOnHover := False;
  FBorderBeamColorStart := FLUI_BLUE_600;
  FBorderBeamColorEnd := FLUI_VIOLET_600;
  FBorderBeamWidth := 2.2;
  FBorderBeamDurationMs := 2200;
  FRippleColor := clWhite;
  FRippleAlpha := 120;
end;

function TFluiButtonMotion.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

procedure TFluiButtonMotion.Assign(Source: TPersistent);
var
  LSrc: TFluiButtonMotion;
begin
  if Source is TFluiButtonMotion then
  begin
    LSrc := TFluiButtonMotion(Source);
    FEnabled := LSrc.FEnabled;
    FHoverEffect := LSrc.FHoverEffect;
    FClickEffect := LSrc.FClickEffect;
    FShimmerOnClick := LSrc.FShimmerOnClick;
    FBorderBeamEnabled := LSrc.FBorderBeamEnabled;
    FBorderBeamOnHover := LSrc.FBorderBeamOnHover;
    FBorderBeamColorStart := LSrc.FBorderBeamColorStart;
    FBorderBeamColorEnd := LSrc.FBorderBeamColorEnd;
    FBorderBeamWidth := LSrc.FBorderBeamWidth;
    FBorderBeamDurationMs := LSrc.FBorderBeamDurationMs;
    FRippleColor := LSrc.FRippleColor;
    FRippleAlpha := LSrc.FRippleAlpha;
    Changed;
  end
  else
    inherited Assign(Source);
end;

procedure TFluiButtonMotion.Changed;
begin
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TFluiButtonMotion.SetEnabled(const Value: Boolean);
begin
  if FEnabled <> Value then
  begin
    FEnabled := Value;
    Changed;
  end;
end;

procedure TFluiButtonMotion.SetHoverEffect(const Value: TFluiButtonHoverEffect);
begin
  if FHoverEffect <> Value then
  begin
    FHoverEffect := Value;
    Changed;
  end;
end;

procedure TFluiButtonMotion.SetClickEffect(const Value: TFluiButtonClickEffect);
begin
  if FClickEffect <> Value then
  begin
    FClickEffect := Value;
    Changed;
  end;
end;

procedure TFluiButtonMotion.SetShimmerOnClick(const Value: Boolean);
begin
  if FShimmerOnClick <> Value then
  begin
    FShimmerOnClick := Value;
    Changed;
  end;
end;

procedure TFluiButtonMotion.SetBorderBeamEnabled(const Value: Boolean);
begin
  if FBorderBeamEnabled <> Value then
  begin
    FBorderBeamEnabled := Value;
    Changed;
  end;
end;

procedure TFluiButtonMotion.SetBorderBeamOnHover(const Value: Boolean);
begin
  if FBorderBeamOnHover <> Value then
  begin
    FBorderBeamOnHover := Value;
    Changed;
  end;
end;

procedure TFluiButtonMotion.SetBorderBeamColorStart(const Value: TColor);
begin
  if FBorderBeamColorStart <> Value then
  begin
    FBorderBeamColorStart := Value;
    Changed;
  end;
end;

procedure TFluiButtonMotion.SetBorderBeamColorEnd(const Value: TColor);
begin
  if FBorderBeamColorEnd <> Value then
  begin
    FBorderBeamColorEnd := Value;
    Changed;
  end;
end;

procedure TFluiButtonMotion.SetBorderBeamWidth(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := Max(0.5, Min(6.0, Value));
  if Abs(FBorderBeamWidth - LClamped) > 0.001 then
  begin
    FBorderBeamWidth := LClamped;
    Changed;
  end;
end;

function TFluiButtonMotion.IsBorderBeamWidthStored: Boolean;
begin
  Result := Abs(FBorderBeamWidth - 2.2) > 0.001;
end;

procedure TFluiButtonMotion.SetBorderBeamDurationMs(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := Max(300, Min(15000, Value));
  if FBorderBeamDurationMs <> LClamped then
  begin
    FBorderBeamDurationMs := LClamped;
    Changed;
  end;
end;

procedure TFluiButtonMotion.SetRippleColor(const Value: TColor);
begin
  if FRippleColor <> Value then
  begin
    FRippleColor := Value;
    Changed;
  end;
end;

procedure TFluiButtonMotion.SetRippleAlpha(const Value: Byte);
begin
  if FRippleAlpha <> Value then
  begin
    FRippleAlpha := Value;
    Changed;
  end;
end;

{ TFluiButton }

constructor TFluiButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := [csCaptureMouse, csDoubleClicks, csSetCaption, csOpaque, csReplicatable];
  DoubleBuffered := True;
  ParentColor := True;
  TabStop := True;
  Cursor := crHandPoint;

  Font.Name := 'Google Sans';
  Font.Size := 10;
  Font.Style := [fsBold];
  Font.Color := FLUI_ZINC_900;

  FVariant := bvDefault;
  FSize := bsMedium;
  FShape := bshRounded;
  FRounding := 8;
  FBorderWidth := 1.0;

  FButtonColor := clNone;
  FTextColor := clNone;
  FBorderColor := clNone;
  FHoverColor := clNone;
  FPressedColor := clNone;
  FFocusRingColor := FLUI_BLUE_600;
  FShowFocusRing := True;
  FDropShadowEnabled := True;
  FShadowAlpha := 32;

  FGradientColorStart := FLUI_BLUE_600;
  FGradientColorEnd := FLUI_VIOLET_600;
  FGradientDirection := gdHorizontal;

  FIcon := TFluiButtonIcon.Create(Self);
  FIcon.OnChange := IconChanged;
  FGlyph := bgNone;

  FMotion := TFluiButtonMotion.Create(Self);
  FMotion.OnChange := MotionChanged;
  FMotionTimer := nil;
  FLastMotionTick := GetTickCount;
  FMousePos := Point(0, 0);
  FHasMousePos := False;
  FLiftProgress := 0.0;
  FShimmerActive := False;
  FShimmerStartTick := 0;
  FRippleActive := False;
  FRippleStartTick := 0;
  FRippleOrigin := MakePoint(0.0, 0.0);
  FPulseActive := False;
  FPulseStartTick := 0;
  FBounceActive := False;
  FBounceStartTick := 0;
  FBeamPhase := 0.22;
  FBeamBurstActive := False;
  FBeamBurstStartTick := 0;

  FLoading := False;
  FLoadingText := '';
  FSpinnerTimer := nil;
  FSpinnerAngle := 0.0;

  FBadgeText := '';
  FBadgeColor := clNone;
  FBadgeTextColor := clNone;

  FModalResult := mrNone;
  FDefault := False;
  FCancel := False;

  FHovered := False;
  FPressed := False;
  FMouseDownCaptured := False;
  FSpacePressed := False;
  FUpdatingSize := False;

  Width := 148;
  Height := 38;
end;

destructor TFluiButton.Destroy;
begin
  FreeAndNil(FMotionTimer);
  FreeAndNil(FSpinnerTimer);
  FreeAndNil(FMotion);
  FreeAndNil(FIcon);
  inherited Destroy;
end;

procedure TFluiButton.Loaded;
begin
  inherited Loaded;
  UpdateSpinnerTimer;
  UpdateMotionTimer;
  Invalidate;
end;

procedure TFluiButton.ResetCustomColors;
begin
  FButtonColor := clNone;
  FTextColor := clNone;
  FBorderColor := clNone;
  FHoverColor := clNone;
  FPressedColor := clNone;
  FBadgeColor := clNone;
  FBadgeTextColor := clNone;
  Invalidate;
end;

procedure TFluiButton.ApplySizePreset;
begin
  if csLoading in ComponentState then
    Exit;

  FUpdatingSize := True;
  try
    case FSize of
      bsSmall:
        begin
          Height := 32;
          if Width < 64 then
            Width := 110;
        end;
      bsMedium:
        begin
          Height := 38;
          if Width < 72 then
            Width := 148;
        end;
      bsLarge:
        begin
          Height := 44;
          if Width < 88 then
            Width := 172;
        end;
      bsIcon:
        begin
          Width := 38;
          Height := 38;
        end;
      bsCustom:
        ;
    end;
  finally
    FUpdatingSize := False;
  end;
end;

procedure TFluiButton.SetVariant(const Value: TFluiButtonVariant);
begin
  if FVariant <> Value then
  begin
    FVariant := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetSize(const Value: TFluiButtonSize);
begin
  if FSize <> Value then
  begin
    FSize := Value;
    ApplySizePreset;
    Invalidate;
  end;
end;

procedure TFluiButton.SetShape(const Value: TFluiButtonShape);
begin
  if FShape <> Value then
  begin
    FShape := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetRounding(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := Max(0, Min(64, Value));
  if FRounding <> LClamped then
  begin
    FRounding := LClamped;
    Invalidate;
  end;
end;

procedure TFluiButton.SetBorderWidth(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := Max(0.0, Min(6.0, Value));
  if Abs(FBorderWidth - LClamped) > 0.001 then
  begin
    FBorderWidth := LClamped;
    Invalidate;
  end;
end;

function TFluiButton.IsBorderWidthStored: Boolean;
begin
  Result := Abs(FBorderWidth - 1.0) > 0.001;
end;

procedure TFluiButton.SetButtonColor(const Value: TColor);
begin
  if FButtonColor <> Value then
  begin
    FButtonColor := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetTextColor(const Value: TColor);
begin
  if FTextColor <> Value then
  begin
    FTextColor := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetBorderColor(const Value: TColor);
begin
  if FBorderColor <> Value then
  begin
    FBorderColor := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetHoverColor(const Value: TColor);
begin
  if FHoverColor <> Value then
  begin
    FHoverColor := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetPressedColor(const Value: TColor);
begin
  if FPressedColor <> Value then
  begin
    FPressedColor := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetFocusRingColor(const Value: TColor);
begin
  if FFocusRingColor <> Value then
  begin
    FFocusRingColor := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetShowFocusRing(const Value: Boolean);
begin
  if FShowFocusRing <> Value then
  begin
    FShowFocusRing := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetDropShadowEnabled(const Value: Boolean);
begin
  if FDropShadowEnabled <> Value then
  begin
    FDropShadowEnabled := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetShadowAlpha(const Value: Byte);
begin
  if FShadowAlpha <> Value then
  begin
    FShadowAlpha := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetGradientColorStart(const Value: TColor);
begin
  if FGradientColorStart <> Value then
  begin
    FGradientColorStart := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetGradientColorEnd(const Value: TColor);
begin
  if FGradientColorEnd <> Value then
  begin
    FGradientColorEnd := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetGradientDirection(const Value: TFluiGradientDirection);
begin
  if FGradientDirection <> Value then
  begin
    FGradientDirection := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetIcon(const Value: TFluiButtonIcon);
begin
  FIcon.Assign(Value);
end;

procedure TFluiButton.SetGlyph(const Value: TFluiButtonGlyph);
begin
  if FGlyph <> Value then
  begin
    FGlyph := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.IconChanged(Sender: TObject);
begin
  Invalidate;
end;

procedure TFluiButton.SetMotion(const Value: TFluiButtonMotion);
begin
  FMotion.Assign(Value);
end;

procedure TFluiButton.MotionChanged(Sender: TObject);
begin
  if not FMotion.Enabled then
  begin
    FLiftProgress := 0.0;
    FShimmerActive := False;
    FRippleActive := False;
    FPulseActive := False;
    FBounceActive := False;
    FBeamBurstActive := False;
  end;
  UpdateMotionTimer;
  Invalidate;
end;

function TFluiButton.IsBorderBeamActive: Boolean;
begin
  if csDesigning in ComponentState then
  begin
    Result := FMotion.Enabled and FMotion.BorderBeamEnabled and (not FMotion.BorderBeamOnHover);
    Exit;
  end;

  Result := FMotion.Enabled and Enabled and (not FLoading) and
    (
      FBeamBurstActive or
      (FMotion.BorderBeamEnabled and (not FMotion.BorderBeamOnHover)) or
      ((FMotion.BorderBeamEnabled or (FMotion.HoverEffect = bheBorderBeam)) and FHovered)
    );
end;

procedure TFluiButton.TriggerClickMotion(AX, AY: Single);
begin
  if (not FMotion.Enabled) or (not Enabled) or FLoading or
     (csDesigning in ComponentState) then
    Exit;

  case FMotion.ClickEffect of
    bceRipple:
      begin
        FRippleOrigin := MakePoint(AX, AY);
        FRippleStartTick := GetTickCount;
        FRippleActive := True;
        if FMotion.ShimmerOnClick then
        begin
          FShimmerStartTick := GetTickCount;
          FShimmerActive := True;
        end;
      end;
    bcePulse:
      begin
        FPulseStartTick := GetTickCount;
        FPulseActive := True;
      end;
    bcePressBounce:
      begin
        FBounceActive := False;
      end;
    bceBorderBeamBurst:
      begin
        FRippleOrigin := MakePoint(AX, AY);
        FRippleStartTick := GetTickCount;
        FRippleActive := True;
        FBeamBurstStartTick := GetTickCount;
        FBeamBurstActive := True;
        if FMotion.ShimmerOnClick then
        begin
          FShimmerStartTick := GetTickCount;
          FShimmerActive := True;
        end;
      end;
  end;
  UpdateMotionTimer;
end;

procedure TFluiButton.TriggerShimmerMotion;
begin
  if (not FMotion.Enabled) or (not Enabled) or FLoading or
     (csDesigning in ComponentState) then
    Exit;

  if FMotion.HoverEffect = bheShimmer then
  begin
    FShimmerStartTick := GetTickCount;
    FShimmerActive := True;
    UpdateMotionTimer;
  end;
end;

procedure TFluiButton.TriggerBounceMotion;
begin
  if (not FMotion.Enabled) or (not Enabled) or FLoading or
     (csDesigning in ComponentState) then
    Exit;

  if FMotion.ClickEffect = bcePressBounce then
  begin
    FBounceStartTick := GetTickCount;
    FBounceActive := True;
    UpdateMotionTimer;
  end;
end;

procedure TFluiButton.EnsureMotionTimer;
begin
  if csDesigning in ComponentState then
    Exit;

  if FMotionTimer = nil then
  begin
    FMotionTimer := TTimer.Create(nil);
    FMotionTimer.Interval := 16;
    FMotionTimer.OnTimer := MotionTimerTick;
  end;
end;

procedure TFluiButton.UpdateMotionTimer;
var
  LTargetLift: Single;
  LNeedsLift: Boolean;
  LNeedsTimer: Boolean;
begin
  if csDesigning in ComponentState then
  begin
    if Assigned(FMotionTimer) then
      FMotionTimer.Enabled := False;
    Exit;
  end;

  if FMotion.Enabled and (FMotion.HoverEffect = bheLift) and FHovered and Enabled and (not FLoading) then
    LTargetLift := 1.0
  else
    LTargetLift := 0.0;

  LNeedsLift := Abs(FLiftProgress - LTargetLift) > 0.01;
  LNeedsTimer := FMotion.Enabled and
    (LNeedsLift or FShimmerActive or FRippleActive or FPulseActive or FBounceActive or FBeamBurstActive or IsBorderBeamActive);

  if LNeedsTimer then
  begin
    EnsureMotionTimer;
    if Assigned(FMotionTimer) and (not FMotionTimer.Enabled) then
    begin
      FLastMotionTick := GetTickCount;
      FMotionTimer.Enabled := True;
    end;
  end
  else if Assigned(FMotionTimer) then
  begin
    FMotionTimer.Enabled := False;
  end;
end;

procedure TFluiButton.MotionTimerTick(Sender: TObject);
const
  SHIMMER_DURATION_MS = 520.0;
  RIPPLE_DURATION_MS  = 440.0;
  PULSE_DURATION_MS   = 400.0;
  BOUNCE_DURATION_MS  = 260.0;
var
  LNow: Cardinal;
  LDeltaMs: Single;
  LTargetLift: Single;
begin
  LNow := GetTickCount;
  LDeltaMs := Min(64.0, Max(1.0, Single(LNow - FLastMotionTick)));
  FLastMotionTick := LNow;

  // Lift interpolation
  if FMotion.Enabled and (FMotion.HoverEffect = bheLift) and FHovered and Enabled and (not FLoading) then
    LTargetLift := 1.0
  else
    LTargetLift := 0.0;

  if Abs(FLiftProgress - LTargetLift) > 0.01 then
    FLiftProgress := FLiftProgress + (LTargetLift - FLiftProgress) * 0.25
  else
    FLiftProgress := LTargetLift;

  // Shimmer completion
  if FShimmerActive and (Single(LNow - FShimmerStartTick) >= SHIMMER_DURATION_MS) then
    FShimmerActive := False;

  // Ripple completion
  if FRippleActive and (Single(LNow - FRippleStartTick) >= RIPPLE_DURATION_MS) then
    FRippleActive := False;

  // Pulse completion
  if FPulseActive and (Single(LNow - FPulseStartTick) >= PULSE_DURATION_MS) then
    FPulseActive := False;

  // PressBounce completion
  if FBounceActive and (Single(LNow - FBounceStartTick) >= BOUNCE_DURATION_MS) then
    FBounceActive := False;

  // BorderBeam Burst completion
  if FBeamBurstActive and (Single(LNow - FBeamBurstStartTick) >= Max(650.0, FMotion.BorderBeamDurationMs * 0.65)) then
    FBeamBurstActive := False;

  // Continuous / Hover / Burst BorderBeam phase advance
  if IsBorderBeamActive then
  begin
    if FBeamBurstActive then
      FBeamPhase := FBeamPhase + (LDeltaMs / Max(450.0, FMotion.BorderBeamDurationMs * 0.65))
    else
      FBeamPhase := FBeamPhase + (LDeltaMs / Max(300, FMotion.BorderBeamDurationMs));
    if FBeamPhase >= 1.0 then
      FBeamPhase := FBeamPhase - Trunc(FBeamPhase);
  end;

  UpdateMotionTimer;
  if Visible and HandleAllocated then
    Invalidate;
end;

function TFluiButton.PointOnRoundedRect(const ARect: TGPRectF;
  ARadius, AFraction: Single): TGPPointF;
var
  LR: Single;
  LW, LH: Single;
  LTop, LRight, LArc, LPerim: Single;
  LD: Single;
  LAngle: Single;
  LFrac: Single;
begin
  LW := Max(1.0, ARect.Width);
  LH := Max(1.0, ARect.Height);
  LR := Max(0.0, Min(ARadius, Min(LW, LH) * 0.5));

  LTop := Max(0.0, LW - 2.0 * LR);
  LRight := Max(0.0, LH - 2.0 * LR);
  LArc := (Pi * 0.5) * LR;
  LPerim := Max(1.0, 2.0 * LTop + 2.0 * LRight + 4.0 * LArc);

  LFrac := AFraction - Floor(AFraction);
  LD := LFrac * LPerim;

  if LD < LTop then
    Result := MakePoint(ARect.X + LR + LD, ARect.Y)
  else
  begin
    LD := LD - LTop;
    if LD < LArc then
    begin
      LAngle := -Pi * 0.5 + (LD / Max(0.001, LArc)) * (Pi * 0.5);
      Result := MakePoint(ARect.X + LW - LR + Cos(LAngle) * LR, ARect.Y + LR + Sin(LAngle) * LR);
    end
    else
    begin
      LD := LD - LArc;
      if LD < LRight then
        Result := MakePoint(ARect.X + LW, ARect.Y + LR + LD)
      else
      begin
        LD := LD - LRight;
        if LD < LArc then
        begin
          LAngle := (LD / Max(0.001, LArc)) * (Pi * 0.5);
          Result := MakePoint(ARect.X + LW - LR + Cos(LAngle) * LR, ARect.Y + LH - LR + Sin(LAngle) * LR);
        end
        else
        begin
          LD := LD - LArc;
          if LD < LTop then
            Result := MakePoint(ARect.X + LW - LR - LD, ARect.Y + LH)
          else
          begin
            LD := LD - LTop;
            if LD < LArc then
            begin
              LAngle := Pi * 0.5 + (LD / Max(0.001, LArc)) * (Pi * 0.5);
              Result := MakePoint(ARect.X + LR + Cos(LAngle) * LR, ARect.Y + LH - LR + Sin(LAngle) * LR);
            end
            else
            begin
              LD := LD - LArc;
              if LD < LRight then
                Result := MakePoint(ARect.X, ARect.Y + LH - LR - LD)
              else
              begin
                LD := LD - LRight;
                LAngle := Pi + (LD / Max(0.001, LArc)) * (Pi * 0.5);
                Result := MakePoint(ARect.X + LR + Cos(LAngle) * LR, ARect.Y + LR + Sin(LAngle) * LR);
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;

function TFluiButton.LerpGDIPColor(AColorA, AColorB: TColor; AT: Single;
  AAlpha: Byte): TGPColor;
var
  LC1, LC2: COLORREF;
  LT: Single;
  R, G, B: Byte;
begin
  LT := Max(0.0, Min(1.0, AT));
  LC1 := ColorToRGB(AColorA);
  LC2 := ColorToRGB(AColorB);
  R := ClampByte(Round(GetRValue(LC1) + (GetRValue(LC2) - GetRValue(LC1)) * LT));
  G := ClampByte(Round(GetGValue(LC1) + (GetGValue(LC2) - GetGValue(LC1)) * LT));
  B := ClampByte(Round(GetBValue(LC1) + (GetBValue(LC2) - GetBValue(LC1)) * LT));
  Result := MakeColor(AAlpha, R, G, B);
end;

procedure TFluiButton.DrawMotionOverlay(AGraphics: TGPGraphics;
  const ABodyRect: TGPRectF; ARadius, AOpacity: Single; AIsDarkFill: Boolean);
const
  SHIMMER_DURATION_MS = 520.0;
  RIPPLE_DURATION_MS  = 440.0;
var
  LClipPath: TGPGraphicsPath;
  LNow: Cardinal;
  LProgress, LEased: Single;
  LBandX, LBandW: Single;
  LShimmerBrush: TGPLinearGradientBrush;
  LShimmerColors: array[0..2] of TGPColor;
  LShimmerPos: array[0..2] of Single;
  LMaxR, LCurR: Single;
  LRippleAlpha: Byte;
  LRippleBrush: TGPSolidBrush;
  LRipplePen: TGPPen;
  LSpotR: Single;
  LSpotPath: TGPGraphicsPath;
  LSpotBrush: TGPPathGradientBrush;
  LSpotSurround: array[0..0] of TGPColor;
  LSpotCount: Integer;
  LSpotCol: TColor;
  LSpotAlpha: Byte;
begin
  if (not FMotion.Enabled) or (FVariant = bvLink) then
    Exit;
  if (not FShimmerActive) and (not FRippleActive) and
     (not ((FMotion.HoverEffect = bheSpotlight) and FHovered and FHasMousePos and Enabled and (not FLoading))) then
    Exit;

  LNow := GetTickCount;
  LClipPath := CreateRoundedRectPath(ABodyRect, ARadius);
  try
    AGraphics.SetClip(LClipPath);
    try
      // Hover Spotlight radial glow following mouse cursor
      if (FMotion.HoverEffect = bheSpotlight) and FHovered and FHasMousePos and Enabled and (not FLoading) then
      begin
        LSpotR := Max(42.0, Max(ABodyRect.Width, ABodyRect.Height) * 0.65);
        LSpotPath := TGPGraphicsPath.Create;
        try
          LSpotPath.AddEllipse(
            FMousePos.X - LSpotR,
            FMousePos.Y - LSpotR,
            LSpotR * 2.0,
            LSpotR * 2.0
          );
          LSpotBrush := TGPPathGradientBrush.Create(LSpotPath);
          try
            if AIsDarkFill then
            begin
              LSpotCol := clWhite;
              LSpotAlpha := ClampByte(Round(58.0 * AOpacity));
            end
            else
            begin
              LSpotCol := FLUI_BLUE_600;
              LSpotAlpha := ClampByte(Round(36.0 * AOpacity));
            end;
            LSpotBrush.SetCenterColor(ColorToGDIP(LSpotCol, LSpotAlpha));
            LSpotSurround[0] := ColorToGDIP(LSpotCol, 0);
            LSpotCount := 1;
            LSpotBrush.SetSurroundColors(@LSpotSurround[0], LSpotCount);
            AGraphics.FillPath(LSpotBrush, LSpotPath);
          finally
            LSpotBrush.Free;
          end;
        finally
          LSpotPath.Free;
        end;
      end;

      // Hover / Click Shimmer sweeping diagonal sheen
      if FShimmerActive then
      begin
        LProgress := Min(1.0, Single(LNow - FShimmerStartTick) / SHIMMER_DURATION_MS);
        LEased := 1.0 - Power(1.0 - LProgress, 2.0);
        LBandW := Max(52.0, ABodyRect.Width * 0.45);
        LBandX := ABodyRect.X - LBandW + (ABodyRect.Width + LBandW * 2.0) * LEased;

        LShimmerBrush := TGPLinearGradientBrush.Create(
          MakePoint(LBandX, ABodyRect.Y),
          MakePoint(LBandX + LBandW, ABodyRect.Y + ABodyRect.Height * 0.55),
          MakeColor(0, 255, 255, 255),
          MakeColor(0, 255, 255, 255)
        );
        try
          LShimmerColors[0] := MakeColor(0, 255, 255, 255);
          if AIsDarkFill then
            LShimmerColors[1] := MakeColor(ClampByte(Round(132.0 * (1.0 - LProgress * 0.25) * AOpacity)), 255, 255, 255)
          else
            LShimmerColors[1] := MakeColor(ClampByte(Round(150.0 * (1.0 - LProgress * 0.25) * AOpacity)), 255, 255, 255);
          LShimmerColors[2] := MakeColor(0, 255, 255, 255);
          LShimmerPos[0] := 0.0;
          LShimmerPos[1] := 0.5;
          LShimmerPos[2] := 1.0;
          LShimmerBrush.SetInterpolationColors(@LShimmerColors[0], @LShimmerPos[0], 3);
          AGraphics.FillPath(LShimmerBrush, LClipPath);
        finally
          LShimmerBrush.Free;
        end;
      end;

      // Click Ripple radiating from exact click coordinates (fill + crisp outer ring)
      if FRippleActive then
      begin
        LProgress := Min(1.0, Single(LNow - FRippleStartTick) / RIPPLE_DURATION_MS);
        LEased := 1.0 - Power(1.0 - LProgress, 3.0);
        LMaxR := Sqrt(Sqr(ABodyRect.Width) + Sqr(ABodyRect.Height)) * 0.88;
        LCurR := Max(2.0, LMaxR * LEased);
        LRippleAlpha := ClampByte(Round(FMotion.RippleAlpha * (1.0 - LProgress) * AOpacity));

        if LRippleAlpha > 1 then
        begin
          if (FMotion.RippleColor = clWhite) and (not AIsDarkFill) then
            LSpotCol := FLUI_ZINC_900
          else
            LSpotCol := FMotion.RippleColor;

          if (FMotion.RippleColor = clWhite) and (not AIsDarkFill) then
            LRippleBrush := TGPSolidBrush.Create(ColorToGDIP(LSpotCol, ClampByte(Round(LRippleAlpha * 0.55))))
          else
            LRippleBrush := TGPSolidBrush.Create(ColorToGDIP(LSpotCol, LRippleAlpha));
          try
            AGraphics.FillEllipse(
              LRippleBrush,
              FRippleOrigin.X - LCurR,
              FRippleOrigin.Y - LCurR,
              LCurR * 2.0,
              LCurR * 2.0
            );
          finally
            LRippleBrush.Free;
          end;

          // Subtle luminous leading ring for tactile clarity
          LSpotAlpha := ClampByte(Round(Min(255, Integer(LRippleAlpha) + 45)));
          if LSpotAlpha > 2 then
          begin
            LRipplePen := TGPPen.Create(ColorToGDIP(LSpotCol, LSpotAlpha), 1.4);
            try
              AGraphics.DrawEllipse(
                LRipplePen,
                FRippleOrigin.X - LCurR,
                FRippleOrigin.Y - LCurR,
                LCurR * 2.0,
                LCurR * 2.0
              );
            finally
              LRipplePen.Free;
            end;
          end;
        end;
      end;
    finally
      AGraphics.ResetClip;
    end;
  finally
    LClipPath.Free;
  end;
end;

procedure TFluiButton.DrawBorderBeam(AGraphics: TGPGraphics;
  const ABodyRect: TGPRectF; ARadius, AOpacity: Single);
const
  BEAM_SEGMENTS = 48;
  BEAM_LENGTH   = 0.30;
var
  I: Integer;
  LPts: array[0..BEAM_SEGMENTS] of TGPPointF;
  LU, LTaper: Single;
  LHaloPen, LAuraPen, LCorePen: TGPPen;
  LHaloAlpha, LAuraAlpha, LCoreAlpha: Byte;
  LBeamRect: TGPRectF;
  LBeamR: Single;
  LInset: Single;
  LCoreCol: TGPColor;
  LBaseCol: TGPColor;
  LR, LG, LB: Byte;
  LWhiteMix: Single;
begin
  if not IsBorderBeamActive then
    Exit;

  LInset := Max(0.5, FMotion.BorderBeamWidth * 0.5);
  LBeamRect := MakeRect(
    ABodyRect.X + LInset,
    ABodyRect.Y + LInset,
    Max(2.0, ABodyRect.Width - LInset * 2.0),
    Max(2.0, ABodyRect.Height - LInset * 2.0)
  );
  LBeamR := Max(0.0, ARadius - LInset);

  for I := 0 to BEAM_SEGMENTS do
  begin
    LU := I / BEAM_SEGMENTS;
    LPts[I] := PointOnRoundedRect(LBeamRect, LBeamR, FBeamPhase - BEAM_LENGTH * (1.0 - LU));
  end;

  LHaloPen := TGPPen.Create(MakeColor(0, 255, 255, 255), FMotion.BorderBeamWidth * 3.2);
  LAuraPen := TGPPen.Create(MakeColor(0, 255, 255, 255), FMotion.BorderBeamWidth * 1.8);
  LCorePen := TGPPen.Create(MakeColor(0, 255, 255, 255), FMotion.BorderBeamWidth);
  try
    LHaloPen.SetStartCap(LineCapRound);
    LHaloPen.SetEndCap(LineCapRound);
    LAuraPen.SetStartCap(LineCapRound);
    LAuraPen.SetEndCap(LineCapRound);
    LCorePen.SetStartCap(LineCapRound);
    LCorePen.SetEndCap(LineCapRound);

    for I := 0 to BEAM_SEGMENTS - 1 do
    begin
      LU := (I + 0.5) / BEAM_SEGMENTS;
      if LU < 0.88 then
        LTaper := Power(LU / 0.88, 1.55)
      else
        LTaper := 1.0 - ((LU - 0.88) / 0.12) * 0.28;

      LHaloAlpha := ClampByte(Round(52.0 * LTaper * AOpacity));
      if LHaloAlpha > 2 then
      begin
        LHaloPen.SetColor(LerpGDIPColor(FMotion.BorderBeamColorStart, FMotion.BorderBeamColorEnd, LU, LHaloAlpha));
        AGraphics.DrawLine(LHaloPen, LPts[I], LPts[I + 1]);
      end;

      LAuraAlpha := ClampByte(Round(122.0 * LTaper * AOpacity));
      if LAuraAlpha > 2 then
      begin
        LAuraPen.SetColor(LerpGDIPColor(FMotion.BorderBeamColorStart, FMotion.BorderBeamColorEnd, LU, LAuraAlpha));
        AGraphics.DrawLine(LAuraPen, LPts[I], LPts[I + 1]);
      end;

      LCoreAlpha := ClampByte(Round(255.0 * LTaper * AOpacity));
      if LCoreAlpha > 2 then
      begin
        LBaseCol := LerpGDIPColor(FMotion.BorderBeamColorStart, FMotion.BorderBeamColorEnd, LU, LCoreAlpha);
        if LU > 0.72 then
        begin
          LWhiteMix := Min(1.0, (LU - 0.72) * 1.8);
          LR := ClampByte(Round(GetRed(LBaseCol) + (255 - GetRed(LBaseCol)) * LWhiteMix));
          LG := ClampByte(Round(GetGreen(LBaseCol) + (255 - GetGreen(LBaseCol)) * LWhiteMix));
          LB := ClampByte(Round(GetBlue(LBaseCol) + (255 - GetBlue(LBaseCol)) * LWhiteMix));
          LCoreCol := MakeColor(LCoreAlpha, LR, LG, LB);
        end
        else
          LCoreCol := LBaseCol;
        LCorePen.SetColor(LCoreCol);
        AGraphics.DrawLine(LCorePen, LPts[I], LPts[I + 1]);
      end;
    end;
  finally
    LCorePen.Free;
    LAuraPen.Free;
    LHaloPen.Free;
  end;
end;

procedure TFluiButton.DrawClickPulse(AGraphics: TGPGraphics;
  const ABodyRect: TGPRectF; ARadius, AOpacity: Single);
const
  PULSE_DURATION_MS = 400.0;
var
  LProgress, LExpand: Single;
  LPulseRect: TGPRectF;
  LPulsePath: TGPGraphicsPath;
  LPulsePen: TGPPen;
  LAlpha: Byte;
begin
  if (not FMotion.Enabled) or (not FPulseActive) then
    Exit;

  LProgress := Min(1.0, Single(GetTickCount - FPulseStartTick) / PULSE_DURATION_MS);
  LExpand := 1.0 + LProgress * 2.2;
  LAlpha := ClampByte(Round(175.0 * (1.0 - LProgress) * AOpacity));
  if LAlpha < 3 then
    Exit;

  LPulseRect := MakeRect(
    ABodyRect.X - LExpand,
    ABodyRect.Y - LExpand,
    ABodyRect.Width + LExpand * 2.0,
    ABodyRect.Height + LExpand * 2.0
  );
  LPulsePath := CreateRoundedRectPath(LPulseRect, ARadius + LExpand);
  try
    LPulsePen := TGPPen.Create(ColorToGDIP(FFocusRingColor, LAlpha), 1.8);
    try
      AGraphics.DrawPath(LPulsePen, LPulsePath);
    finally
      LPulsePen.Free;
    end;
  finally
    LPulsePath.Free;
  end;
end;

procedure TFluiButton.SetLoading(const Value: Boolean);
begin
  if FLoading <> Value then
  begin
    FLoading := Value;
    if FLoading then
    begin
      FPressed := False;
      FMouseDownCaptured := False;
      FSpacePressed := False;
      FSpinnerAngle := 0.0;
    end;
    UpdateSpinnerTimer;
    UpdateMotionTimer;
    Invalidate;
  end;
end;

procedure TFluiButton.SetLoadingText(const Value: string);
begin
  if FLoadingText <> Value then
  begin
    FLoadingText := Value;
    if FLoading then
      Invalidate;
  end;
end;

procedure TFluiButton.UpdateSpinnerTimer;
begin
  if csDesigning in ComponentState then
  begin
    if Assigned(FSpinnerTimer) then
      FSpinnerTimer.Enabled := False;
    Exit;
  end;

  if FLoading then
  begin
    if FSpinnerTimer = nil then
    begin
      FSpinnerTimer := TTimer.Create(nil);
      FSpinnerTimer.Interval := 16;
      FSpinnerTimer.OnTimer := SpinnerTimerTick;
    end;
    FSpinnerTimer.Enabled := True;
  end
  else if Assigned(FSpinnerTimer) then
  begin
    FSpinnerTimer.Enabled := False;
  end;
end;

procedure TFluiButton.SpinnerTimerTick(Sender: TObject);
begin
  if not FLoading then
  begin
    if Assigned(FSpinnerTimer) then
      FSpinnerTimer.Enabled := False;
    Exit;
  end;

  FSpinnerAngle := FSpinnerAngle + 9.0;
  if FSpinnerAngle >= 360.0 then
    FSpinnerAngle := FSpinnerAngle - 360.0;

  if Visible and HandleAllocated then
    Invalidate;
end;

procedure TFluiButton.SetBadgeText(const Value: string);
begin
  if FBadgeText <> Value then
  begin
    FBadgeText := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetBadgeColor(const Value: TColor);
begin
  if FBadgeColor <> Value then
  begin
    FBadgeColor := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetBadgeTextColor(const Value: TColor);
begin
  if FBadgeTextColor <> Value then
  begin
    FBadgeTextColor := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetDefault(const Value: Boolean);
begin
  if FDefault <> Value then
  begin
    FDefault := Value;
    Invalidate;
  end;
end;

procedure TFluiButton.SetCancel(const Value: Boolean);
begin
  if FCancel <> Value then
    FCancel := Value;
end;

function TFluiButton.GetEffectiveRadius(const ARect: TGPRectF): Single;
var
  LMaxR: Single;
begin
  LMaxR := Min(ARect.Width, ARect.Height) * 0.5;
  case FShape of
    bshPill:
      Result := LMaxR;
    bshSquare:
      Result := 0.0;
  else
    Result := Min(LMaxR, Max(0.0, FRounding));
  end;
end;

function TFluiButton.CreateRoundedRectPath(const ARect: TGPRectF;
  ARadius: Single): TGPGraphicsPath;
var
  LDiam: Single;
  LRight: Single;
  LBottom: Single;
begin
  Result := TGPGraphicsPath.Create;
  if (ARect.Width <= 0.0) or (ARect.Height <= 0.0) then
    Exit;

  if ARadius <= 0.5 then
  begin
    Result.AddRectangle(ARect);
    Exit;
  end;

  LDiam := Min(ARadius * 2.0, Min(ARect.Width, ARect.Height));
  LRight := ARect.X + ARect.Width;
  LBottom := ARect.Y + ARect.Height;

  Result.AddArc(ARect.X, ARect.Y, LDiam, LDiam, 180.0, 90.0);
  Result.AddArc(LRight - LDiam, ARect.Y, LDiam, LDiam, 270.0, 90.0);
  Result.AddArc(LRight - LDiam, LBottom - LDiam, LDiam, LDiam, 0.0, 90.0);
  Result.AddArc(ARect.X, LBottom - LDiam, LDiam, LDiam, 90.0, 90.0);
  Result.CloseFigure;
end;

function TFluiButton.CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
begin
  Result := TGPFontFamily.Create(AFontName);
  if Result.GetLastStatus <> Ok then
  begin
    Result.Free;
    Result := TGPFontFamily.Create('Segoe UI');
    if Result.GetLastStatus <> Ok then
    begin
      Result.Free;
      Result := TGPFontFamily.GenericSansSerif.Clone;
    end;
  end;
end;

function TFluiButton.GetGDIPlusFontStyle(AStyle: TFontStyles): Integer;
begin
  Result := FontStyleRegular;
  if fsBold in AStyle then
    Result := Result or FontStyleBold;
  if fsItalic in AStyle then
    Result := Result or FontStyleItalic;
  if fsUnderline in AStyle then
    Result := Result or FontStyleUnderline;
  if fsStrikeOut in AStyle then
    Result := Result or FontStyleStrikeout;
end;

function TFluiButton.ColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;
var
  LRGB: COLORREF;
begin
  LRGB := ColorToRGB(AColor);
  Result := MakeColor(AAlpha, GetRValue(LRGB), GetGValue(LRGB), GetBValue(LRGB));
end;

function TFluiButton.AdjustBrightness(AColor: TColor; ADelta: Integer): TColor;
var
  LRGB: COLORREF;
  R, G, B: Byte;
begin
  LRGB := ColorToRGB(AColor);
  R := ClampByte(GetRValue(LRGB) + ADelta);
  G := ClampByte(GetGValue(LRGB) + ADelta);
  B := ClampByte(GetBValue(LRGB) + ADelta);
  Result := RGB(R, G, B);
end;

function TFluiButton.IsDarkColor(AColor: TColor): Boolean;
var
  LRGB: COLORREF;
  LLuma: Single;
begin
  LRGB := ColorToRGB(AColor);
  LLuma := (0.299 * GetRValue(LRGB)) + (0.587 * GetGValue(LRGB)) + (0.114 * GetBValue(LRGB));
  Result := LLuma < 145.0;
end;

procedure TFluiButton.ResolveColors(out AHasFill: Boolean; out AFillColor: TColor;
  out AUseGradient: Boolean; out AGradStart, AGradEnd: TColor;
  out AHasBorder: Boolean; out ABorderColor: TColor;
  out ATextColor: TColor; out AUnderline: Boolean);
var
  LBaseFill: TColor;
  LIsActiveHover: Boolean;
  LIsActivePress: Boolean;
begin
  AHasFill := True;
  AFillColor := FLUI_ZINC_900;
  AUseGradient := False;
  AGradStart := FGradientColorStart;
  AGradEnd := FGradientColorEnd;
  AHasBorder := False;
  ABorderColor := FLUI_ZINC_200;
  ATextColor := clWhite;
  AUnderline := False;

  LIsActiveHover := FHovered and Enabled and (not FLoading);
  LIsActivePress := FPressed and Enabled and (not FLoading);

  case FVariant of
    bvDefault:
      begin
        if FButtonColor <> clNone then
          LBaseFill := FButtonColor
        else
          LBaseFill := FLUI_ZINC_900;

        if LIsActivePress then
        begin
          if FPressedColor <> clNone then
            AFillColor := FPressedColor
          else if FButtonColor = clNone then
            AFillColor := FLUI_ZINC_700
          else if IsDarkColor(LBaseFill) then
            AFillColor := AdjustBrightness(LBaseFill, -24)
          else
            AFillColor := AdjustBrightness(LBaseFill, -28);
        end
        else if LIsActiveHover then
        begin
          if FHoverColor <> clNone then
            AFillColor := FHoverColor
          else if FButtonColor = clNone then
            AFillColor := FLUI_ZINC_800
          else if IsDarkColor(LBaseFill) then
            AFillColor := AdjustBrightness(LBaseFill, 18)
          else
            AFillColor := AdjustBrightness(LBaseFill, -14);
        end
        else
          AFillColor := LBaseFill;

        if FTextColor <> clNone then
          ATextColor := FTextColor
        else if IsDarkColor(LBaseFill) then
          ATextColor := clWhite
        else
          ATextColor := FLUI_ZINC_900;

        if FBorderColor <> clNone then
        begin
          AHasBorder := True;
          ABorderColor := FBorderColor;
        end;
      end;

    bvSecondary:
      begin
        if FButtonColor <> clNone then
          LBaseFill := FButtonColor
        else
          LBaseFill := FLUI_ZINC_100;

        if LIsActivePress then
        begin
          if FPressedColor <> clNone then
            AFillColor := FPressedColor
          else if FButtonColor = clNone then
            AFillColor := FLUI_ZINC_300
          else
            AFillColor := AdjustBrightness(LBaseFill, -24);
        end
        else if LIsActiveHover then
        begin
          if FHoverColor <> clNone then
            AFillColor := FHoverColor
          else if FButtonColor = clNone then
            AFillColor := FLUI_ZINC_200
          else
            AFillColor := AdjustBrightness(LBaseFill, -12);
        end
        else
          AFillColor := LBaseFill;

        if FTextColor <> clNone then
          ATextColor := FTextColor
        else
          ATextColor := FLUI_ZINC_900;

        if FBorderColor <> clNone then
        begin
          AHasBorder := True;
          ABorderColor := FBorderColor;
        end;
      end;

    bvOutline:
      begin
        if FButtonColor <> clNone then
          LBaseFill := FButtonColor
        else
          LBaseFill := clWhite;

        if LIsActivePress then
        begin
          if FPressedColor <> clNone then
            AFillColor := FPressedColor
          else
            AFillColor := FLUI_ZINC_200;
        end
        else if LIsActiveHover then
        begin
          if FHoverColor <> clNone then
            AFillColor := FHoverColor
          else
            AFillColor := FLUI_ZINC_100;
        end
        else
          AFillColor := LBaseFill;

        AHasBorder := True;
        if FBorderColor <> clNone then
          ABorderColor := FBorderColor
        else if LIsActiveHover or LIsActivePress then
          ABorderColor := FLUI_ZINC_300
        else
          ABorderColor := FLUI_ZINC_200;

        if FTextColor <> clNone then
          ATextColor := FTextColor
        else
          ATextColor := FLUI_ZINC_900;
      end;

    bvGhost:
      begin
        if LIsActivePress then
        begin
          AHasFill := True;
          if FPressedColor <> clNone then
            AFillColor := FPressedColor
          else
            AFillColor := FLUI_ZINC_200;
        end
        else if LIsActiveHover then
        begin
          AHasFill := True;
          if FHoverColor <> clNone then
            AFillColor := FHoverColor
          else
            AFillColor := FLUI_ZINC_100;
        end
        else if FButtonColor <> clNone then
        begin
          AHasFill := True;
          AFillColor := FButtonColor;
        end
        else
          AHasFill := False;

        if FTextColor <> clNone then
          ATextColor := FTextColor
        else
          ATextColor := FLUI_ZINC_900;

        if FBorderColor <> clNone then
        begin
          AHasBorder := True;
          ABorderColor := FBorderColor;
        end;
      end;

    bvDestructive:
      begin
        if FButtonColor <> clNone then
          LBaseFill := FButtonColor
        else
          LBaseFill := FLUI_RED_600;

        if LIsActivePress then
        begin
          if FPressedColor <> clNone then
            AFillColor := FPressedColor
          else if FButtonColor = clNone then
            AFillColor := FLUI_RED_800
          else
            AFillColor := AdjustBrightness(LBaseFill, -32);
        end
        else if LIsActiveHover then
        begin
          if FHoverColor <> clNone then
            AFillColor := FHoverColor
          else if FButtonColor = clNone then
            AFillColor := FLUI_RED_700
          else
            AFillColor := AdjustBrightness(LBaseFill, -18);
        end
        else
          AFillColor := LBaseFill;

        if FTextColor <> clNone then
          ATextColor := FTextColor
        else
          ATextColor := clWhite;

        if FBorderColor <> clNone then
        begin
          AHasBorder := True;
          ABorderColor := FBorderColor;
        end;
      end;

    bvLink:
      begin
        AHasFill := False;
        if LIsActivePress and (FPressedColor <> clNone) then
        begin
          AHasFill := True;
          AFillColor := FPressedColor;
        end
        else if LIsActiveHover and (FHoverColor <> clNone) then
        begin
          AHasFill := True;
          AFillColor := FHoverColor;
        end
        else if FButtonColor <> clNone then
        begin
          AHasFill := True;
          AFillColor := FButtonColor;
        end;

        if FTextColor <> clNone then
          ATextColor := FTextColor
        else if LIsActiveHover or LIsActivePress then
          ATextColor := FLUI_BLUE_700
        else
          ATextColor := FLUI_BLUE_600;

        AUnderline := LIsActiveHover or LIsActivePress;

        if FBorderColor <> clNone then
        begin
          AHasBorder := True;
          ABorderColor := FBorderColor;
        end;
      end;

    bvSoft:
      begin
        if FButtonColor <> clNone then
          LBaseFill := FButtonColor
        else
          LBaseFill := FLUI_BLUE_50;

        if LIsActivePress then
        begin
          if FPressedColor <> clNone then
            AFillColor := FPressedColor
          else if FButtonColor = clNone then
            AFillColor := AdjustBrightness(FLUI_BLUE_100, -14)
          else
            AFillColor := AdjustBrightness(LBaseFill, -22);
        end
        else if LIsActiveHover then
        begin
          if FHoverColor <> clNone then
            AFillColor := FHoverColor
          else if FButtonColor = clNone then
            AFillColor := FLUI_BLUE_100
          else
            AFillColor := AdjustBrightness(LBaseFill, -10);
        end
        else
          AFillColor := LBaseFill;

        if FTextColor <> clNone then
          ATextColor := FTextColor
        else
          ATextColor := FLUI_BLUE_600;

        if FBorderColor <> clNone then
        begin
          AHasBorder := True;
          ABorderColor := FBorderColor;
        end;
      end;

    bvGradient:
      begin
        AHasFill := True;
        AUseGradient := True;
        if LIsActivePress then
        begin
          AGradStart := AdjustBrightness(FGradientColorStart, -22);
          AGradEnd := AdjustBrightness(FGradientColorEnd, -22);
        end
        else if LIsActiveHover then
        begin
          AGradStart := AdjustBrightness(FGradientColorStart, 14);
          AGradEnd := AdjustBrightness(FGradientColorEnd, 14);
        end
        else
        begin
          AGradStart := FGradientColorStart;
          AGradEnd := FGradientColorEnd;
        end;

        if FTextColor <> clNone then
          ATextColor := FTextColor
        else
          ATextColor := clWhite;

        if FBorderColor <> clNone then
        begin
          AHasBorder := True;
          ABorderColor := FBorderColor;
        end;
      end;
  end;
end;

procedure TFluiButton.ResolveBadgeColors(ATextColor: TColor;
  out ABgColor, AFgColor: TColor);
begin
  if FBadgeColor <> clNone then
    ABgColor := FBadgeColor
  else
  begin
    case FVariant of
      bvDefault, bvDestructive, bvGradient:
        ABgColor := clWhite;
      bvSoft:
        ABgColor := FLUI_BLUE_600;
    else
      ABgColor := FLUI_ZINC_900;
    end;
  end;

  if FBadgeTextColor <> clNone then
    AFgColor := FBadgeTextColor
  else if IsDarkColor(ABgColor) then
    AFgColor := clWhite
  else
    AFgColor := FLUI_ZINC_900;

  if (FBadgeColor = clNone) and (FBadgeTextColor = clNone) and (FVariant = bvDestructive) then
    AFgColor := FLUI_RED_600
  else if (FBadgeColor = clNone) and (FBadgeTextColor = clNone) and (FVariant = bvGradient) then
    AFgColor := FGradientColorStart
  else if (FBadgeColor = clNone) and (FBadgeTextColor = clNone) and (FVariant = bvLink) then
  begin
    ABgColor := FLUI_BLUE_50;
    AFgColor := ATextColor;
  end;
end;

procedure TFluiButton.DrawDropShadow(AGraphics: TGPGraphics;
  const ABodyRect: TGPRectF; ARadius, AOpacity: Single);
var
  LShadowRect1, LShadowRect2: TGPRectF;
  LPath1, LPath2: TGPGraphicsPath;
  LBrush1, LBrush2: TGPSolidBrush;
  LAlpha1, LAlpha2: Byte;
begin
  if (not FDropShadowEnabled) or (FShadowAlpha = 0) then
    Exit;
  if FVariant in [bvGhost, bvLink] then
    Exit;

  LAlpha1 := ClampByte(Round(FShadowAlpha * 0.55 * AOpacity));
  LAlpha2 := ClampByte(Round(FShadowAlpha * 0.90 * AOpacity));

  LShadowRect1 := MakeRect(
    ABodyRect.X - 0.5,
    ABodyRect.Y + 2.0,
    ABodyRect.Width + 1.0,
    ABodyRect.Height
  );
  LPath1 := CreateRoundedRectPath(LShadowRect1, ARadius + 0.5);
  try
    LBrush1 := TGPSolidBrush.Create(MakeColor(LAlpha1, 15, 23, 42));
    try
      AGraphics.FillPath(LBrush1, LPath1);
    finally
      LBrush1.Free;
    end;
  finally
    LPath1.Free;
  end;

  LShadowRect2 := MakeRect(
    ABodyRect.X,
    ABodyRect.Y + 1.0,
    ABodyRect.Width,
    ABodyRect.Height
  );
  LPath2 := CreateRoundedRectPath(LShadowRect2, ARadius);
  try
    LBrush2 := TGPSolidBrush.Create(MakeColor(LAlpha2, 15, 23, 42));
    try
      AGraphics.FillPath(LBrush2, LPath2);
    finally
      LBrush2.Free;
    end;
  finally
    LPath2.Free;
  end;
end;

procedure TFluiButton.DrawFocusRing(AGraphics: TGPGraphics;
  const ABodyRect: TGPRectF; ARadius, AOpacity: Single);
var
  LRingRect: TGPRectF;
  LRingPath: TGPGraphicsPath;
  LRingPen: TGPPen;
  LRingAlpha: Byte;
  LRingRadius: Single;
begin
  if (not FShowFocusRing) or (not Focused) then
    Exit;

  LRingRect := MakeRect(
    ABodyRect.X - 2.0,
    ABodyRect.Y - 2.0,
    ABodyRect.Width + 4.0,
    ABodyRect.Height + 4.0
  );
  if FShape = bshSquare then
    LRingRadius := 1.0
  else
    LRingRadius := ARadius + 2.0;

  LRingAlpha := ClampByte(Round(225.0 * AOpacity));
  LRingPath := CreateRoundedRectPath(LRingRect, LRingRadius);
  try
    LRingPen := TGPPen.Create(ColorToGDIP(FFocusRingColor, LRingAlpha), 2.0);
    try
      AGraphics.DrawPath(LRingPen, LRingPath);
    finally
      LRingPen.Free;
    end;
  finally
    LRingPath.Free;
  end;
end;

procedure TFluiButton.DrawSpinner(AGraphics: TGPGraphics; const ARect: TGPRectF;
  AColor: TColor; AOpacity: Single);
var
  LPenTrack, LPenArc: TGPPen;
  LStroke: Single;
  LArcRect: TGPRectF;
  LInset: Single;
begin
  LStroke := Max(1.75, Min(ARect.Width, ARect.Height) * 0.135);
  LInset := LStroke * 0.6;
  LArcRect := MakeRect(
    ARect.X + LInset,
    ARect.Y + LInset,
    Max(2.0, ARect.Width - LInset * 2.0),
    Max(2.0, ARect.Height - LInset * 2.0)
  );

  LPenTrack := TGPPen.Create(ColorToGDIP(AColor, ClampByte(Round(65.0 * AOpacity))), LStroke);
  try
    AGraphics.DrawEllipse(LPenTrack, LArcRect);
  finally
    LPenTrack.Free;
  end;

  LPenArc := TGPPen.Create(ColorToGDIP(AColor, ClampByte(Round(255.0 * AOpacity))), LStroke);
  try
    LPenArc.SetStartCap(LineCapRound);
    LPenArc.SetEndCap(LineCapRound);
    AGraphics.DrawArc(LPenArc, LArcRect, FSpinnerAngle, 250.0);
  finally
    LPenArc.Free;
  end;
end;

procedure TFluiButton.DrawVectorGlyph(AGraphics: TGPGraphics;
  AGlyph: TFluiButtonGlyph; const ARect: TGPRectF; AColor: TColor;
  AOpacity: Single);
var
  LPen: TGPPen;
  LStroke: Single;
  LSx, LSy: Single;
  LPts3: array[0..2] of TGPPointF;
  LPts4: array[0..3] of TGPPointF;
  LPts5: array[0..4] of TGPPointF;
  LPath: TGPGraphicsPath;
  I: Integer;
  LAngle, LCos, LSin: Single;
  LCx, LCy, LRIn, LROut: Single;

  function PX(AX: Single): Single;
  begin
    Result := ARect.X + AX * LSx;
  end;

  function PY(AY: Single): Single;
  begin
    Result := ARect.Y + AY * LSy;
  end;

begin
  if AGlyph = bgNone then
    Exit;

  LSx := ARect.Width / 24.0;
  LSy := ARect.Height / 24.0;
  LStroke := Max(1.45, Min(ARect.Width, ARect.Height) * 0.105);

  LPen := TGPPen.Create(ColorToGDIP(AColor, ClampByte(Round(255.0 * AOpacity))), LStroke);
  try
    LPen.SetStartCap(LineCapRound);
    LPen.SetEndCap(LineCapRound);
    LPen.SetLineJoin(LineJoinRound);

    case AGlyph of
      bgPlus:
        begin
          AGraphics.DrawLine(LPen, PX(12), PY(5), PX(12), PY(19));
          AGraphics.DrawLine(LPen, PX(5), PY(12), PX(19), PY(12));
        end;

      bgCheck:
        begin
          LPts3[0] := MakePoint(PX(4.5), PY(12.5));
          LPts3[1] := MakePoint(PX(9.5), PY(17.5));
          LPts3[2] := MakePoint(PX(19.5), PY(7.0));
          AGraphics.DrawLines(LPen, PGPPointF(@LPts3[0]), 3);
        end;

      bgTrash:
        begin
          AGraphics.DrawLine(LPen, PX(3.5), PY(6.5), PX(20.5), PY(6.5));
          LPts4[0] := MakePoint(PX(8.5), PY(6.5));
          LPts4[1] := MakePoint(PX(8.5), PY(4.0));
          LPts4[2] := MakePoint(PX(15.5), PY(4.0));
          LPts4[3] := MakePoint(PX(15.5), PY(6.5));
          AGraphics.DrawLines(LPen, PGPPointF(@LPts4[0]), 4);

          LPts4[0] := MakePoint(PX(5.5), PY(6.5));
          LPts4[1] := MakePoint(PX(6.8), PY(19.5));
          LPts4[2] := MakePoint(PX(17.2), PY(19.5));
          LPts4[3] := MakePoint(PX(18.5), PY(6.5));
          AGraphics.DrawLines(LPen, PGPPointF(@LPts4[0]), 4);

          AGraphics.DrawLine(LPen, PX(10.0), PY(10.5), PX(10.2), PY(16.0));
          AGraphics.DrawLine(LPen, PX(14.0), PY(10.5), PX(13.8), PY(16.0));
        end;

      bgDownload:
        begin
          AGraphics.DrawLine(LPen, PX(12.0), PY(4.0), PX(12.0), PY(15.0));
          LPts3[0] := MakePoint(PX(7.5), PY(10.5));
          LPts3[1] := MakePoint(PX(12.0), PY(15.0));
          LPts3[2] := MakePoint(PX(16.5), PY(10.5));
          AGraphics.DrawLines(LPen, PGPPointF(@LPts3[0]), 3);

          LPts4[0] := MakePoint(PX(4.0), PY(16.0));
          LPts4[1] := MakePoint(PX(4.0), PY(19.5));
          LPts4[2] := MakePoint(PX(20.0), PY(19.5));
          LPts4[3] := MakePoint(PX(20.0), PY(16.0));
          AGraphics.DrawLines(LPen, PGPPointF(@LPts4[0]), 4);
        end;

      bgArrowRight:
        begin
          AGraphics.DrawLine(LPen, PX(5.0), PY(12.0), PX(19.0), PY(12.0));
          LPts3[0] := MakePoint(PX(12.5), PY(5.5));
          LPts3[1] := MakePoint(PX(19.0), PY(12.0));
          LPts3[2] := MakePoint(PX(12.5), PY(18.5));
          AGraphics.DrawLines(LPen, PGPPointF(@LPts3[0]), 3);
        end;

      bgArrowLeft:
        begin
          AGraphics.DrawLine(LPen, PX(19.0), PY(12.0), PX(5.0), PY(12.0));
          LPts3[0] := MakePoint(PX(11.5), PY(5.5));
          LPts3[1] := MakePoint(PX(5.0), PY(12.0));
          LPts3[2] := MakePoint(PX(11.5), PY(18.5));
          AGraphics.DrawLines(LPen, PGPPointF(@LPts3[0]), 3);
        end;

      bgSearch:
        begin
          AGraphics.DrawEllipse(LPen, PX(4.0), PY(4.0), 12.5 * LSx, 12.5 * LSy);
          AGraphics.DrawLine(LPen, PX(15.0), PY(15.0), PX(20.0), PY(20.0));
        end;

      bgSend:
        begin
          LPts5[0] := MakePoint(PX(20.0), PY(4.0));
          LPts5[1] := MakePoint(PX(14.5), PY(20.0));
          LPts5[2] := MakePoint(PX(11.0), PY(13.0));
          LPts5[3] := MakePoint(PX(4.0), PY(9.5));
          LPts5[4] := MakePoint(PX(20.0), PY(4.0));
          AGraphics.DrawLines(LPen, PGPPointF(@LPts5[0]), 5);
          AGraphics.DrawLine(LPen, PX(20.0), PY(4.0), PX(11.0), PY(13.0));
        end;

      bgSettings:
        begin
          LCx := PX(12.0);
          LCy := PY(12.0);
          AGraphics.DrawEllipse(LPen, PX(9.0), PY(9.0), 6.0 * LSx, 6.0 * LSy);
          AGraphics.DrawEllipse(LPen, PX(5.5), PY(5.5), 13.0 * LSx, 13.0 * LSy);
          LRIn := 6.6 * Min(LSx, LSy);
          LROut := 9.2 * Min(LSx, LSy);
          for I := 0 to 7 do
          begin
            LAngle := I * (Pi / 4.0);
            LCos := Cos(LAngle);
            LSin := Sin(LAngle);
            AGraphics.DrawLine(
              LPen,
              LCx + LCos * LRIn,
              LCy + LSin * LRIn,
              LCx + LCos * LROut,
              LCy + LSin * LROut
            );
          end;
        end;

      bgSparkles:
        begin
          LPath := TGPGraphicsPath.Create;
          try
            LPath.AddBezier(PX(10.5), PY(3.5), PX(11.2), PY(9.5), PX(11.5), PY(10.8), PX(18.0), PY(12.0));
            LPath.AddBezier(PX(18.0), PY(12.0), PX(11.5), PY(13.2), PX(11.2), PY(14.5), PX(10.5), PY(20.5));
            LPath.AddBezier(PX(10.5), PY(20.5), PX(9.8), PY(14.5), PX(9.5), PY(13.2), PX(3.0), PY(12.0));
            LPath.AddBezier(PX(3.0), PY(12.0), PX(9.5), PY(10.8), PX(9.8), PY(9.5), PX(10.5), PY(3.5));
            LPath.CloseFigure;
            AGraphics.DrawPath(LPen, LPath);
          finally
            LPath.Free;
          end;
          AGraphics.DrawLine(LPen, PX(18.5), PY(3.5), PX(18.5), PY(7.5));
          AGraphics.DrawLine(LPen, PX(16.5), PY(5.5), PX(20.5), PY(5.5));
        end;
    end;
  finally
    LPen.Free;
  end;
end;

procedure TFluiButton.DrawCustomPicture(AGraphics: TGPGraphics;
  const ARect: TGPRectF; AOpacity: Single);
var
  LMemStream: TMemoryStream;
  LIStream: IStream;
  LGPBmp: TGPBitmap;
  LImgAttr: TGPImageAttributes;
  LMatrix: TColorMatrix;
  LSrcW, LSrcH: Single;
  LScale, LDrawW, LDrawH: Single;
  LDestRect: TGPRectF;
  LTempBmp: TBitmap;
begin
  if not HasActivePicture then
    Exit;

  LMemStream := TMemoryStream.Create;
  try
    FIcon.Picture.Graphic.SaveToStream(LMemStream);
    LMemStream.Position := 0;
    LIStream := TStreamAdapter.Create(LMemStream, soReference);
    LGPBmp := TGPBitmap.Create(LIStream);
    try
      if LGPBmp.GetLastStatus <> Ok then
      begin
        LGPBmp.Free;
        LGPBmp := nil;
        LTempBmp := TBitmap.Create;
        try
          LTempBmp.PixelFormat := pf32bit;
          LTempBmp.SetSize(Max(1, FIcon.Picture.Width), Max(1, FIcon.Picture.Height));
          LTempBmp.Canvas.Brush.Color := clWhite;
          LTempBmp.Canvas.FillRect(Rect(0, 0, LTempBmp.Width, LTempBmp.Height));
          LTempBmp.Canvas.Draw(0, 0, FIcon.Picture.Graphic);
          LGPBmp := TGPBitmap.Create(LTempBmp.Handle, 0);
        finally
          LTempBmp.Free;
        end;
      end;

      if (LGPBmp <> nil) and (LGPBmp.GetLastStatus = Ok) then
      begin
        LSrcW := Max(1, LGPBmp.GetWidth);
        LSrcH := Max(1, LGPBmp.GetHeight);
        LScale := Min(ARect.Width / LSrcW, ARect.Height / LSrcH);
        LDrawW := LSrcW * LScale;
        LDrawH := LSrcH * LScale;
        LDestRect := MakeRect(
          ARect.X + (ARect.Width - LDrawW) * 0.5,
          ARect.Y + (ARect.Height - LDrawH) * 0.5,
          LDrawW,
          LDrawH
        );

        AGraphics.SetInterpolationMode(InterpolationModeHighQualityBicubic);
        if AOpacity < 0.99 then
        begin
          FillChar(LMatrix, SizeOf(LMatrix), 0);
          LMatrix[0, 0] := 1.0;
          LMatrix[1, 1] := 1.0;
          LMatrix[2, 2] := 1.0;
          LMatrix[3, 3] := AOpacity;
          LMatrix[4, 4] := 1.0;
          LImgAttr := TGPImageAttributes.Create;
          try
            LImgAttr.SetColorMatrix(LMatrix, ColorMatrixFlagsDefault, ColorAdjustTypeBitmap);
            AGraphics.DrawImage(
              LGPBmp,
              LDestRect,
              0, 0, LGPBmp.GetWidth, LGPBmp.GetHeight,
              UnitPixel,
              LImgAttr
            );
          finally
            LImgAttr.Free;
          end;
        end
        else
        begin
          AGraphics.DrawImage(
            LGPBmp,
            LDestRect,
            0, 0, LGPBmp.GetWidth, LGPBmp.GetHeight,
            UnitPixel
          );
        end;
      end;
    finally
      LGPBmp.Free;
      LIStream := nil;
    end;
  finally
    LMemStream.Free;
  end;
end;

procedure TFluiButton.DrawBadgePill(AGraphics: TGPGraphics;
  const ARect: TGPRectF; const AText: string; ABgColor, AFgColor: TColor;
  AOpacity: Single);
var
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LFontFamily: TGPFontFamily;
  LFont: TGPFont;
  LTextBrush: TGPSolidBrush;
  LFormat: TGPStringFormat;
  LBgAlpha: Byte;
begin
  if AText = '' then
    Exit;

  if (FBadgeColor = clNone) and (FVariant in [bvDefault, bvDestructive, bvGradient]) then
    LBgAlpha := ClampByte(Round(235.0 * AOpacity))
  else
    LBgAlpha := ClampByte(Round(255.0 * AOpacity));

  LPath := CreateRoundedRectPath(ARect, ARect.Height * 0.5);
  try
    LBrush := TGPSolidBrush.Create(ColorToGDIP(ABgColor, LBgAlpha));
    try
      AGraphics.FillPath(LBrush, LPath);
    finally
      LBrush.Free;
    end;
  finally
    LPath.Free;
  end;

  LFontFamily := CreateFontFamilySafe(Font.Name);
  try
    LFont := TGPFont.Create(LFontFamily, Max(7.5, Font.Size - 2.0), FontStyleBold, UnitPoint);
    try
      LTextBrush := TGPSolidBrush.Create(ColorToGDIP(AFgColor, ClampByte(Round(255.0 * AOpacity))));
      try
        LFormat := TGPStringFormat.Create;
        try
          LFormat.SetAlignment(StringAlignmentCenter);
          LFormat.SetLineAlignment(StringAlignmentCenter);
          LFormat.SetFormatFlags(StringFormatFlagsNoWrap);
          AGraphics.DrawString(AText, -1, LFont, ARect, LFormat, LTextBrush);
        finally
          LFormat.Free;
        end;
      finally
        LTextBrush.Free;
      end;
    finally
      LFont.Free;
    end;
  finally
    LFontFamily.Free;
  end;
end;

function TFluiButton.HasActivePicture: Boolean;
begin
  Result := FIcon.Visible and Assigned(FIcon.Picture.Graphic) and (not FIcon.Picture.Graphic.Empty);
end;

function TFluiButton.HasVisualIcon: Boolean;
begin
  Result := FLoading or HasActivePicture or (FIcon.Visible and (FGlyph <> bgNone));
end;

procedure TFluiButton.Paint;
var
  LGraphics: TGPGraphics;
  LHasFill, LUseGradient, LHasBorder, LUnderline: Boolean;
  LFillColor, LGradStart, LGradEnd, LBorderCol, LTextCol: TColor;
  LBadgeBg, LBadgeFg: TColor;
  LOpacity: Single;
  LPad: Single;
  LBodyRect, LBorderRect: TGPRectF;
  LRadius: Single;
  LBodyPath, LBorderPath: TGPGraphicsPath;
  LSolidBrush: TGPSolidBrush;
  LGradBrush: TGPLinearGradientBrush;
  LPt1, LPt2: TGPPointF;
  LBorderPen: TGPPen;
  LDisplayText: string;
  LIconOnly: Boolean;
  LShowIcon: Boolean;
  LShowText: Boolean;
  LShowBadge: Boolean;
  LIconSize: Single;
  LSpacing: Single;
  LFontFamily: TGPFontFamily;
  LFont: TGPFont;
  LBadgeFont: TGPFont;
  LFontStyle: TFontStyles;
  LMeasureFmt, LDrawFmt: TGPStringFormat;
  LTextBounds, LBadgeBounds: TGPRectF;
  LTextW, LTextH: Single;
  LBadgeW, LBadgeH, LBadgeGap: Single;
  LTotalW, LTotalH: Single;
  LStartX, LStartY: Single;
  LIconRect, LTextRect, LBadgeRect: TGPRectF;
  LTextBrush: TGPSolidBrush;
  LPressShiftY: Single;
  LAlpha: Byte;
begin
  // Fill background seamlessly with parent/control Color
  Canvas.Brush.Color := Color;
  Canvas.FillRect(ClientRect);

  if (Width < 4) or (Height < 4) then
    Exit;

  if Enabled then
    LOpacity := 1.0
  else
    LOpacity := 0.48;

  LAlpha := ClampByte(Round(255.0 * LOpacity));

  ResolveColors(
    LHasFill, LFillColor, LUseGradient, LGradStart, LGradEnd,
    LHasBorder, LBorderCol, LTextCol, LUnderline
  );

  LPad := 3.0;
  LPressShiftY := 0.0;
  if FVariant <> bvLink then
  begin
    if FMotion.Enabled and (FMotion.HoverEffect = bheLift) and (FLiftProgress > 0.01) then
      LPressShiftY := LPressShiftY - (1.5 * FLiftProgress);

    if FPressed and Enabled and (not FLoading) then
    begin
      if FMotion.Enabled and (FMotion.ClickEffect = bcePressBounce) then
        LPressShiftY := LPressShiftY + 1.5
      else
        LPressShiftY := LPressShiftY + 0.5;
    end
    else if FMotion.Enabled and FBounceActive then
    begin
      LPressShiftY := LPressShiftY -
        Sin(Min(1.0, Single(GetTickCount - FBounceStartTick) / 260.0) * Pi) * 1.2;
    end;
  end;

  LBodyRect := MakeRect(
    LPad,
    LPad + LPressShiftY,
    Max(2.0, Width - LPad * 2.0),
    Max(2.0, Height - LPad * 2.0)
  );
  LRadius := GetEffectiveRadius(LBodyRect);

  LGraphics := TGPGraphics.Create(Canvas.Handle);
  try
    LGraphics.SetSmoothingMode(SmoothingModeAntiAlias);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);
    LGraphics.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);

    // 1. Subtle Drop Shadow
    DrawDropShadow(LGraphics, LBodyRect, LRadius, LOpacity);

    // 2. Outer Focus Ring & Click Pulse
    DrawFocusRing(LGraphics, LBodyRect, LRadius, LOpacity);
    DrawClickPulse(LGraphics, LBodyRect, LRadius, LOpacity);

    // 3. Button Body Fill
    if LHasFill then
    begin
      LBodyPath := CreateRoundedRectPath(LBodyRect, LRadius);
      try
        if LUseGradient then
        begin
          case FGradientDirection of
            gdVertical:
              begin
                LPt1 := MakePoint(LBodyRect.X, LBodyRect.Y);
                LPt2 := MakePoint(LBodyRect.X, LBodyRect.Y + LBodyRect.Height);
              end;
            gdDiagonalTLBR:
              begin
                LPt1 := MakePoint(LBodyRect.X, LBodyRect.Y);
                LPt2 := MakePoint(LBodyRect.X + LBodyRect.Width, LBodyRect.Y + LBodyRect.Height);
              end;
            gdDiagonalBLTR:
              begin
                LPt1 := MakePoint(LBodyRect.X, LBodyRect.Y + LBodyRect.Height);
                LPt2 := MakePoint(LBodyRect.X + LBodyRect.Width, LBodyRect.Y);
              end;
          else
            begin
              LPt1 := MakePoint(LBodyRect.X, LBodyRect.Y);
              LPt2 := MakePoint(LBodyRect.X + LBodyRect.Width, LBodyRect.Y);
            end;
          end;

          LGradBrush := TGPLinearGradientBrush.Create(
            LPt1, LPt2,
            ColorToGDIP(LGradStart, LAlpha),
            ColorToGDIP(LGradEnd, LAlpha)
          );
          try
            LGradBrush.SetWrapMode(WrapModeTileFlipXY);
            LGraphics.FillPath(LGradBrush, LBodyPath);
          finally
            LGradBrush.Free;
          end;
        end
        else
        begin
          LSolidBrush := TGPSolidBrush.Create(ColorToGDIP(LFillColor, LAlpha));
          try
            LGraphics.FillPath(LSolidBrush, LBodyPath);
          finally
            LSolidBrush.Free;
          end;
        end;
      finally
        LBodyPath.Free;
      end;
    end;

    // 4. Button Border & Motion Overlays (Spotlight, Shimmer, Ripple, BorderBeam)
    DrawMotionOverlay(
      LGraphics,
      LBodyRect,
      LRadius,
      LOpacity,
      LUseGradient or (LHasFill and IsDarkColor(LFillColor))
    );

    if LHasBorder and (FBorderWidth > 0.05) then
    begin
      LBorderRect := MakeRect(
        LBodyRect.X + FBorderWidth * 0.5,
        LBodyRect.Y + FBorderWidth * 0.5,
        Max(1.0, LBodyRect.Width - FBorderWidth),
        Max(1.0, LBodyRect.Height - FBorderWidth)
      );
      LBorderPath := CreateRoundedRectPath(LBorderRect, Max(0.0, LRadius - FBorderWidth * 0.5));
      try
        LBorderPen := TGPPen.Create(ColorToGDIP(LBorderCol, LAlpha), FBorderWidth);
        try
          LGraphics.DrawPath(LBorderPen, LBorderPath);
        finally
          LBorderPen.Free;
        end;
      finally
        LBorderPath.Free;
      end;
    end;

    DrawBorderBeam(LGraphics, LBodyRect, LRadius, LOpacity);

    // 5. Measure & Layout Content (Icon/Spinner + Text + Optional Badge)
    LIconOnly := (FSize = bsIcon) or (FIcon.Position = bipIconOnly);
    if FLoading then
    begin
      if FLoadingText <> '' then
        LDisplayText := FLoadingText
      else
        LDisplayText := Caption;
    end
    else
      LDisplayText := Caption;

    LShowIcon := HasVisualIcon;
    LShowText := (not LIconOnly) and (LDisplayText <> '');
    LShowBadge := (not LIconOnly) and (not FLoading) and (FBadgeText <> '');

    LIconSize := Min(FIcon.Size, Max(10.0, Min(LBodyRect.Width, LBodyRect.Height) - 8.0));
    LSpacing := FIcon.Spacing;
    LBadgeGap := 8.0;

    LFontStyle := Font.Style;
    if LUnderline then
      Include(LFontStyle, fsUnderline);

    LFontFamily := CreateFontFamilySafe(Font.Name);
    try
      LFont := TGPFont.Create(LFontFamily, Max(7.0, Font.Size), GetGDIPlusFontStyle(LFontStyle), UnitPoint);
      try
        LMeasureFmt := TGPStringFormat.Create(TGPStringFormat.GenericTypographic);
        try
          LMeasureFmt.SetFormatFlags(StringFormatFlagsNoWrap or StringFormatFlagsMeasureTrailingSpaces);
          LMeasureFmt.SetHotkeyPrefix(HotkeyPrefixShow);

          LTextW := 0.0;
          LTextH := 0.0;
          if LShowText then
          begin
            LGraphics.MeasureString(
              LDisplayText, -1, LFont, MakePoint(0.0, 0.0), LMeasureFmt, LTextBounds
            );
            LTextW := LTextBounds.Width + 2.0;
            LTextH := Max(LTextBounds.Height, Font.Size * 1.35);
          end;

          LBadgeW := 0.0;
          LBadgeH := 0.0;
          if LShowBadge then
          begin
            LBadgeFont := TGPFont.Create(LFontFamily, Max(7.5, Font.Size - 2.0), FontStyleBold, UnitPoint);
            try
              LGraphics.MeasureString(
                FBadgeText, -1, LBadgeFont, MakePoint(0.0, 0.0), LMeasureFmt, LBadgeBounds
              );
              LBadgeH := Min(LBodyRect.Height - 8.0, Max(18.0, LBadgeBounds.Height + 5.0));
              LBadgeW := Max(LBadgeH, LBadgeBounds.Width + 12.0);
            finally
              LBadgeFont.Free;
            end;
          end;
        finally
          LMeasureFmt.Free;
        end;

        // Calculate bounding rectangles for Icon, Text, and Badge
        LIconRect := MakeRect(0.0, 0.0, 0.0, 0.0);
        LTextRect := MakeRect(0.0, 0.0, 0.0, 0.0);
        LBadgeRect := MakeRect(0.0, 0.0, 0.0, 0.0);

        if LIconOnly then
        begin
          if LShowIcon then
          begin
            LIconRect := MakeRect(
              LBodyRect.X + (LBodyRect.Width - LIconSize) * 0.5,
              LBodyRect.Y + (LBodyRect.Height - LIconSize) * 0.5,
              LIconSize,
              LIconSize
            );
          end;
        end
        else if (FIcon.Position = bipTop) and LShowIcon and LShowText then
        begin
          LTotalH := LIconSize + Max(2.0, LSpacing * 0.5) + LTextH;
          LStartY := LBodyRect.Y + (LBodyRect.Height - LTotalH) * 0.5;
          LIconRect := MakeRect(
            LBodyRect.X + (LBodyRect.Width - LIconSize) * 0.5,
            LStartY,
            LIconSize,
            LIconSize
          );

          LTotalW := LTextW;
          if LShowBadge then
            LTotalW := LTotalW + LBadgeGap + LBadgeW;
          LStartX := LBodyRect.X + (LBodyRect.Width - LTotalW) * 0.5;

          LTextRect := MakeRect(
            LStartX,
            LStartY + LIconSize + Max(2.0, LSpacing * 0.5),
            LTextW,
            LTextH
          );
          if LShowBadge then
          begin
            LBadgeRect := MakeRect(
              LTextRect.X + LTextRect.Width + LBadgeGap,
              LTextRect.Y + (LTextRect.Height - LBadgeH) * 0.5,
              LBadgeW,
              LBadgeH
            );
          end;
        end
        else
        begin
          // Horizontal layout (bipLeft or bipRight or text-only)
          LTotalW := 0.0;
          if LShowIcon then
            LTotalW := LTotalW + LIconSize;
          if LShowIcon and LShowText then
            LTotalW := LTotalW + LSpacing;
          if LShowText then
            LTotalW := LTotalW + LTextW;
          if LShowBadge then
          begin
            if LTotalW > 0.0 then
              LTotalW := LTotalW + LBadgeGap;
            LTotalW := LTotalW + LBadgeW;
          end;

          LStartX := LBodyRect.X + (LBodyRect.Width - LTotalW) * 0.5;
          if LStartX < LBodyRect.X + 6.0 then
            LStartX := LBodyRect.X + 6.0;

          if (FIcon.Position = bipRight) and (not FLoading) then
          begin
            if LShowText then
            begin
              LTextRect := MakeRect(
                LStartX,
                LBodyRect.Y,
                LTextW,
                LBodyRect.Height
              );
              LStartX := LStartX + LTextW;
              if LShowIcon then
                LStartX := LStartX + LSpacing;
            end;
            if LShowIcon then
            begin
              LIconRect := MakeRect(
                LStartX,
                LBodyRect.Y + (LBodyRect.Height - LIconSize) * 0.5,
                LIconSize,
                LIconSize
              );
              LStartX := LStartX + LIconSize;
            end;
            if LShowBadge then
            begin
              if LShowText or LShowIcon then
                LStartX := LStartX + LBadgeGap;
              LBadgeRect := MakeRect(
                LStartX,
                LBodyRect.Y + (LBodyRect.Height - LBadgeH) * 0.5,
                LBadgeW,
                LBadgeH
              );
            end;
          end
          else
          begin
            // Icon / Spinner on left, then Text, then optional Badge
            if LShowIcon then
            begin
              LIconRect := MakeRect(
                LStartX,
                LBodyRect.Y + (LBodyRect.Height - LIconSize) * 0.5,
                LIconSize,
                LIconSize
              );
              LStartX := LStartX + LIconSize;
              if LShowText then
                LStartX := LStartX + LSpacing;
            end;
            if LShowText then
            begin
              LTextRect := MakeRect(
                LStartX,
                LBodyRect.Y,
                LTextW,
                LBodyRect.Height
              );
              LStartX := LStartX + LTextW;
            end;
            if LShowBadge then
            begin
              if LShowIcon or LShowText then
                LStartX := LStartX + LBadgeGap;
              LBadgeRect := MakeRect(
                LStartX,
                LBodyRect.Y + (LBodyRect.Height - LBadgeH) * 0.5,
                LBadgeW,
                LBadgeH
              );
            end;
          end;
        end;

        // 6. Render Icon / Spinner
        if LShowIcon then
        begin
          if FLoading then
            DrawSpinner(LGraphics, LIconRect, LTextCol, LOpacity)
          else if HasActivePicture then
            DrawCustomPicture(LGraphics, LIconRect, LOpacity)
          else if FGlyph <> bgNone then
            DrawVectorGlyph(LGraphics, FGlyph, LIconRect, LTextCol, LOpacity);
        end;

        // 7. Render Text
        if LShowText then
        begin
          LTextBrush := TGPSolidBrush.Create(ColorToGDIP(LTextCol, LAlpha));
          try
            LDrawFmt := TGPStringFormat.Create(TGPStringFormat.GenericTypographic);
            try
              LDrawFmt.SetAlignment(StringAlignmentCenter);
              LDrawFmt.SetLineAlignment(StringAlignmentCenter);
              LDrawFmt.SetFormatFlags(StringFormatFlagsNoWrap);
              LDrawFmt.SetTrimming(StringTrimmingEllipsisCharacter);
              LDrawFmt.SetHotkeyPrefix(HotkeyPrefixShow);

              // Clamp text rect right edge so it never overflows the button
              if LTextRect.X + LTextRect.Width > LBodyRect.X + LBodyRect.Width - 6.0 then
                LTextRect.Width := Max(0.0, (LBodyRect.X + LBodyRect.Width - 6.0) - LTextRect.X);

              LGraphics.DrawString(LDisplayText, -1, LFont, LTextRect, LDrawFmt, LTextBrush);
            finally
              LDrawFmt.Free;
            end;
          finally
            LTextBrush.Free;
          end;
        end;

        // 8. Render Badge Pill
        if LShowBadge and (LBadgeRect.X + LBadgeRect.Width <= LBodyRect.X + LBodyRect.Width - 3.0) then
        begin
          ResolveBadgeColors(LTextCol, LBadgeBg, LBadgeFg);
          DrawBadgePill(LGraphics, LBadgeRect, FBadgeText, LBadgeBg, LBadgeFg, LOpacity);
        end;
      finally
        LFont.Free;
      end;
    finally
      LFontFamily.Free;
    end;
  finally
    LGraphics.Free;
  end;
end;

procedure TFluiButton.Resize;
begin
  inherited Resize;
  if (not FUpdatingSize) and (not (csLoading in ComponentState)) then
  begin
    case FSize of
      bsSmall:
        if Height <> 32 then
          FSize := bsCustom;
      bsMedium:
        if Height <> 38 then
          FSize := bsCustom;
      bsLarge:
        if Height <> 44 then
          FSize := bsCustom;
      bsIcon:
        if (Width <> 38) or (Height <> 38) then
          FSize := bsCustom;
      bsCustom:
        ;
    end;
  end;
  Invalidate;
end;

procedure TFluiButton.Click;
var
  LForm: TCustomForm;
begin
  if (not Enabled) or FLoading then
    Exit;

  LForm := GetParentForm(Self);
  if LForm <> nil then
    LForm.ModalResult := FModalResult;

  inherited Click;
end;

procedure TFluiButton.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited MouseDown(Button, Shift, X, Y);
  if (Button = mbLeft) and Enabled and (not FLoading) then
  begin
    if CanFocus then
      SetFocus;
    FMouseDownCaptured := True;
    FPressed := True;
    FMousePos := Point(X, Y);
    FHasMousePos := True;
    TriggerClickMotion(X, Y);
    Invalidate;
  end;
end;

procedure TFluiButton.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  LInside: Boolean;
begin
  inherited MouseMove(Shift, X, Y);
  FMousePos := Point(X, Y);
  FHasMousePos := True;

  if FMotion.Enabled and (FMotion.HoverEffect = bheSpotlight) and FHovered and Enabled and (not FLoading) then
    Invalidate;

  if FMouseDownCaptured and Enabled and (not FLoading) then
  begin
    LInside := PtInRect(ClientRect, Point(X, Y));
    if FPressed <> LInside then
    begin
      FPressed := LInside;
      Invalidate;
    end;
  end;
end;

procedure TFluiButton.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  LShouldClick: Boolean;
begin
  inherited MouseUp(Button, Shift, X, Y);
  if (Button = mbLeft) and FMouseDownCaptured then
  begin
    FMouseDownCaptured := False;
    LShouldClick := PtInRect(ClientRect, Point(X, Y)) and Enabled and (not FLoading);
    FPressed := False;
    if LShouldClick then
      TriggerBounceMotion;
    Invalidate;

    if LShouldClick then
      Click;
  end;
end;

procedure TFluiButton.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if (not Enabled) or FLoading then
    Exit;

  if Key = VK_SPACE then
  begin
    Key := 0;
    if not FSpacePressed then
    begin
      FSpacePressed := True;
      FPressed := True;
      TriggerClickMotion(Width * 0.5, Height * 0.5);
      Invalidate;
    end;
  end
  else if Key = VK_RETURN then
  begin
    Key := 0;
    TriggerClickMotion(Width * 0.5, Height * 0.5);
    TriggerBounceMotion;
    Click;
  end;
end;

procedure TFluiButton.KeyUp(var Key: Word; Shift: TShiftState);
begin
  inherited KeyUp(Key, Shift);
  if Key = VK_SPACE then
  begin
    Key := 0;
    if FSpacePressed then
    begin
      FSpacePressed := False;
      FPressed := False;
      if Enabled and (not FLoading) then
        TriggerBounceMotion;
      Invalidate;
      if Enabled and (not FLoading) then
        Click;
    end;
  end;
end;

procedure TFluiButton.DoEnter;
begin
  inherited DoEnter;
  Invalidate;
end;

procedure TFluiButton.DoExit;
begin
  inherited DoExit;
  if FSpacePressed or FPressed then
  begin
    FSpacePressed := False;
    FPressed := False;
  end;
  Invalidate;
end;

procedure TFluiButton.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  FHovered := True;
  TriggerShimmerMotion;
  UpdateMotionTimer;
  Invalidate;
end;

procedure TFluiButton.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  FHovered := False;
  FHasMousePos := False;
  UpdateMotionTimer;
  Invalidate;
end;

procedure TFluiButton.CMEnabledChanged(var Message: TMessage);
begin
  inherited;
  if not Enabled then
  begin
    FHovered := False;
    FPressed := False;
    FMouseDownCaptured := False;
    FSpacePressed := False;
    FLiftProgress := 0.0;
    FShimmerActive := False;
    FRippleActive := False;
    FPulseActive := False;
    FBounceActive := False;
  end;
  UpdateMotionTimer;
  Invalidate;
end;

procedure TFluiButton.CMFontChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

procedure TFluiButton.CMTextChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

procedure TFluiButton.CMDialogKey(var Message: TCMDialogKey);
begin
  if (((Message.CharCode = VK_RETURN) and FDefault) or
      ((Message.CharCode = VK_ESCAPE) and FCancel)) and
     (KeyDataToShiftState(Message.KeyData) = []) and
     CanFocus and Enabled and (not FLoading) then
  begin
    Click;
    Message.Result := 1;
  end
  else
    inherited;
end;

procedure TFluiButton.CMDialogChar(var Message: TCMDialogChar);
begin
  if IsAccel(Message.CharCode, Caption) and CanFocus and Enabled and (not FLoading) then
  begin
    Click;
    Message.Result := 1;
  end
  else
    inherited;
end;

procedure TFluiButton.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  inherited;
  Message.Result := Message.Result or DLGC_BUTTON;
end;

procedure TFluiButton.WMSetCursor(var Message: TWMSetCursor);
begin
  if (not (csDesigning in ComponentState)) and (Message.HitTest = HTCLIENT) and
     (FLoading or (not Enabled)) then
  begin
    Winapi.Windows.SetCursor(Winapi.Windows.LoadCursor(0, IDC_ARROW));
    Message.Result := 1;
    Exit;
  end;
  inherited;
end;

procedure TFluiButton.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiButton.WMFluiMotionConfig(var Message: TMessage);
begin
  FMotion.Enabled := Message.WParam <> 0;
  FMotion.BorderBeamEnabled := Message.LParam <> 0;
  UpdateMotionTimer;
  Invalidate;
  Message.Result := 1;
end;

procedure Register;
begin
  RegisterComponents('FLUI', [TFluiButton]);
end;

end.
