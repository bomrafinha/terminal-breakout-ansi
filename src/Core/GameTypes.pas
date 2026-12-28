{ Unit central de tipos, constantes e funções auxiliares puras do jogo.
  Define as dimensões da tela clássica DOS (80x24), a paleta de cores,
  estruturas de dados (records), enumerações e utilitários matemáticos inline. }
unit GameTypes;

{$mode objfpc}{$H+}

interface

const
  { Dimensões clássicas do modo texto DOS (80 colunas x 24 linhas) }
  SCREEN_WIDTH  = 80;
  SCREEN_HEIGHT = 24;

  { Limites internos da área jogável (excluindo as bordas) }
  FIELD_LEFT   = 2;
  FIELD_TOP    = 2;
  FIELD_RIGHT  = 57;
  FIELD_BOTTOM = 23;
  FIELD_WIDTH  = FIELD_RIGHT - FIELD_LEFT + 1;   { 56 colunas }
  FIELD_HEIGHT = FIELD_BOTTOM - FIELD_TOP + 1;   { 22 linhas }

  { Posicionamento e largura do painel lateral direito (HUD) }
  SIDEBAR_LEFT  = 60;
  SIDEBAR_WIDTH = 19;

  { Dimensões da grade de blocos dentro da área jogável }
  BRICK_COLS       = 11;
  BRICK_ROWS       = 9;
  BRICK_WIDTH      = 5;  { 11 * 5 = 55 colunas, ajustado para caber nas 56 }
  BRICK_HEIGHT     = 1;
  BRICK_ORIGIN_X   = FIELD_LEFT + 1;
  BRICK_ORIGIN_Y   = FIELD_TOP + 2;

  { Constantes de temporização e controle do loop principal }
  TARGET_FPS       = 60;
  FRAME_TIME_MS    = 1000 div TARGET_FPS;
  MAX_DELTA_TIME   = 0.05; { Limita dt a 50ms para evitar atravessar colisores }

  { Parâmetros padrão de jogabilidade }
  INITIAL_LIVES      = 3;
  MAX_LIVES          = 5;
  PADDLE_BASE_WIDTH  = 9;
  PADDLE_MIN_WIDTH   = 5;
  PADDLE_MAX_WIDTH   = 15;
  PADDLE_Y           = FIELD_BOTTOM - 1;
  PADDLE_SPEED       = 52.0;
  BALL_BASE_SPEED    = 16.5;
  BALL_MAX_SPEED     = 31.0;
  BALL_MIN_SPEED     = 11.0;
  POWERUP_DURATION   = 10.0;
  LASER_COOLDOWN     = 0.28;
  HIGHSCORE_FILE     = 'breakout_hiscore.dat';

type
  { Paleta clássica de 16 cores do padrão DOS CGA/EGA/VGA }
  TDosColor = (
    dcBlack = 0,
    dcBlue = 1,
    dcGreen = 2,
    dcCyan = 3,
    dcRed = 4,
    dcMagenta = 5,
    dcBrown = 6,
    dcLightGray = 7,
    dcDarkGray = 8,
    dcLightBlue = 9,
    dcLightGreen = 10,
    dcLightCyan = 11,
    dcLightRed = 12,
    dcLightMagenta = 13,
    dcYellow = 14,
    dcWhite = 15
  );

  { Vetor bidimensional em ponto flutuante usado para física e movimento suave }
  TVec2 = record
    X: Double;
    Y: Double;
  end;

  { Célula discreta da tela virtual utilizada no double-buffering ANSI }
  TScreenCell = record
    Glyph: string[4];  { Caractere UTF-8 (suporta molduras e blocos gráficos) }
    FG: TDosColor;     { Cor de primeiro plano (texto) }
    BG: TDosColor;     { Cor de fundo }
  end;

  { Ações normalizadas de entrada, desacopladas dos códigos brutos de tecla }
  TInputAction = (
    iaNone,
    iaLeft,
    iaRight,
    iaLaunch,
    iaPause,
    iaQuit,
    iaRestart,
    iaToggleSound,
    iaConfirm
  );

  { Estado consolidado da entrada do jogador em um frame }
  TInputState = record
    LeftHeld: Boolean;         { Indica se o comando para esquerda está pressionado }
    RightHeld: Boolean;        { Indica se o comando para direita está pressionado }
    LastAction: TInputAction;  { Última ação discreta disparada neste frame }
  end;

  { Estados de alto nível da máquina de estados do jogo (State Pattern) }
  TGameStateKind = (
    gsTitle,
    gsPlaying,
    gsPaused,
    gsLevelClear,
    gsGameOver,
    gsVictory
  );

  { Tipos (arquétipos) de blocos presentes nas fases }
  TBrickKind = (
    bkNone,       { Espaço vazio }
    bkSoft,       { 1 HP - bloco colorido comum }
    bkMedium,     { 2 HP - bloco reforçado }
    bkHard,       { 3 HP - bloco blindado }
    bkGold,       { Bloco dourado indestrutível }
    bkExplosive   { Bloco TNT que explode vizinhos em raio 3x3 }
  );

  { Tipos de cápsulas de power-up que podem cair ao destruir blocos }
  TPowerUpKind = (
    puExpand,     { [E] Aumenta a largura da raquete }
    puShrink,     { [S] Diminui a largura da raquete (perigo) }
    puMultiBall,  { [M] Gera bolas extras }
    puSlow,       { [W] Reduz a velocidade das bolas }
    puLaser,      { [L] Permite disparar lasers duplos }
    puFireBall,   { [F] Bola atravessa blocos destrutíveis }
    puExtraLife   { [+] Concede uma vida extra }
  );

  { Tipos de eventos de domínio publicados pelo barramento (Observer Pattern) }
  TGameEventKind = (
    geScoreChanged,
    geBrickHit,
    geBrickDestroyed,
    geWallHit,
    gePaddleHit,
    gePowerUpSpawned,
    gePowerUpCollected,
    geLaserFired,
    geLifeLost,
    geComboUpdated,
    geLevelCleared,
    geGameOver,
    geVictory,
    geBallLaunched
  );

  { Estrutura que carrega os dados de um evento disparado durante a partida }
  TGameEvent = record
    Kind: TGameEventKind;
    X: Double;
    Y: Double;
    Value: Integer;
    Color: TDosColor;
    LabelText: string[24];
  end;

{ Cria e retorna um vetor 2D com as coordenadas informadas }
function Vec2(AX, AY: Double): TVec2; inline;
{ Restringe um valor real (Double) ao intervalo fechado [MinVal, MaxVal] }
function ClampDouble(Value, MinVal, MaxVal: Double): Double; inline;
{ Restringe um valor inteiro ao intervalo fechado [MinVal, MaxVal] }
function ClampInt(Value, MinVal, MaxVal: Integer): Integer; inline;
{ Monta uma célula de vídeo com caractere e cores de frente/fundo }
function MakeCell(const AGlyph: string; AFG, ABG: TDosColor): TScreenCell; inline;
{ Compara duas células de vídeo para detectar alterações no double-buffer }
function CellsEqual(const A, B: TScreenCell): Boolean; inline;
{ Cria uma estrutura de evento de domínio com parâmetros opcionais }
function MakeEvent(AKind: TGameEventKind; AX: Double = 0; AY: Double = 0;
  AValue: Integer = 0; AColor: TDosColor = dcWhite; const ALabel: string = ''): TGameEvent; inline;

implementation

function Vec2(AX, AY: Double): TVec2; inline;
begin
  Result.X := AX;
  Result.Y := AY;
end;

function ClampDouble(Value, MinVal, MaxVal: Double): Double; inline;
begin
  if Value < MinVal then
  begin
    Result := MinVal;
  end
  else if Value > MaxVal then
  begin
    Result := MaxVal;
  end
  else
  begin
    Result := Value;
  end;
end;

function ClampInt(Value, MinVal, MaxVal: Integer): Integer; inline;
begin
  if Value < MinVal then
  begin
    Result := MinVal;
  end
  else if Value > MaxVal then
  begin
    Result := MaxVal;
  end
  else
  begin
    Result := Value;
  end;
end;

function MakeCell(const AGlyph: string; AFG, ABG: TDosColor): TScreenCell; inline;
begin
  Result.Glyph := AGlyph;
  Result.FG := AFG;
  Result.BG := ABG;
end;

function CellsEqual(const A, B: TScreenCell): Boolean; inline;
begin
  Result := (A.FG = B.FG) and (A.BG = B.BG) and (A.Glyph = B.Glyph);
end;

function MakeEvent(AKind: TGameEventKind; AX: Double; AY: Double;
  AValue: Integer; AColor: TDosColor; const ALabel: string): TGameEvent; inline;
begin
  Result.Kind := AKind;
  Result.X := AX;
  Result.Y := AY;
  Result.Value := AValue;
  Result.Color := AColor;
  Result.LabelText := ALabel;
end;

end.
