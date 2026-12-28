{ Unit que define a bola do jogo.
  Suporta posicionamento sub-célula, rastro de cometa, estado presa à raquete
  antes do lançamento e os efeitos temporários Fireball e Slow-Mo. }
unit Ball;

{$mode objfpc}{$H+}

interface

uses
  Math, GameTypes, ScreenBuffer, Paddle;

const
  { Quantidade máxima de posições armazenadas para desenhar o rastro da bola }
  BALL_TRAIL_LEN = 5;

type
  { Entidade que representa uma bola em movimento na arena }
  TBall = class
  private
    FPos: TVec2;
    FVel: TVec2;
    FSpeed: Double;
    FStuckToPaddle: Boolean;
    FStuckOffset: Double;
    FFireTimer: Double;
    FSlowTimer: Double;
    FTrail: array[0..BALL_TRAIL_LEN - 1] of TVec2;
    FTrailCount: Integer;
    FTrailAccum: Double;
  public
    { Cria uma nova bola na posição e velocidade base informadas }
    constructor Create(AX, AY: Double; ASpeed: Double);
    { Calcula o vetor velocidade a partir de um ângulo em radianos }
    procedure SetVelocityFromAngle(AngleRad: Double);
    { Atualiza o histórico circular de posições usado para renderizar o rastro }
    procedure UpdateTrail(Dt: Double);
    { Prende a bola no topo da raquete aguardando o comando de lançamento }
    procedure AttachToPaddle(APaddle: TPaddle);
    { Solta a bola da raquete com um ângulo inicial variado }
    procedure Launch(APaddle: TPaddle);
    { Ativa o efeito Fireball (atravessa blocos destrutíveis) pela duração dada }
    procedure EnableFire(Duration: Double);
    { Ativa o efeito de câmera lenta pela duração informada }
    procedure EnableSlow(Duration: Double);
    { Decrementa os temporizadores de Fireball e Slow-Mo }
    procedure UpdateTimers(Dt: Double);
    { Informa se o efeito Fireball está ativo }
    function IsFireBall: Boolean; inline;
    { Informa se o efeito Slow-Mo está ativo }
    function IsSlowed: Boolean; inline;
    { Retorna a velocidade efetiva atual considerando o modificador de lentidão }
    function EffectiveSpeed: Double;
    { Renderiza o rastro e a bola no buffer de tela }
    procedure Render(Buf: TScreenBuffer);
    property Pos: TVec2 read FPos write FPos;
    property Vel: TVec2 read FVel write FVel;
    property Speed: Double read FSpeed write FSpeed;
    property StuckToPaddle: Boolean read FStuckToPaddle write FStuckToPaddle;
    property StuckOffset: Double read FStuckOffset write FStuckOffset;
    property FireTimer: Double read FFireTimer;
    property SlowTimer: Double read FSlowTimer;
  end;

implementation

constructor TBall.Create(AX, AY: Double; ASpeed: Double);
begin
  inherited Create;
  FPos := Vec2(AX, AY);
  FSpeed := ClampDouble(ASpeed, BALL_MIN_SPEED, BALL_MAX_SPEED);
  FVel := Vec2(0.0, -FSpeed);
  FStuckToPaddle := False;
  FStuckOffset := 0;
  FFireTimer := 0;
  FSlowTimer := 0;
  FTrailCount := 0;
  FTrailAccum := 0;
end;

procedure TBall.SetVelocityFromAngle(AngleRad: Double);
var
  Spd: Double;
begin
  Spd := EffectiveSpeed;
  { Caracteres de terminal são ~2x mais altos que largos; ajusta X para ângulos naturais }
  FVel.X := Sin(AngleRad) * Spd * 1.45;
  FVel.Y := -Cos(AngleRad) * Spd;
end;

procedure TBall.UpdateTrail(Dt: Double);
var
  I: Integer;
begin
  if FStuckToPaddle then
  begin
    FTrailCount := 0;
    Exit;
  end;
  FTrailAccum := FTrailAccum + Dt;
  if FTrailAccum >= 0.025 then
  begin
    FTrailAccum := 0;
    for I := BALL_TRAIL_LEN - 1 downto 1 do
    begin
      FTrail[I] := FTrail[I - 1];
    end;
    FTrail[0] := FPos;
    if FTrailCount < BALL_TRAIL_LEN then
    begin
      Inc(FTrailCount);
    end;
  end;
end;

procedure TBall.AttachToPaddle(APaddle: TPaddle);
begin
  FStuckToPaddle := True;
  FStuckOffset := APaddle.Width * 0.5;
  FPos.X := APaddle.X + FStuckOffset;
  FPos.Y := APaddle.Y - 1;
  FTrailCount := 0;
end;

procedure TBall.Launch(APaddle: TPaddle);
var
  OffsetNorm, Angle: Double;
begin
  FStuckToPaddle := False;
  OffsetNorm := (FStuckOffset / Max(1, APaddle.Width)) - 0.5;
  Angle := OffsetNorm * 1.1;
  if Abs(Angle) < 0.22 then
  begin
    if Random(2) = 0 then
    begin
      Angle := -0.32;
    end
    else
    begin
      Angle := 0.32;
    end;
  end;
  SetVelocityFromAngle(Angle);
end;

procedure TBall.EnableFire(Duration: Double);
begin
  FFireTimer := Duration;
end;

procedure TBall.EnableSlow(Duration: Double);
begin
  FSlowTimer := Duration;
end;

procedure TBall.UpdateTimers(Dt: Double);
begin
  if FFireTimer > 0 then
  begin
    FFireTimer := Max(0.0, FFireTimer - Dt);
  end;
  if FSlowTimer > 0 then
  begin
    FSlowTimer := Max(0.0, FSlowTimer - Dt);
  end;
end;

function TBall.IsFireBall: Boolean; inline;
begin
  Result := FFireTimer > 0;
end;

function TBall.IsSlowed: Boolean; inline;
begin
  Result := FSlowTimer > 0;
end;

function TBall.EffectiveSpeed: Double;
begin
  if FSlowTimer > 0 then
  begin
    Result := Max(BALL_MIN_SPEED, FSpeed * 0.65);
  end
  else
  begin
    Result := FSpeed;
  end;
end;

procedure TBall.Render(Buf: TScreenBuffer);
var
  I, TX, TY: Integer;
  TrailCol: TDosColor;
begin
  for I := FTrailCount - 1 downto 0 do
  begin
    TX := Round(FTrail[I].X);
    TY := Round(FTrail[I].Y);
    if (TX >= FIELD_LEFT) and (TX <= FIELD_RIGHT) and (TY >= FIELD_TOP) and (TY <= FIELD_BOTTOM) then
    begin
      if IsFireBall then
      begin
        if I < 2 then
        begin
          TrailCol := dcLightRed;
        end
        else
        begin
          TrailCol := dcRed;
        end;
      end
      else
      begin
        if I < 2 then
        begin
          TrailCol := dcCyan;
        end
        else
        begin
          TrailCol := dcDarkGray;
        end;
      end;

      if I < 2 then
      begin
        Buf.PutCell(TX, TY, '·', TrailCol, dcBlack);
      end
      else
      begin
        Buf.PutCell(TX, TY, '.', TrailCol, dcBlack);
      end;
    end;
  end;

  TX := Round(FPos.X);
  TY := Round(FPos.Y);
  if (TX >= FIELD_LEFT) and (TX <= FIELD_RIGHT) and (TY >= FIELD_TOP) and (TY <= FIELD_BOTTOM) then
  begin
    if IsFireBall then
    begin
      Buf.PutCell(TX, TY, '●', dcYellow, dcRed);
    end
    else
    begin
      Buf.PutCell(TX, TY, '●', dcWhite, dcBlack);
    end;
  end;
end;

end.
