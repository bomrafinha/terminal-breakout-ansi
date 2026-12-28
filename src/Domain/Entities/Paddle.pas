{ Unit que define a raquete controlada pelo jogador.
  Gerencia movimentação horizontal, limites dentro da arena, modificadores
  temporários de largura (Expand/Shrink), modo Laser e flash de impacto. }
unit Paddle;

{$mode objfpc}{$H+}

interface

uses
  Math, GameTypes, ScreenBuffer;

type
  { Entidade que representa a raquete (rebatedor) controlada pelo jogador }
  TPaddle = class
  private
    FX: Double;
    FY: Integer;
    FWidth: Integer;
    FLaserTimer: Double;
    FLaserCooldown: Double;
    FExpandTimer: Double;
    FShrinkTimer: Double;
    FHitFlashTimer: Double;
    FLastDir: Double;
  public
    { Cria a raquete já posicionada e com atributos padrão }
    constructor Create;
    { Restaura posição central, largura base e zera todos os temporizadores }
    procedure Reset;
    { Atualiza posição conforme direção pressionada e decrementa timers ativos }
    procedure Update(Dt: Double; MoveLeft, MoveRight: Boolean);
    { Altera temporariamente a largura da raquete mantendo o centro alinhado }
    procedure SetWidthModifier(NewWidth: Integer; Duration: Double);
    { Ativa os canhões laser laterais pela duração informada (em segundos) }
    procedure EnableLaser(Duration: Double);
    { Verifica se o modo laser está ativo e fora do tempo de recarga }
    function CanFireLaser: Boolean;
    { Reinicia o tempo de recarga após disparar uma rajada de laser }
    procedure ConsumeLaserCooldown;
    { Dispara um breve brilho visual quando a bola atinge a raquete }
    procedure TriggerFlash;
    { Retorna a coordenada X da borda esquerda da raquete }
    function LeftEdge: Double; inline;
    { Retorna a coordenada X da borda direita da raquete }
    function RightEdge: Double; inline;
    { Retorna a coordenada X central da raquete }
    function CenterX: Double; inline;
    { Informa se o power-up de laser está ativo no momento }
    function HasLaser: Boolean; inline;
    { Renderiza a raquete no buffer de tela utilizando cores e glifos DOS }
    procedure Render(Buf: TScreenBuffer);
    property X: Double read FX write FX;
    property Y: Integer read FY;
    property Width: Integer read FWidth;
    property LaserTimer: Double read FLaserTimer;
    property ExpandTimer: Double read FExpandTimer;
    property ShrinkTimer: Double read FShrinkTimer;
    property LastDir: Double read FLastDir;
  end;

implementation

constructor TPaddle.Create;
begin
  inherited Create;
  Reset;
end;

procedure TPaddle.Reset;
begin
  FWidth := PADDLE_BASE_WIDTH;
  FX := FIELD_LEFT + (FIELD_WIDTH - FWidth) * 0.5;
  FY := PADDLE_Y;
  FLaserTimer := 0;
  FLaserCooldown := 0;
  FExpandTimer := 0;
  FShrinkTimer := 0;
  FHitFlashTimer := 0;
  FLastDir := 0;
end;

procedure TPaddle.Update(Dt: Double; MoveLeft, MoveRight: Boolean);
var
  Dir: Double;
begin
  Dir := 0;
  if MoveLeft then
  begin
    Dir := Dir - 1.0;
  end;
  if MoveRight then
  begin
    Dir := Dir + 1.0;
  end;
  FLastDir := Dir;

  FX := FX + Dir * PADDLE_SPEED * Dt;
  FX := ClampDouble(FX, FIELD_LEFT, FIELD_RIGHT - FWidth + 1);

  if FLaserTimer > 0 then
  begin
    FLaserTimer := Max(0.0, FLaserTimer - Dt);
  end;
  if FLaserCooldown > 0 then
  begin
    FLaserCooldown := Max(0.0, FLaserCooldown - Dt);
  end;
  if FHitFlashTimer > 0 then
  begin
    FHitFlashTimer := Max(0.0, FHitFlashTimer - Dt);
  end;

  if FExpandTimer > 0 then
  begin
    FExpandTimer := Max(0.0, FExpandTimer - Dt);
    if (FExpandTimer = 0) and (FShrinkTimer = 0) then
    begin
      FX := FX + (FWidth - PADDLE_BASE_WIDTH) * 0.5;
      FWidth := PADDLE_BASE_WIDTH;
      FX := ClampDouble(FX, FIELD_LEFT, FIELD_RIGHT - FWidth + 1);
    end;
  end;

  if FShrinkTimer > 0 then
  begin
    FShrinkTimer := Max(0.0, FShrinkTimer - Dt);
    if (FShrinkTimer = 0) and (FExpandTimer = 0) then
    begin
      FX := FX + (FWidth - PADDLE_BASE_WIDTH) * 0.5;
      FWidth := PADDLE_BASE_WIDTH;
      FX := ClampDouble(FX, FIELD_LEFT, FIELD_RIGHT - FWidth + 1);
    end;
  end;
end;

procedure TPaddle.SetWidthModifier(NewWidth: Integer; Duration: Double);
var
  OldCenter: Double;
begin
  OldCenter := CenterX;
  FWidth := ClampInt(NewWidth, PADDLE_MIN_WIDTH, PADDLE_MAX_WIDTH);
  FX := ClampDouble(OldCenter - FWidth * 0.5, FIELD_LEFT, FIELD_RIGHT - FWidth + 1);
  if FWidth > PADDLE_BASE_WIDTH then
  begin
    FExpandTimer := Duration;
    FShrinkTimer := 0;
  end
  else if FWidth < PADDLE_BASE_WIDTH then
  begin
    FShrinkTimer := Duration;
    FExpandTimer := 0;
  end;
end;

procedure TPaddle.EnableLaser(Duration: Double);
begin
  FLaserTimer := Duration;
end;

function TPaddle.CanFireLaser: Boolean;
begin
  Result := (FLaserTimer > 0) and (FLaserCooldown <= 0);
end;

procedure TPaddle.ConsumeLaserCooldown;
begin
  FLaserCooldown := LASER_COOLDOWN;
end;

procedure TPaddle.TriggerFlash;
begin
  FHitFlashTimer := 0.12;
end;

function TPaddle.LeftEdge: Double; inline;
begin
  Result := FX;
end;

function TPaddle.RightEdge: Double; inline;
begin
  Result := FX + FWidth;
end;

function TPaddle.CenterX: Double; inline;
begin
  Result := FX + FWidth * 0.5;
end;

function TPaddle.HasLaser: Boolean; inline;
begin
  Result := FLaserTimer > 0;
end;

procedure TPaddle.Render(Buf: TScreenBuffer);
var
  StartX, I: Integer;
  CapColor, BodyColor: TDosColor;
begin
  StartX := Round(FX);
  if FHitFlashTimer > 0 then
  begin
    CapColor := dcWhite;
    BodyColor := dcYellow;
  end
  else if HasLaser then
  begin
    CapColor := dcLightRed;
    BodyColor := dcLightCyan;
  end
  else
  begin
    CapColor := dcYellow;
    BodyColor := dcLightCyan;
  end;

  for I := 0 to FWidth - 1 do
  begin
    if (I = 0) or (I = FWidth - 1) then
    begin
      if HasLaser then
      begin
        Buf.PutCell(StartX + I, FY, '▲', CapColor, dcBlue);
      end
      else
      begin
        Buf.PutCell(StartX + I, FY, '█', CapColor, dcBlack);
      end;
    end
    else if (I = 1) or (I = FWidth - 2) then
    begin
      Buf.PutCell(StartX + I, FY, '▓', BodyColor, dcBlue);
    end
    else
    begin
      Buf.PutCell(StartX + I, FY, '▀', BodyColor, dcBlue);
    end;
  end;
end;

end.
