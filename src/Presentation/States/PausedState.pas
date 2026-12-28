{ Unit que implementa o estado de pausa do jogo.
  Congela a simulação mantendo o cenário visível ao fundo e exibe uma caixa
  de diálogo modal azul estilo DOS com a mensagem PAUSED. }
unit PausedState;

{$mode objfpc}{$H+}

interface

uses
  GameTypes, ScreenBuffer, BaseGameState;

type
  { Estado responsável por pausar e retomar a partida atual }
  TPausedState = class(TBaseGameState)
  public
    { Retoma o jogo (P/Espaço/Enter) ou reinicia do zero (R) }
    procedure HandleInput(const Input: TInputState); override;
    { Desenha o cenário congelado com a janela modal de pausa sobreposta }
    procedure Render(Buf: TScreenBuffer; SoundOn: Boolean); override;
  end;

implementation

procedure TPausedState.HandleInput(const Input: TInputState);
begin
  inherited HandleInput(Input);
  if (Input.LastAction = iaPause) or (Input.LastAction = iaLaunch) or (Input.LastAction = iaConfirm) then
  begin
    FWorld.TransitionTo(gsPlaying);
  end
  else if Input.LastAction = iaRestart then
  begin
    FWorld.ResetGame;
    FWorld.TransitionTo(gsPlaying);
  end;
end;

procedure TPausedState.Render(Buf: TScreenBuffer; SoundOn: Boolean);
var
  I: Integer;
begin
  inherited Render(Buf, SoundOn);
  for I := 0 to FWorld.Bricks.Count - 1 do
  begin
    FWorld.Bricks[I].Render(Buf);
  end;
  FWorld.Paddle.Render(Buf);
  for I := 0 to FWorld.Balls.Count - 1 do
  begin
    FWorld.Balls[I].Render(Buf);
  end;

  Buf.FillRect(16, 10, 44, 14, ' ', dcWhite, dcBlue);
  Buf.DrawDoubleBox(16, 10, 44, 14, dcYellow, dcBlue);
  Buf.PutTextCentered(11, 17, 43, 'PAUSED', dcYellow, dcBlue);
  Buf.PutTextCentered(13, 17, 43, 'PRESS [P] OR [SPACE]', dcWhite, dcBlue);
end;

end.
