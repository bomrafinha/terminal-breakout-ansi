{ Suíte leve de testes unitários para Breakout DOS Edition (zero dependências).
  Valida LevelFactory, entidades (Paddle, Ball, Brick), PhysicsEngine (incluindo
  reação em cadeia TNT) e ScreenBuffer. }
program BreakoutTests;

{$mode objfpc}{$H+}

uses
  SysUtils, GameTypes, GameEventBus, ScreenBuffer, Paddle, Ball, Brick,
  LaserBolt, LevelFactory, PhysicsEngine;

var
  TotalTests: Integer = 0;
  FailedTests: Integer = 0;

procedure AssertTrue(const Name: string; Cond: Boolean);
begin
  Inc(TotalTests);
  if Cond then
  begin
    WriteLn('  [PASS] ', Name);
  end
  else
  begin
    Inc(FailedTests);
    WriteLn('  [FAIL] ', Name);
  end;
end;

procedure TestLevelFactory;
var
  Bricks: TBrickList;
  Lvl, Destructible, I: Integer;
  Spd: Double;
begin
  WriteLn('TestLevelFactory:');
  AssertTrue('TotalLevels > 0', TLevelFactory.TotalLevels > 0);

  Bricks := TBrickList.Create(True);
  try
    for Lvl := 1 to TLevelFactory.TotalLevels do
    begin
      Spd := TLevelFactory.BuildLevel(Lvl, Bricks);
      Destructible := 0;
      for I := 0 to Bricks.Count - 1 do
      begin
        if Bricks[I].IsDestructible then
        begin
          Inc(Destructible);
        end;
      end;
      AssertTrue(Format('Level %d (%s) has speed >= base', [Lvl, TLevelFactory.LevelName(Lvl)]),
        Spd >= BALL_BASE_SPEED);
      AssertTrue(Format('Level %d has destructible bricks', [Lvl]), Destructible > 0);
    end;
  finally
    Bricks.Free;
  end;
end;

procedure TestPaddleAndBrick;
var
  P: TPaddle;
  B, Gold: TBrick;
  I: Integer;
begin
  WriteLn('TestPaddleAndBrick:');
  P := TPaddle.Create;
  try
    for I := 1 to 100 do
    begin
      P.Update(0.05, True, False);
    end;
    AssertTrue('Paddle clamps to left bound', P.LeftEdge >= FIELD_LEFT);

    for I := 1 to 100 do
    begin
      P.Update(0.05, False, True);
    end;
    AssertTrue('Paddle clamps to right bound', P.RightEdge <= FIELD_RIGHT + 1);

    P.SetWidthModifier(PADDLE_BASE_WIDTH + 4, POWERUP_DURATION);
    AssertTrue('Paddle expand increases width', P.Width = PADDLE_BASE_WIDTH + 4);
    P.SetWidthModifier(PADDLE_MIN_WIDTH - 10, POWERUP_DURATION);
    AssertTrue('Paddle shrink clamps to min width', P.Width = PADDLE_MIN_WIDTH);
    P.EnableLaser(POWERUP_DURATION);
    AssertTrue('Paddle laser enabled', P.CanFireLaser);
    P.ConsumeLaserCooldown;
    AssertTrue('Paddle laser respects cooldown', not P.CanFireLaser);
  finally
    P.Free;
  end;

  B := TBrick.Create(0, 0, bkMedium, dcYellow);
  Gold := TBrick.Create(1, 0, bkGold, dcYellow);
  try
    AssertTrue('Medium brick survives 1st hit', not B.TakeDamage(1));
    AssertTrue('Medium brick breaks on 2nd hit', B.TakeDamage(1));
    AssertTrue('Gold brick is indestructible', not Gold.IsDestructible);
    AssertTrue('Gold brick ignores damage', not Gold.TakeDamage(99));
  finally
    Gold.Free;
    B.Free;
  end;
end;

procedure TestPhysicsTNTChain;
var
  Bus: TGameEventBus;
  Phys: TPhysicsEngine;
  Bricks: TBrickList;
  P: TPaddle;
  BallObj: TBall;
  T1, T2, S1: TBrick;
  Hit: TBrick;
  Combo, Pts: Integer;
  Lost, Destroyed: Boolean;
begin
  WriteLn('TestPhysicsTNTChain:');
  Bus := TGameEventBus.Create;
  Phys := TPhysicsEngine.Create(Bus);
  Bricks := TBrickList.Create(True);
  P := TPaddle.Create;
  BallObj := TBall.Create(0, 0, BALL_BASE_SPEED);
  try
    T1 := TBrick.Create(2, 2, bkExplosive, dcRed);
    T2 := TBrick.Create(3, 2, bkExplosive, dcRed);
    S1 := TBrick.Create(4, 2, bkSoft, dcGreen);
    Bricks.Add(T1);
    Bricks.Add(T2);
    Bricks.Add(S1);

    BallObj.Pos := Vec2(T1.Left + 1.0, T1.Top + 0.55);
    BallObj.Vel := Vec2(0.0, -BALL_BASE_SPEED);
    Combo := 0;

    Phys.StepBall(BallObj, P, Bricks, 0.016, Combo, Lost, Pts, Hit, Destroyed);
    AssertTrue('First TNT destroyed', not T1.Alive);
    AssertTrue('Chained TNT destroyed', not T2.Alive);
    AssertTrue('Neighbor soft brick destroyed by chain', not S1.Alive);
    AssertTrue('Points awarded for chain', Pts > 0);
  finally
    BallObj.Free;
    P.Free;
    Bricks.Free;
    Phys.Free;
    Bus.Free;
  end;
end;

procedure TestScreenBuffer;
var
  Buf: TScreenBuffer;
  Stream1, Stream2: AnsiString;
begin
  WriteLn('TestScreenBuffer:');
  Buf := TScreenBuffer.Create(SCREEN_WIDTH, SCREEN_HEIGHT);
  try
    Buf.PutText(1, 1, 'HELLO', dcYellow, dcBlue);
    Stream1 := Buf.BuildDiffStream;
    AssertTrue('First diff stream non-empty', Length(Stream1) > 0);
    Stream2 := Buf.BuildDiffStream;
    AssertTrue('Unchanged frame produces empty diff stream', Length(Stream2) = 0);
    Buf.PutCell(5, 5, 'X', dcWhite, dcBlack);
    Stream2 := Buf.BuildDiffStream;
    AssertTrue('Single cell change produces compact diff', (Length(Stream2) > 0) and (Length(Stream2) < 40));
  finally
    Buf.Free;
  end;
end;

begin
  TestLevelFactory;
  TestPaddleAndBrick;
  TestPhysicsTNTChain;
  TestScreenBuffer;

  WriteLn;
  WriteLn(Format('Summary: %d passed, %d failed (total %d)',
    [TotalTests - FailedTests, FailedTests, TotalTests]));
  if FailedTests > 0 then
  begin
    Halt(1);
  end;
end.
