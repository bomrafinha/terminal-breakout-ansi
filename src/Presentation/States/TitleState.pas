{ Unit que implementa a tela inicial (título) do jogo.
  Exibe o logo retrô arco-íris animado, campo de estrelas, legenda dos power-ups
  e aguarda Espaço/Enter para iniciar uma nova partida. }
unit TitleState;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, GameTypes, ScreenBuffer, LevelFactory, BaseGameState;

type
  { Estado responsável pela tela de apresentação inicial do Breakout DOS }
  TTitleState = class(TBaseGameState)
  public
    { Inicia uma nova partida quando o jogador pressiona Espaço ou Enter }
    procedure HandleInput(const Input: TInputState); override;
    { Atualiza o tempo usado para as animações do logo e estrelas }
    procedure Update(Dt: Double); override;
    { Desenha o logo animado, campo de estrelas, legenda e chamada para jogar }
    procedure Render(Buf: TScreenBuffer; SoundOn: Boolean); override;
  end;

implementation

procedure TTitleState.HandleInput(const Input: TInputState);
begin
  inherited HandleInput(Input);
  if (Input.LastAction = iaLaunch) or (Input.LastAction = iaConfirm) then
  begin
    FWorld.ResetGame;
    FWorld.TransitionTo(gsPlaying);
  end;
end;

procedure TTitleState.Update(Dt: Double);
begin
  inherited Update(Dt);
end;

procedure TTitleState.Render(Buf: TScreenBuffer; SoundOn: Boolean);
const
  LOGO: array[0..5] of string = (
    '██████  ██████  ███████  █████  ██   ██  ██████  ██    ██ ████████',
    '██   ██ ██   ██ ██      ██   ██ ██  ██  ██    ██ ██    ██    ██   ',
    '██████  ██████  █████   ███████ █████   ██    ██ ██    ██    ██   ',
    '██   ██ ██   ██ ██      ██   ██ ██  ██  ██    ██ ██    ██    ██   ',
    '██████  ██   ██ ███████ ██   ██ ██   ██  ██████   ██████     ██   ',
    '──────────────────────────────────────────────────────────────────'
  );
  RAINBOW: array[0..5] of TDosColor = (
    dcLightRed, dcYellow, dcLightGreen, dcLightCyan, dcLightBlue, dcLightMagenta
  );
var
  I, ColorShift, StarIdx, SX, SY: Integer;
begin
  Buf.Clear(dcLightGray, dcBlack);
  Buf.DrawDoubleBox(1, 1, SCREEN_WIDTH, SCREEN_HEIGHT, dcLightCyan, dcBlack);

  for StarIdx := 1 to 28 do
  begin
    SX := ((StarIdx * 37 + 13) mod (SCREEN_WIDTH - 4)) + 3;
    SY := ((StarIdx * 19 + 5) mod (SCREEN_HEIGHT - 4)) + 3;
    if Sin(FWorld.AnimTime * 2.5 + StarIdx) > 0.3 then
    begin
      Buf.PutCell(SX, SY, '·', dcDarkGray, dcBlack);
    end;
  end;

  ColorShift := Trunc(FWorld.AnimTime * 5.0);
  for I := 0 to High(LOGO) do
  begin
    if I = 5 then
    begin
      Buf.PutTextCentered(4 + I, 2, SCREEN_WIDTH - 1, LOGO[I], dcCyan, dcBlack);
    end
    else
    begin
      Buf.PutTextCentered(4 + I, 2, SCREEN_WIDTH - 1, LOGO[I],
        RAINBOW[(I + ColorShift) mod Length(RAINBOW)], dcBlack);
    end;
  end;

  Buf.PutTextCentered(10, 2, SCREEN_WIDTH - 1, 'C O N S O L E   A R C A D E   E D I T I O N', dcYellow, dcBlue);

  Buf.DrawSingleBox(18, 12, 62, 18, dcBlue, dcBlack);
  Buf.PutTextCentered(12, 19, 61, ' POWER-UPS ', dcLightCyan, dcBlack);
  Buf.PutText(21, 13, '[E]', dcLightGreen, dcBlack);
  Buf.PutText(25, 13, 'Expand Paddle', dcLightGray, dcBlack);
  Buf.PutText(41, 13, '[M]', dcLightCyan, dcBlack);
  Buf.PutText(45, 13, 'Multi-Ball', dcLightGray, dcBlack);
  Buf.PutText(21, 14, '[L]', dcLightMagenta, dcBlack);
  Buf.PutText(25, 14, 'Twin Lasers', dcLightGray, dcBlack);
  Buf.PutText(41, 14, '[F]', dcYellow, dcBlack);
  Buf.PutText(45, 14, 'Fireball', dcLightGray, dcBlack);
  Buf.PutText(21, 15, '[W]', dcLightBlue, dcBlack);
  Buf.PutText(25, 15, 'Slow Motion', dcLightGray, dcBlack);
  Buf.PutText(41, 15, '[+]', dcWhite, dcBlack);
  Buf.PutText(45, 15, 'Extra Life', dcLightGray, dcBlack);
  Buf.PutText(21, 16, '[S]', dcLightRed, dcBlack);
  Buf.PutText(25, 16, 'Shrink Hazard', dcLightGray, dcBlack);
  Buf.PutText(41, 16, '[*]', dcYellow, dcRed);
  Buf.PutText(45, 16, 'TNT Brick', dcLightGray, dcBlack);
  Buf.PutText(21, 17, '██', dcLightGreen, dcBlack);
  Buf.PutText(24, 17, '1HP ', dcDarkGray, dcBlack);
  Buf.PutText(28, 17, '▓▓', dcYellow, dcBlack);
  Buf.PutText(31, 17, '2HP ', dcDarkGray, dcBlack);
  Buf.PutText(35, 17, '╟╢', dcLightGray, dcDarkGray);
  Buf.PutText(38, 17, '3HP ', dcDarkGray, dcBlack);
  Buf.PutText(42, 17, '▒▒', dcYellow, dcBrown);
  Buf.PutText(45, 17, 'Indestr.', dcDarkGray, dcBlack);

  if Frac(FWorld.AnimTime * 1.6) < 0.65 then
  begin
    Buf.PutTextCentered(20, 2, SCREEN_WIDTH - 1, '>>> PRESS SPACE OR ENTER TO PLAY <<<', dcWhite, dcBlack);
  end;

  Buf.PutTextCentered(22, 2, SCREEN_WIDTH - 1,
    Format('HI-SCORE: %.7d  |  %d STAGES  |  ARROWS/A-D: MOVE  |  Q: QUIT',
      [FWorld.HUD.HighScore, TLevelFactory.TotalLevels]),
    dcLightCyan, dcBlack);

  if SoundOn then
  begin
    Buf.PutText(3, 2, 'SOUND: ON [S]', dcLightGreen, dcBlack);
  end
  else
  begin
    Buf.PutText(3, 2, 'SOUND: OFF [S]', dcDarkGray, dcBlack);
  end;
end;

end.
