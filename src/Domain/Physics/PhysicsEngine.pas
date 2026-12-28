{ Unit responsável pela física e detecção de colisões do jogo.
  Utiliza sub-stepping para impedir que a bola atravesse blocos ou a raquete
  em altas velocidades, além de tratar reflexão por ângulo, combos e explosões. }
unit PhysicsEngine;

{$mode objfpc}{$H+}

interface

uses
  Math, GameTypes, GameEventBus, Paddle, Ball, Brick, LaserBolt, LevelFactory;

type
  { Motor de física que resolve movimento, colisões de bola/laser e dano em área }
  TPhysicsEngine = class
  private
    FEventBus: TGameEventBus;
    { Evita ângulos quase horizontais infinitos e mantém a velocidade escalada }
    procedure NormalizeBallVelocity(ABall: TBall);
    { Aplica dano em área (3x3) aos blocos vizinhos de um bloco TNT explodido }
    procedure DetonateNeighbors(CenterBrick: TBrick; Bricks: TBrickList;
      out ExtraDestroyed: Integer; out ExtraPoints: Integer);
  public
    { Cria o motor de física conectado ao barramento de eventos }
    constructor Create(AEventBus: TGameEventBus);
    { Avança a simulação de uma bola usando sub-passos e trata todas as colisões }
    procedure StepBall(ABall: TBall; APaddle: TPaddle; Bricks: TBrickList;
      Dt: Double; var Combo: Integer; out BallLost: Boolean; out PointsEarned: Integer;
      out HitBrick: TBrick; out BrickWasDestroyed: Boolean);
    { Verifica se um projétil de laser atingiu algum bloco e aplica o dano devido }
    procedure CheckLaserHits(ALaser: TLaserBolt; Bricks: TBrickList;
      var Combo: Integer; out PointsEarned: Integer; out HitBrick: TBrick;
      out BrickWasDestroyed: Boolean);
  end;

implementation

constructor TPhysicsEngine.Create(AEventBus: TGameEventBus);
begin
  inherited Create;
  FEventBus := AEventBus;
end;

procedure TPhysicsEngine.NormalizeBallVelocity(ABall: TBall);
var
  Spd, CurMag, MinVy: Double;
begin
  Spd := ABall.EffectiveSpeed;
  MinVy := Spd * 0.30;
  if Abs(ABall.Vel.Y) < MinVy then
  begin
    if ABall.Vel.Y < 0 then
    begin
      ABall.Vel := Vec2(ABall.Vel.X, -MinVy);
    end
    else
    begin
      ABall.Vel := Vec2(ABall.Vel.X, MinVy);
    end;
  end;

  CurMag := Sqrt(Sqr(ABall.Vel.X / 1.45) + Sqr(ABall.Vel.Y));
  if CurMag > 0.001 then
  begin
    ABall.Vel := Vec2((ABall.Vel.X / CurMag) * Spd, (ABall.Vel.Y / CurMag) * Spd);
  end;
end;

procedure TPhysicsEngine.DetonateNeighbors(CenterBrick: TBrick; Bricks: TBrickList;
  out ExtraDestroyed: Integer; out ExtraPoints: Integer);
var
  I, ChainDestroyed, ChainPoints: Integer;
  Other: TBrick;
begin
  ExtraDestroyed := 0;
  ExtraPoints := 0;
  for I := 0 to Bricks.Count - 1 do
  begin
    Other := Bricks[I];
    if (Other = CenterBrick) or (not Other.IsDestructible) then
    begin
      Continue;
    end;
    if (Abs(Other.GridX - CenterBrick.GridX) <= 1) and
       (Abs(Other.GridY - CenterBrick.GridY) <= 1) then
    begin
      if Other.TakeDamage(2) then
      begin
        Inc(ExtraDestroyed);
        Inc(ExtraPoints, Other.Points);
        if FEventBus <> nil then
        begin
          FEventBus.Publish(MakeEvent(geBrickDestroyed, Other.Left + Other.Width * 0.5,
            Other.Top, Other.Points, Other.BaseColor, 'BOOM!'));
        end;
        if Other.Kind = bkExplosive then
        begin
          { Reação em cadeia segura: Other.Alive já é False após TakeDamage }
          DetonateNeighbors(Other, Bricks, ChainDestroyed, ChainPoints);
          Inc(ExtraDestroyed, ChainDestroyed);
          Inc(ExtraPoints, ChainPoints);
        end;
      end
      else if FEventBus <> nil then
      begin
        FEventBus.Publish(MakeEvent(geBrickHit, Other.Left + Other.Width * 0.5,
          Other.Top, 0, Other.BaseColor, ''));
      end;
    end;
  end;
end;

procedure TPhysicsEngine.StepBall(ABall: TBall; APaddle: TPaddle; Bricks: TBrickList;
  Dt: Double; var Combo: Integer; out BallLost: Boolean; out PointsEarned: Integer;
  out HitBrick: TBrick; out BrickWasDestroyed: Boolean);
var
  SubSteps, StepIdx, I: Integer;
  SubDt, PrevX, PrevY, NextX, NextY: Double;
  HitNorm, AngleRad: Double;
  CurBrick: TBrick;
  BLeft, BRight, BTop, BBottom: Double;
  ExtraDest, ExtraPts: Integer;
  Collided: Boolean;
begin
  BallLost := False;
  PointsEarned := 0;
  HitBrick := nil;
  BrickWasDestroyed := False;

  if ABall.StuckToPaddle then
  begin
    ABall.Pos := Vec2(ClampDouble(APaddle.X + ABall.StuckOffset, FIELD_LEFT, FIELD_RIGHT),
                      APaddle.Y - 1);
    Exit;
  end;

  ABall.UpdateTimers(Dt);
  NormalizeBallVelocity(ABall);

  SubSteps := Max(4, Ceil(ABall.EffectiveSpeed * Dt * 4.0));
  SubDt := Dt / SubSteps;

  for StepIdx := 1 to SubSteps do
  begin
    PrevX := ABall.Pos.X;
    PrevY := ABall.Pos.Y;
    NextX := PrevX + ABall.Vel.X * SubDt;
    NextY := PrevY + ABall.Vel.Y * SubDt;

    if NextX < FIELD_LEFT then
    begin
      NextX := FIELD_LEFT + (FIELD_LEFT - NextX);
      ABall.Vel := Vec2(Abs(ABall.Vel.X), ABall.Vel.Y);
      if FEventBus <> nil then
      begin
        FEventBus.Publish(MakeEvent(geWallHit, NextX, NextY, 0, dcLightCyan));
      end;
    end
    else if NextX > FIELD_RIGHT then
    begin
      NextX := FIELD_RIGHT - (NextX - FIELD_RIGHT);
      ABall.Vel := Vec2(-Abs(ABall.Vel.X), ABall.Vel.Y);
      if FEventBus <> nil then
      begin
        FEventBus.Publish(MakeEvent(geWallHit, NextX, NextY, 0, dcLightCyan));
      end;
    end;

    if NextY < FIELD_TOP then
    begin
      NextY := FIELD_TOP + (FIELD_TOP - NextY);
      ABall.Vel := Vec2(ABall.Vel.X, Abs(ABall.Vel.Y));
      if FEventBus <> nil then
      begin
        FEventBus.Publish(MakeEvent(geWallHit, NextX, NextY, 0, dcLightCyan));
      end;
    end;

    if NextY > FIELD_BOTTOM + 0.4 then
    begin
      BallLost := True;
      Exit;
    end;

    if (ABall.Vel.Y > 0) and (PrevY <= APaddle.Y - 0.15) and (NextY >= APaddle.Y - 0.35) then
    begin
      if (NextX >= APaddle.LeftEdge - 0.6) and (NextX <= APaddle.RightEdge - 0.4) then
      begin
        HitNorm := ((NextX - APaddle.LeftEdge) / Max(1.0, APaddle.Width)) - 0.5;
        HitNorm := ClampDouble(HitNorm, -0.5, 0.5);
        AngleRad := HitNorm * 2.15 + APaddle.LastDir * 0.22;
        if Abs(AngleRad) < 0.14 then
        begin
          if HitNorm < 0 then
          begin
            AngleRad := -0.18;
          end
          else
          begin
            AngleRad := 0.18;
          end;
        end;
        AngleRad := ClampDouble(AngleRad, -1.12, 1.12);
        ABall.SetVelocityFromAngle(AngleRad);
        NextY := APaddle.Y - 0.45;
        Combo := 0;
        APaddle.TriggerFlash;
        if FEventBus <> nil then
        begin
          FEventBus.Publish(MakeEvent(gePaddleHit, NextX, APaddle.Y, 0, dcYellow));
        end;
      end;
    end;

    Collided := False;
    for I := 0 to Bricks.Count - 1 do
    begin
      CurBrick := Bricks[I];
      if not CurBrick.Alive then
      begin
        Continue;
      end;

      BLeft := CurBrick.Left - 0.35;
      BRight := CurBrick.Left + CurBrick.Width - 0.65;
      BTop := CurBrick.Top - 0.45;
      BBottom := CurBrick.Top + 0.45;

      if (NextX >= BLeft) and (NextX <= BRight) and (NextY >= BTop) and (NextY <= BBottom) then
      begin
        HitBrick := CurBrick;
        Collided := True;

        if (not ABall.IsFireBall) or (not CurBrick.IsDestructible) then
        begin
          if PrevY < BTop then
          begin
            ABall.Vel := Vec2(ABall.Vel.X, -Abs(ABall.Vel.Y));
            NextY := BTop - 0.02;
          end
          else if PrevY > BBottom then
          begin
            ABall.Vel := Vec2(ABall.Vel.X, Abs(ABall.Vel.Y));
            NextY := BBottom + 0.02;
          end
          else if PrevX < BLeft then
          begin
            ABall.Vel := Vec2(-Abs(ABall.Vel.X), ABall.Vel.Y);
            NextX := BLeft - 0.02;
          end
          else if PrevX > BRight then
          begin
            ABall.Vel := Vec2(Abs(ABall.Vel.X), ABall.Vel.Y);
            NextX := BRight + 0.02;
          end
          else
          begin
            ABall.Vel := Vec2(ABall.Vel.X, -ABall.Vel.Y);
            NextY := BBottom + 0.02;
          end;
        end;

        if CurBrick.IsDestructible then
        begin
          Inc(Combo);
          if FEventBus <> nil then
          begin
            FEventBus.Publish(MakeEvent(geComboUpdated, NextX, NextY, Combo, dcYellow));
          end;

          if ABall.IsFireBall then
          begin
            BrickWasDestroyed := CurBrick.TakeDamage(99);
          end
          else
          begin
            BrickWasDestroyed := CurBrick.TakeDamage(1);
          end;

          if BrickWasDestroyed then
          begin
            PointsEarned := CurBrick.Points * Min(Combo, 6);
            if FEventBus <> nil then
            begin
              FEventBus.Publish(MakeEvent(geBrickDestroyed, CurBrick.Left + CurBrick.Width * 0.5,
                CurBrick.Top, PointsEarned, CurBrick.BaseColor));
            end;

            if CurBrick.Kind = bkExplosive then
            begin
              DetonateNeighbors(CurBrick, Bricks, ExtraDest, ExtraPts);
              Inc(PointsEarned, ExtraPts * Min(Combo, 4));
            end;
          end
          else
          begin
            PointsEarned := 15;
            if FEventBus <> nil then
            begin
              FEventBus.Publish(MakeEvent(geBrickHit, CurBrick.Left + CurBrick.Width * 0.5,
                CurBrick.Top, PointsEarned, CurBrick.BaseColor));
            end;
          end;
        end
        else if FEventBus <> nil then
        begin
          FEventBus.Publish(MakeEvent(geWallHit, NextX, NextY, 0, dcYellow));
        end;

        ABall.Pos := Vec2(NextX, NextY);
        Break;
      end;
    end;

    ABall.Pos := Vec2(NextX, NextY);
    if Collided then
    begin
      Break;
    end;
  end;
end;

procedure TPhysicsEngine.CheckLaserHits(ALaser: TLaserBolt; Bricks: TBrickList;
  var Combo: Integer; out PointsEarned: Integer; out HitBrick: TBrick;
  out BrickWasDestroyed: Boolean);
var
  I: Integer;
  CurBrick: TBrick;
  ExtraDest, ExtraPts: Integer;
begin
  PointsEarned := 0;
  HitBrick := nil;
  BrickWasDestroyed := False;
  if not ALaser.Alive then
  begin
    Exit;
  end;

  for I := 0 to Bricks.Count - 1 do
  begin
    CurBrick := Bricks[I];
    if not CurBrick.Alive then
    begin
      Continue;
    end;
    if (ALaser.Pos.X >= CurBrick.Left - 0.2) and (ALaser.Pos.X <= CurBrick.Left + CurBrick.Width - 0.8) and
       (Abs(ALaser.Pos.Y - CurBrick.Top) <= 0.65) then
    begin
      ALaser.Alive := False;
      HitBrick := CurBrick;
      if CurBrick.IsDestructible then
      begin
        Inc(Combo);
        BrickWasDestroyed := CurBrick.TakeDamage(1);
        if BrickWasDestroyed then
        begin
          PointsEarned := CurBrick.Points * Min(Combo, 5);
          if FEventBus <> nil then
          begin
            FEventBus.Publish(MakeEvent(geBrickDestroyed, CurBrick.Left + CurBrick.Width * 0.5,
              CurBrick.Top, PointsEarned, CurBrick.BaseColor));
          end;
          if CurBrick.Kind = bkExplosive then
          begin
            DetonateNeighbors(CurBrick, Bricks, ExtraDest, ExtraPts);
            Inc(PointsEarned, ExtraPts);
          end;
        end
        else
        begin
          PointsEarned := 15;
          if FEventBus <> nil then
          begin
            FEventBus.Publish(MakeEvent(geBrickHit, CurBrick.Left + CurBrick.Width * 0.5,
              CurBrick.Top, PointsEarned, CurBrick.BaseColor));
          end;
        end;
      end
      else if FEventBus <> nil then
      begin
        FEventBus.Publish(MakeEvent(geWallHit, ALaser.Pos.X, ALaser.Pos.Y, 0, dcYellow));
      end;
      Exit;
    end;
  end;
end;

end.
