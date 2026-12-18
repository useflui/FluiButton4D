object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiButton4D - Demonstra'#231#227'o Interativa'
  ClientHeight = 760
  ClientWidth = 1040
  Color = clWhite
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Google Sans'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 15
  object imgFlui: TImage
    Left = 20
    Top = 10
    Width = 174
    Height = 76
    Center = True
    Proportional = True
  end
  object lbTitleSettings: TLabel
    Left = 204
    Top = 30
    Width = 220
    Height = 30
    Caption = 'Configura'#231#245'es | Props'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 1775640
    Font.Height = -21
    Font.Name = 'Google Sans'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object pnlPreviewContainer: TPanel
    Left = 440
    Top = 0
    Width = 600
    Height = 760
    Align = alRight
    BevelOuter = bvNone
    Color = 16316664
    ParentBackground = False
    TabOrder = 0
    object pnlHeroCard: TPanel
      Left = 20
      Top = 18
      Width = 560
      Height = 204
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lbPreviewTitle: TLabel
        Left = 18
        Top = 14
        Width = 320
        Height = 20
        Caption = 'Pr'#233'-visualiza'#231#227'o ao Vivo (TFluiButton)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -14
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbClickCounter: TLabel
        Left = 420
        Top = 15
        Width = 122
        Height = 18
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Cliques: 0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -12
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbPreviewHint: TLabel
        Left = 18
        Top = 36
        Width = 524
        Height = 15
        Caption = 'Teste hover, clique, Tab/Space/Enter, loading, '#237'cones vetoriais e badges em tempo real.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
      object pnlHeroStage: TPanel
        Left = 18
        Top = 58
        Width = 524
        Height = 104
        BevelKind = bkFlat
        BevelOuter = bvNone
        Color = 16448250
        ParentBackground = False
        TabOrder = 0
      end
      object lbEventStatus: TLabel
        Left = 18
        Top = 172
        Width = 524
        Height = 18
        AutoSize = False
        Caption = #218'ltimo evento: aguardando intera'#231#227'o...'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object pnlVariantsCard: TPanel
      Left = 20
      Top = 236
      Width = 560
      Height = 186
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object lbVariantsTitle: TLabel
        Left = 18
        Top = 14
        Width = 420
        Height = 20
        Caption = 'Todas as 8 Variantes (UIAble '#8226' Shadcn + Base UI)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbVariantsHint: TLabel
        Left = 18
        Top = 156
        Width = 520
        Height = 15
        Caption = 'Clique em qualquer variante para disparar OnClick e testar o comportamento visual.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlShowcaseCard: TPanel
      Left = 20
      Top = 436
      Width = 560
      Height = 306
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 2
      object lbShowcaseTitle: TLabel
        Left = 18
        Top = 14
        Width = 510
        Height = 20
        Caption = 'Tamanhos, Formas, '#205'cones, Badge, Desabilitado e Loading Ass'#237'ncrono'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbIconsRowCaption: TLabel
        Left = 18
        Top = 232
        Width = 420
        Height = 15
        Caption = 'Galeria de '#205'cones Vetoriais GDI+ (TFluiButtonGlyph '#8226' bsIcon):'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 92
    Width = 438
    Height = 668
    Anchors = [akLeft, akTop, akBottom]
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    Color = clWhite
    ParentColor = False
    TabOrder = 1
    object gbVariantShape: TGroupBox
      Left = 14
      Top = 6
      Width = 398
      Height = 190
      Caption = ' Variante, Tamanho e Forma '
      TabOrder = 0
      object lbVariant: TLabel
        Left = 14
        Top = 24
        Width = 58
        Height = 15
        Caption = 'Variante:'
      end
      object lbSize: TLabel
        Left = 208
        Top = 24
        Width = 64
        Height = 15
        Caption = 'Tamanho:'
      end
      object lbShape: TLabel
        Left = 14
        Top = 76
        Width = 104
        Height = 15
        Caption = 'Formato (Shape):'
      end
      object lbRounding: TLabel
        Left = 208
        Top = 76
        Width = 136
        Height = 15
        Caption = 'Arredondamento: 8 px'
      end
      object lbBorderWidth: TLabel
        Left = 14
        Top = 130
        Width = 152
        Height = 15
        Caption = 'Espessura Borda: 1,0 px'
      end
      object cbbVariant: TComboBox
        Left = 14
        Top = 42
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = LiveConfigChange
        Items.Strings = (
          'bvDefault (Prim'#225'rio)'
          'bvSecondary (Secund'#225'rio)'
          'bvOutline (Contorno)'
          'bvGhost (Fantasma)'
          'bvDestructive (Destrutivo)'
          'bvLink (Hiperlink)'
          'bvSoft (Suave)'
          'bvGradient (Gradiente)')
      end
      object cbbSize: TComboBox
        Left = 208
        Top = 42
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 1
        OnChange = cbbSizeChange
        Items.Strings = (
          'bsSmall (H=32)'
          'bsMedium (H=38)'
          'bsLarge (H=44)'
          'bsIcon (38x38)'
          'bsCustom')
      end
      object cbbShape: TComboBox
        Left = 14
        Top = 94
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 2
        OnChange = LiveConfigChange
        Items.Strings = (
          'bshRounded'
          'bshPill'
          'bshSquare')
      end
      object tbarRounding: TTrackBar
        Left = 204
        Top = 94
        Width = 182
        Height = 30
        Max = 24
        Min = 0
        Position = 8
        TabOrder = 3
        OnChange = LiveConfigChange
      end
      object tbarBorderWidth: TTrackBar
        Left = 10
        Top = 148
        Width = 376
        Height = 30
        Max = 8
        Min = 0
        Position = 2
        TabOrder = 4
        OnChange = LiveConfigChange
      end
    end
    object gbContent: TGroupBox
      Left = 14
      Top = 204
      Width = 398
      Height = 266
      Caption = ' Texto, '#205'cone e Badge '
      TabOrder = 1
      object lbCaption: TLabel
        Left = 14
        Top = 24
        Width = 100
        Height = 15
        Caption = 'Texto (Caption):'
      end
      object lbLoadingText: TLabel
        Left = 208
        Top = 24
        Width = 114
        Height = 15
        Caption = 'Texto Loading:'
      end
      object lbBadgeText: TLabel
        Left = 14
        Top = 74
        Width = 120
        Height = 15
        Caption = 'Badge (BadgeText):'
      end
      object lbGlyph: TLabel
        Left = 208
        Top = 74
        Width = 110
        Height = 15
        Caption = #205'cone Vetorial:'
      end
      object lbIconPos: TLabel
        Left = 14
        Top = 124
        Width = 106
        Height = 15
        Caption = 'Posi'#231#227'o '#205'cone:'
      end
      object lbIconSize: TLabel
        Left = 208
        Top = 124
        Width = 132
        Height = 15
        Caption = 'Tamanho '#205'cone: 16 px'
      end
      object lbIconSpacing: TLabel
        Left = 14
        Top = 176
        Width = 136
        Height = 15
        Caption = 'Espa'#231'amento: 8 px'
      end
      object edtCaption: TEdit
        Left = 14
        Top = 42
        Width = 178
        Height = 23
        TabOrder = 0
        Text = 'Confirmar A'#231#227'o'
        OnChange = LiveConfigChange
      end
      object edtLoadingText: TEdit
        Left = 208
        Top = 42
        Width = 174
        Height = 23
        TabOrder = 1
        Text = 'Processando...'
        OnChange = LiveConfigChange
      end
      object edtBadgeText: TEdit
        Left = 14
        Top = 92
        Width = 178
        Height = 23
        TabOrder = 2
        Text = 'Pro'
        OnChange = LiveConfigChange
      end
      object cbbGlyph: TComboBox
        Left = 208
        Top = 92
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 3
        OnChange = LiveConfigChange
        Items.Strings = (
          'bgNone'
          'bgPlus'
          'bgCheck'
          'bgTrash'
          'bgDownload'
          'bgArrowRight'
          'bgArrowLeft'
          'bgSearch'
          'bgSend'
          'bgSettings'
          'bgSparkles')
      end
      object cbbIconPos: TComboBox
        Left = 14
        Top = 142
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 4
        OnChange = LiveConfigChange
        Items.Strings = (
          'bipLeft'
          'bipRight'
          'bipTop'
          'bipIconOnly')
      end
      object tbarIconSize: TTrackBar
        Left = 204
        Top = 140
        Width = 182
        Height = 30
        Max = 28
        Min = 10
        Position = 16
        TabOrder = 5
        OnChange = LiveConfigChange
      end
      object tbarIconSpacing: TTrackBar
        Left = 10
        Top = 194
        Width = 376
        Height = 30
        Max = 20
        Min = 0
        Position = 8
        TabOrder = 6
        OnChange = LiveConfigChange
      end
      object btnLoadPicture: TButton
        Left = 14
        Top = 230
        Width = 180
        Height = 26
        Caption = 'Carregar Imagem ('#205'cone)...'
        TabOrder = 7
        OnClick = btnLoadPictureClick
      end
      object btnClearPicture: TButton
        Left = 204
        Top = 230
        Width = 178
        Height = 26
        Caption = 'Limpar Imagem'
        TabOrder = 8
        OnClick = btnClearPictureClick
      end
    end
    object gbMotion: TGroupBox
      Left = 14
      Top = 478
      Width = 398
      Height = 142
      Caption = ' Motion, Micro-Intera'#231#245'es e BorderBeam '
      TabOrder = 2
      object lbHoverEffect: TLabel
        Left = 14
        Top = 76
        Width = 110
        Height = 15
        Caption = 'Efeito Hover:'
      end
      object lbClickEffect: TLabel
        Left = 208
        Top = 76
        Width = 110
        Height = 15
        Caption = 'Efeito Clique:'
      end
      object chkMotionEnabled: TCheckBox
        Left = 14
        Top = 24
        Width = 176
        Height = 17
        Caption = 'Motion Ativo (Enabled)'
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = LiveConfigChange
      end
      object chkBorderBeam: TCheckBox
        Left = 208
        Top = 24
        Width = 174
        Height = 17
        Caption = 'BorderBeam Ativo'
        Checked = True
        State = cbChecked
        TabOrder = 1
        OnClick = LiveConfigChange
      end
      object chkBeamOnHover: TCheckBox
        Left = 14
        Top = 48
        Width = 240
        Height = 17
        Caption = 'BorderBeam somente no Hover'
        TabOrder = 2
        OnClick = LiveConfigChange
      end
      object cbbHoverEffect: TComboBox
        Left = 14
        Top = 94
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 3
        OnChange = LiveConfigChange
        Items.Strings = (
          'bheNone'
          'bheLift (Elevar)'
          'bheShimmer (Brilho)'
          'bheSpotlight (Foco Luz)'
          'bheBorderBeam (Feixe)')
      end
      object cbbClickEffect: TComboBox
        Left = 208
        Top = 94
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 4
        OnChange = LiveConfigChange
        Items.Strings = (
          'bceNone'
          'bceRipple (Onda)'
          'bcePressBounce (Mola)'
          'bcePulse (Pulso)'
          'bceBorderBeamBurst (Feixe Clique)')
      end
    end
    object gbStates: TGroupBox
      Left = 14
      Top = 628
      Width = 398
      Height = 166
      Caption = ' Estados, Sombra e Foco '
      TabOrder = 3
      object lbShadowAlpha: TLabel
        Left = 14
        Top = 74
        Width = 160
        Height = 15
        Caption = 'Opacidade da Sombra: 32'
      end
      object chkLoading: TCheckBox
        Left = 14
        Top = 24
        Width = 176
        Height = 17
        Caption = 'Carregando (Loading)'
        TabOrder = 0
        OnClick = LiveConfigChange
      end
      object chkEnabled: TCheckBox
        Left = 208
        Top = 24
        Width = 170
        Height = 17
        Caption = 'Habilitado (Enabled)'
        Checked = True
        State = cbChecked
        TabOrder = 1
        OnClick = LiveConfigChange
      end
      object chkFocusRing: TCheckBox
        Left = 14
        Top = 48
        Width = 186
        Height = 17
        Caption = 'Anel de Foco (FocusRing)'
        Checked = True
        State = cbChecked
        TabOrder = 2
        OnClick = LiveConfigChange
      end
      object chkShadow: TCheckBox
        Left = 208
        Top = 48
        Width = 174
        Height = 17
        Caption = 'Sombra (DropShadow)'
        Checked = True
        State = cbChecked
        TabOrder = 3
        OnClick = LiveConfigChange
      end
      object tbarShadowAlpha: TTrackBar
        Left = 10
        Top = 92
        Width = 376
        Height = 30
        Frequency = 10
        Max = 120
        Min = 0
        Position = 32
        TabOrder = 4
        OnChange = LiveConfigChange
      end
      object btnFocusPreview: TButton
        Left = 14
        Top = 128
        Width = 180
        Height = 27
        Caption = 'Focar Preview (Focus Ring)'
        TabOrder = 5
        OnClick = btnFocusPreviewClick
      end
      object btnSimulateLoad: TButton
        Left = 204
        Top = 128
        Width = 178
        Height = 27
        Caption = 'Simular Loading (2s)'
        TabOrder = 6
        OnClick = btnSimulateLoadClick
      end
    end
    object gbColors: TGroupBox
      Left = 14
      Top = 802
      Width = 398
      Height = 360
      Caption = ' Cores Personalizadas e Gradiente '
      TabOrder = 4
      object lbButtonColor: TLabel
        Left = 14
        Top = 24
        Width = 114
        Height = 15
        Caption = 'Fundo (ButtonColor):'
      end
      object lbTextColor: TLabel
        Left = 208
        Top = 24
        Width = 108
        Height = 15
        Caption = 'Texto (TextColor):'
      end
      object lbBorderColor: TLabel
        Left = 14
        Top = 74
        Width = 120
        Height = 15
        Caption = 'Borda (BorderColor):'
      end
      object lbHoverColor: TLabel
        Left = 208
        Top = 74
        Width = 116
        Height = 15
        Caption = 'Hover (HoverColor):'
      end
      object lbPressedColor: TLabel
        Left = 14
        Top = 124
        Width = 144
        Height = 15
        Caption = 'Pressionado (Pressed):'
      end
      object lbFocusRingColor: TLabel
        Left = 208
        Top = 124
        Width = 122
        Height = 15
        Caption = 'Anel de Foco (2px):'
      end
      object lbBadgeColor: TLabel
        Left = 14
        Top = 174
        Width = 120
        Height = 15
        Caption = 'Fundo da Badge:'
      end
      object lbBadgeTextColor: TLabel
        Left = 208
        Top = 174
        Width = 116
        Height = 15
        Caption = 'Texto da Badge:'
      end
      object lbGradStart: TLabel
        Left = 14
        Top = 224
        Width = 110
        Height = 15
        Caption = 'Gradiente In'#237'cio:'
      end
      object lbGradEnd: TLabel
        Left = 208
        Top = 224
        Width = 104
        Height = 15
        Caption = 'Gradiente Fim:'
      end
      object lbGradDir: TLabel
        Left = 14
        Top = 274
        Width = 132
        Height = 15
        Caption = 'Dire'#231#227'o do Gradiente:'
      end
      object cbButtonColor: TColorBox
        Left = 14
        Top = 42
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbIncludeNone, cbCustomColor]
        TabOrder = 0
        OnChange = ColorConfigChange
      end
      object cbTextColor: TColorBox
        Left = 208
        Top = 42
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbIncludeNone, cbCustomColor]
        TabOrder = 1
        OnChange = ColorConfigChange
      end
      object cbBorderColor: TColorBox
        Left = 14
        Top = 92
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbIncludeNone, cbCustomColor]
        TabOrder = 2
        OnChange = ColorConfigChange
      end
      object cbHoverColor: TColorBox
        Left = 208
        Top = 92
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbIncludeNone, cbCustomColor]
        TabOrder = 3
        OnChange = ColorConfigChange
      end
      object cbPressedColor: TColorBox
        Left = 14
        Top = 142
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbIncludeNone, cbCustomColor]
        TabOrder = 4
        OnChange = ColorConfigChange
      end
      object cbFocusRingColor: TColorBox
        Left = 208
        Top = 142
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 5
        OnChange = ColorConfigChange
      end
      object cbBadgeColor: TColorBox
        Left = 14
        Top = 192
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbIncludeNone, cbCustomColor]
        TabOrder = 6
        OnChange = ColorConfigChange
      end
      object cbBadgeTextColor: TColorBox
        Left = 208
        Top = 192
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbIncludeNone, cbCustomColor]
        TabOrder = 7
        OnChange = ColorConfigChange
      end
      object cbGradStart: TColorBox
        Left = 14
        Top = 242
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 8
        OnChange = ColorConfigChange
      end
      object cbGradEnd: TColorBox
        Left = 208
        Top = 242
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 9
        OnChange = ColorConfigChange
      end
      object cbbGradDir: TComboBox
        Left = 14
        Top = 292
        Width = 368
        Height = 23
        Style = csDropDownList
        TabOrder = 10
        OnChange = LiveConfigChange
        Items.Strings = (
          'gdHorizontal (Esquerda -> Direita)'
          'gdVertical (Topo -> Base)'
          'gdDiagonalTLBR (Topo-Esq -> Base-Dir)'
          'gdDiagonalBLTR (Base-Esq -> Topo-Dir)')
      end
      object btnResetColors: TButton
        Left = 14
        Top = 324
        Width = 368
        Height = 26
        Caption = 'Restaurar Cores Padr'#227'o da Variante'
        TabOrder = 11
        OnClick = btnResetColorsClick
      end
    end
  end
  object dlgOpenPicture: TOpenDialog
    Filter = 'Imagens (*.png;*.jpg;*.jpeg;*.bmp;*.ico)|*.png;*.jpg;*.jpeg;*.bmp;*.ico|Todos os arquivos (*.*)|*.*'
    Title = 'Selecionar '#205'cone para o Bot'#227'o'
    Left = 360
    Top = 24
  end
  object tmrHeroLoad: TTimer
    Enabled = False
    Interval = 2000
    OnTimer = tmrHeroLoadTimer
    Left = 396
    Top = 24
  end
  object tmrAsyncDemo: TTimer
    Enabled = False
    Interval = 2000
    OnTimer = tmrAsyncDemoTimer
    Left = 432
    Top = 24
  end
end
