{ Unit que encapsula o estado compartilhado da simulação (TGameWorld).
  Centraliza entidades, pontuação, vidas, fase atual e serviços de domínio
  para serem acessados de forma organizada pelos diferentes estados do jogo. }
unit GameWorld;

{$mode objfpc}{$H+}

interface

uses
  Generics.Collections, GameTypes, GameEventBus, Paddle, Ball, Brick, PowerUp,
  LaserBolt, Particle, FloatingText, LevelFactory, PhysicsEngine, GameHUD;

type
  { Listas genéricas com posse automática (FreeObjects = True) para cada entidade }
  TBallList = specialize TObjectList<TBall>;
  TPowerUpList = specialize TObjectList<TPowerUp>;
  TLaserList = specialize TObjectList<TLaserBolt>;
  TParticleList = specialize TObjectList<TParticle>;
  TTextList = specialize TObjectList<TFloatingText>;

  { Contêiner do estado completo do jogo compartilhado entre os estados da tela }
  TGameWorld = class
  public
    EventBus: TGameEventBus;
    Physics: TPhysicsEngine;
    HUD: TGameHUD;
    Paddle: TPaddle;
    Balls: TBallList;
    Bricks: TBrickList;
    PowerUps: TPowerUpList;
    Lasers: TLaserList;
    Particles: TParticleList;
    Popups: TTextList;
    Score: Integer;
    Lives: Integer;
    Level: Integer;
    Combo: Integer;
    BaseBallSpeed: Double;
    AnimTime: Double;
    ScreenShake: Double;
    RequestQuit: Boolean;
    PendingState: TGameStateKind;
    HasPendingState: Boolean;
    { Cria todas as entidades, listas e subsistemas do mundo do jogo }
    constructor Create;
    { Desinscreve observadores e libera todas as instâncias pertencentes ao mundo }
    destructor Destroy; override;
    { Reinicia pontuação, vidas e carrega novamente a primeira fase }
    procedure ResetGame;
    { Carrega os blocos e parâmetros da fase especificada }
    procedure LoadLevel(LevelNum: Integer);
    { Cria uma nova bola posicionada e presa sobre a raquete }
    procedure SpawnBallOnPaddle;
    { Emite partículas de faísca e detritos na posição de um bloco destruído }
    procedure SpawnBrickExplosion(X, Y: Double; Color: TDosColor; Count: Integer = 8);
    { Sorteia a queda de uma cápsula de power-up na posição informada }
    procedure MaybeSpawnPowerUp(X, Y: Double);
    { Aplica imediatamente o efeito do power-up coletado pelo jogador }
    procedure ApplyPowerUp(Kind: TPowerUpKind; X, Y: Double);
    { Conta quantos blocos destrutíveis ainda restam ativos na fase }
    function CountDestructibleBricks: Integer;
    { Informa se alguma bola ativa está sob o efeito de Fireball }
    function HasAnyFireBall: Boolean;
    { Informa se alguma bola ativa está com velocidade reduzida (Slow-Mo) }
    function HasAnySlowBall: Boolean;
    { Agenda uma transição segura para o próximo estado no loop principal }
    procedure TransitionTo(NewState: TGameStateKind);
  end;

implementation

constructor TGameWorld.Create;
begin
  inherited Create;
  EventBus := TGameEventBus.Create;
  Physics := TPhysicsEngine.Create(EventBus);
  HUD := TGameHUD.Create;
  EventBus.Subscribe(HUD);

  Paddle := TPaddle.Create;
  Balls := TBallList.Create(True);
  Bricks := TBrickList.Create(True);
  PowerUps := TPowerUpList.Create(True);
  Lasers := TLaserList.Create(True);
  Particles := TParticleList.Create(True);
  Popups := TTextList.Create(True);

  Score := 0;
  Lives := INITIAL_LIVES;
  Level := 1;
  Combo := 0;
  BaseBallSpeed := BALL_BASE_SPEED;
  AnimTime := 0;
  ScreenShake := 0;
  RequestQuit := False;
  HasPendingState := False;
end;

destructor TGameWorld.Destroy;
begin
  EventBus.Unsubscribe(HUD);
  Popups.Free;
  Particles.Free;
  Lasers.Free;
  PowerUps.Free;
  Bricks.Free;
  Balls.Free;
  Paddle.Free;
  Physics.Free;
  HUD.Free;
  EventBus.Free;
  inherited Destroy;
end;

procedure TGameWorld.TransitionTo(NewState: TGameStateKind);
begin
  PendingState := NewState;
  HasPendingState := True;
end;

procedure TGameWorld.ResetGame;
begin
  Score := 0;
  Lives := INITIAL_LIVES;
  Level := 1;
  Combo := 0;
  HUD.ResetStatus;
  LoadLevel(1);
end;

procedure TGameWorld.LoadLevel(LevelNum: Integer);
begin
  Level := ClampInt(LevelNum, 1, TLevelFactory.TotalLevels);
  BaseBallSpeed := TLevelFactory.BuildLevel(Level, Bricks);
  Paddle.Reset;
  PowerUps.Clear;
  Lasers.Clear;
  Particles.Clear;
  Popups.Clear;
  Combo := 0;
  SpawnBallOnPaddle;
end;

procedure TGameWorld.SpawnBallOnPaddle;
var
  NewBall: TBall;
begin
  Balls.Clear;
  NewBall := TBall.Create(Paddle.CenterX, Paddle.Y - 1, BaseBallSpeed);
  NewBall.AttachToPaddle(Paddle);
  Balls.Add(NewBall);
end;

procedure TGameWorld.SpawnBrickExplosion(X, Y: Double; Color: TDosColor; Count: Integer);
const
  SPARKS: array[0..3] of string = ('*', '·', '+', '°');
var
  I: Integer;
  Angle, Speed: Double;
begin
  for I := 0 to Count - 1 do
  begin
    Angle := Random * 2.0 * Pi;
    Speed := 4.0 + Random * 12.0;
    Particles.Add(TParticle.Create(
      X, Y,
      Cos(Angle) * Speed * 1.4,
      Sin(Angle) * Speed * 0.7 - 3.0,
      0.35 + Random * 0.4,
      Color,
      SPARKS[Random(Length(SPARKS))]
    ));
  end;
end;

procedure TGameWorld.MaybeSpawnPowerUp(X, Y: Double);
var
  Roll: Integer;
  Kind: TPowerUpKind;
begin
  if Random(100) >= 24 then
  begin
    Exit;
  end;

  Roll := Random(100);
  if Roll < 22 then
  begin
    Kind := puExpand;
  end
  else if Roll < 38 then
  begin
    Kind := puMultiBall;
  end
  else if Roll < 54 then
  begin
    Kind := puLaser;
  end
  else if Roll < 68 then
  begin
    Kind := puFireBall;
  end
  else if Roll < 82 then
  begin
    Kind := puSlow;
  end
  else if Roll < 92 then
  begin
    Kind := puShrink;
  end
  else
  begin
    Kind := puExtraLife;
  end;

  PowerUps.Add(TPowerUp.Create(X, Y, Kind));
end;

procedure TGameWorld.ApplyPowerUp(Kind: TPowerUpKind; X, Y: Double);
var
  I, CurCount: Integer;
  SrcBall, NewBall: TBall;
begin
  EventBus.Publish(MakeEvent(gePowerUpCollected, X, Y, 100,
    TPowerUp.ColorOf(Kind), TPowerUp.TitleOf(Kind)));
  Score := Score + 100;
  HUD.UpdateHighScore(Score);
  Popups.Add(TFloatingText.Create(X, Y - 1, TPowerUp.TitleOf(Kind), TPowerUp.ColorOf(Kind), 1.1));

  case Kind of
    puExpand:
      Paddle.SetWidthModifier(Paddle.Width + 4, POWERUP_DURATION);
    puShrink:
      Paddle.SetWidthModifier(Paddle.Width - 2, POWERUP_DURATION * 0.8);
    puLaser:
      Paddle.EnableLaser(POWERUP_DURATION);
    puSlow:
      begin
        for I := 0 to Balls.Count - 1 do
        begin
          Balls[I].EnableSlow(POWERUP_DURATION);
        end;
      end;
    puFireBall:
      begin
        for I := 0 to Balls.Count - 1 do
        begin
          Balls[I].EnableFire(POWERUP_DURATION);
        end;
      end;
    puExtraLife:
      begin
        if Lives < MAX_LIVES then
        begin
          Inc(Lives);
        end;
      end;
    puMultiBall:
      begin
        CurCount := Balls.Count;
        if CurCount > 0 then
        begin
          SrcBall := Balls[0];
          if SrcBall.StuckToPaddle then
          begin
            SrcBall.Launch(Paddle);
          end;
          if CurCount < 5 then
          begin
            NewBall := TBall.Create(SrcBall.Pos.X, SrcBall.Pos.Y, BaseBallSpeed);
            NewBall.SetVelocityFromAngle(-0.55);
            Balls.Add(NewBall);
          end;
          if CurCount + 1 < 5 then
          begin
            NewBall := TBall.Create(SrcBall.Pos.X, SrcBall.Pos.Y, BaseBallSpeed);
            NewBall.SetVelocityFromAngle(0.55);
            Balls.Add(NewBall);
          end;
        end;
      end;
  end;
end;

function TGameWorld.CountDestructibleBricks: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Bricks.Count - 1 do
  begin
    if Bricks[I].IsDestructible then
    begin
      Inc(Result);
    end;
  end;
end;

function TGameWorld.HasAnyFireBall: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to Balls.Count - 1 do
  begin
    if Balls[I].IsFireBall then
    begin
      Exit(True);
    end;
  end;
end;

function TGameWorld.HasAnySlowBall: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to Balls.Count - 1 do
  begin
    if Balls[I].IsSlowed then
    begin
      Exit(True);
    end;
  end;
end;

end.
