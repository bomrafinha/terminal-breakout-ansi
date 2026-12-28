{ Unit que implementa o estado principal de gameplay ativo.
  Orquestra movimentação da raquete, física das bolas, coleta de power-ups,
  lasers, partículas, textos flutuantes, perda de vidas e avanço de fases. }
unit PlayingState;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, Math, GameTypes, ScreenBuffer, Ball, Brick, PowerUp, LaserBolt,
  FloatingText, LevelFactory, BaseGameState;

type
  { Estado responsável por simular e renderizar a partida em andamento }
  TPlayingState = class(TBaseGameState)
  private
    FMoveLeft: Boolean;
    FMoveRight: Boolean;
  public
    { Zera o estado residual de movimento direcional ao entrar em gameplay }
    procedure OnEnter; override;
    { Trata pausa, reinício, lançamento da bola, disparo de laser e direção }
    procedure HandleInput(const Input: TInputState); override;
    { Avança a simulação completa do frame e avalia vitória ou derrota }
    procedure Update(Dt: Double); override;
    { Desenha blocos, power-ups, lasers, partículas, raquete, bolas e popups }
    procedure Render(Buf: TScreenBuffer; SoundOn: Boolean); override;
  end;

implementation

procedure TPlayingState.OnEnter;
begin
  FMoveLeft := False;
  FMoveRight := False;
end;

procedure TPlayingState.HandleInput(const Input: TInputState);
var
  I: Integer;
  LaunchedAny: Boolean;
begin
  inherited HandleInput(Input);

  if Input.LastAction = iaPause then
  begin
    FWorld.TransitionTo(gsPaused);
    Exit;
  end;

  if Input.LastAction = iaRestart then
  begin
    FWorld.ResetGame;
    Exit;
  end;

  if Input.LastAction = iaLaunch then
  begin
    LaunchedAny := False;
    for I := 0 to FWorld.Balls.Count - 1 do
    begin
      if FWorld.Balls[I].StuckToPaddle then
      begin
        FWorld.Balls[I].Launch(FWorld.Paddle);
        LaunchedAny := True;
      end;
    end;
    if LaunchedAny then
    begin
      FWorld.EventBus.Publish(MakeEvent(geBallLaunched, FWorld.Paddle.CenterX, FWorld.Paddle.Y - 1));
    end
    else if FWorld.Paddle.CanFireLaser then
    begin
      FWorld.Lasers.Add(TLaserBolt.Create(FWorld.Paddle.LeftEdge + 1, FWorld.Paddle.Y - 1));
      FWorld.Lasers.Add(TLaserBolt.Create(FWorld.Paddle.RightEdge - 2, FWorld.Paddle.Y - 1));
      FWorld.Paddle.ConsumeLaserCooldown;
      FWorld.EventBus.Publish(MakeEvent(geLaserFired, FWorld.Paddle.CenterX, FWorld.Paddle.Y - 1));
    end;
  end;

  FMoveLeft := Input.LeftHeld;
  FMoveRight := Input.RightHeld;
end;

procedure TPlayingState.Update(Dt: Double);
var
  I, Pts: Integer;
  CurBall: TBall;
  CurBrick: TBrick;
  CurPU: TPowerUp;
  CurLaser: TLaserBolt;
  Lost, Destroyed: Boolean;
begin
  inherited Update(Dt);

  FWorld.Paddle.Update(Dt, FMoveLeft, FMoveRight);

  if FWorld.ScreenShake > 0 then
  begin
    FWorld.ScreenShake := Max(0.0, FWorld.ScreenShake - Dt);
  end;

  for I := 0 to FWorld.Bricks.Count - 1 do
  begin
    FWorld.Bricks[I].Update(Dt);
  end;

  I := FWorld.Balls.Count - 1;
  while I >= 0 do
  begin
    CurBall := FWorld.Balls[I];
    FWorld.Physics.StepBall(CurBall, FWorld.Paddle, FWorld.Bricks, Dt,
      FWorld.Combo, Lost, Pts, CurBrick, Destroyed);
    CurBall.UpdateTrail(Dt);

    if Pts > 0 then
    begin
      FWorld.Score := FWorld.Score + Pts;
      FWorld.HUD.UpdateHighScore(FWorld.Score);
    end;

    if (CurBrick <> nil) and Destroyed then
    begin
      FWorld.SpawnBrickExplosion(CurBrick.Left + CurBrick.Width * 0.5, CurBrick.Top, CurBrick.BaseColor, 9);
      FWorld.MaybeSpawnPowerUp(CurBrick.Left + CurBrick.Width * 0.5, CurBrick.Top);
      if CurBrick.Kind = bkExplosive then
      begin
        FWorld.ScreenShake := 0.22;
        FWorld.SpawnBrickExplosion(CurBrick.Left + CurBrick.Width * 0.5, CurBrick.Top, dcYellow, 16);
        FConsole.Beep;
      end;
      if Pts >= 150 then
      begin
        FWorld.Popups.Add(TFloatingText.Create(CurBrick.Left + CurBrick.Width * 0.5, CurBrick.Top,
          '+' + IntToStr(Pts), dcYellow));
      end;
    end;

    if Lost then
    begin
      FWorld.Balls.Delete(I);
    end;
    Dec(I);
  end;

  if FWorld.Balls.Count = 0 then
  begin
    Dec(FWorld.Lives);
    FWorld.Combo := 0;
    FWorld.ScreenShake := 0.30;
    FConsole.Beep;
    FWorld.EventBus.Publish(MakeEvent(geLifeLost, FWorld.Paddle.CenterX, FWorld.Paddle.Y));
    if FWorld.Lives <= 0 then
    begin
      FWorld.TransitionTo(gsGameOver);
      Exit;
    end
    else
    begin
      FWorld.Paddle.Reset;
      FWorld.PowerUps.Clear;
      FWorld.Lasers.Clear;
      FWorld.SpawnBallOnPaddle;
    end;
  end;

  I := FWorld.PowerUps.Count - 1;
  while I >= 0 do
  begin
    CurPU := FWorld.PowerUps[I];
    CurPU.Update(Dt);
    if CurPU.Alive and (Abs(CurPU.Pos.Y - FWorld.Paddle.Y) <= 0.65) and
       (CurPU.Pos.X >= FWorld.Paddle.LeftEdge - 1.0) and
       (CurPU.Pos.X <= FWorld.Paddle.RightEdge) then
    begin
      FWorld.ApplyPowerUp(CurPU.Kind, CurPU.Pos.X, CurPU.Pos.Y);
      FConsole.Beep;
      CurPU.Alive := False;
    end;
    if not CurPU.Alive then
    begin
      FWorld.PowerUps.Delete(I);
    end;
    Dec(I);
  end;

  I := FWorld.Lasers.Count - 1;
  while I >= 0 do
  begin
    CurLaser := FWorld.Lasers[I];
    CurLaser.Update(Dt);
    FWorld.Physics.CheckLaserHits(CurLaser, FWorld.Bricks, FWorld.Combo, Pts, CurBrick, Destroyed);
    if Pts > 0 then
    begin
      FWorld.Score := FWorld.Score + Pts;
      FWorld.HUD.UpdateHighScore(FWorld.Score);
    end;
    if (CurBrick <> nil) and Destroyed then
    begin
      FWorld.SpawnBrickExplosion(CurBrick.Left + CurBrick.Width * 0.5, CurBrick.Top, CurBrick.BaseColor, 7);
      FWorld.MaybeSpawnPowerUp(CurBrick.Left + CurBrick.Width * 0.5, CurBrick.Top);
    end;
    if not CurLaser.Alive then
    begin
      FWorld.Lasers.Delete(I);
    end;
    Dec(I);
  end;

  I := FWorld.Particles.Count - 1;
  while I >= 0 do
  begin
    FWorld.Particles[I].Update(Dt);
    if not FWorld.Particles[I].IsAlive then
    begin
      FWorld.Particles.Delete(I);
    end;
    Dec(I);
  end;

  I := FWorld.Popups.Count - 1;
  while I >= 0 do
  begin
    FWorld.Popups[I].Update(Dt);
    if not FWorld.Popups[I].IsAlive then
    begin
      FWorld.Popups.Delete(I);
    end;
    Dec(I);
  end;

  if FWorld.CountDestructibleBricks = 0 then
  begin
    FWorld.Score := FWorld.Score + 500 * FWorld.Level;
    FWorld.HUD.UpdateHighScore(FWorld.Score);
    FWorld.EventBus.Publish(MakeEvent(geLevelCleared, 0, 0, FWorld.Level));
    FConsole.Beep;
    if FWorld.Level >= TLevelFactory.TotalLevels then
    begin
      FWorld.TransitionTo(gsVictory);
    end
    else
    begin
      FWorld.TransitionTo(gsLevelClear);
    end;
  end;
end;

procedure TPlayingState.Render(Buf: TScreenBuffer; SoundOn: Boolean);
var
  I: Integer;
begin
  inherited Render(Buf, SoundOn);

  for I := 0 to FWorld.Bricks.Count - 1 do
  begin
    FWorld.Bricks[I].Render(Buf);
  end;

  for I := 0 to FWorld.PowerUps.Count - 1 do
  begin
    FWorld.PowerUps[I].Render(Buf);
  end;

  for I := 0 to FWorld.Lasers.Count - 1 do
  begin
    FWorld.Lasers[I].Render(Buf);
  end;

  for I := 0 to FWorld.Particles.Count - 1 do
  begin
    FWorld.Particles[I].Render(Buf);
  end;

  FWorld.Paddle.Render(Buf);

  for I := 0 to FWorld.Balls.Count - 1 do
  begin
    FWorld.Balls[I].Render(Buf);
  end;

  for I := 0 to FWorld.Popups.Count - 1 do
  begin
    FWorld.Popups[I].Render(Buf);
  end;

  if (FWorld.Balls.Count > 0) and FWorld.Balls[0].StuckToPaddle then
  begin
    Buf.PutTextCentered(FIELD_BOTTOM - 3, FIELD_LEFT, FIELD_RIGHT,
      'PRESS [SPACE] TO LAUNCH', dcYellow, dcBlack);
  end;
end;

end.
