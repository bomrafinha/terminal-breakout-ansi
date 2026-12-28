{ Unit que implementa o estado de vitória final do jogo.
  Exibida quando o jogador conclui todas as 5 fases, persistindo o recorde
  e oferecendo a opção de jogar novamente. }
unit VictoryState;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, GameTypes, ScreenBuffer, LevelFactory, BaseGameState;

type
  { Estado exibido ao zerar todas as fases do Breakout DOS }
  TVictoryState = class(TBaseGameState)
  public
    { Atualiza e salva o recorde assim que o jogador vence o jogo }
    procedure OnEnter; override;
    { Permite iniciar uma nova campanha com Espaço, Enter ou R }
    procedure HandleInput(const Input: TInputState); override;
    { Desenha a janela modal azul comemorativa com a pontuação final }
    procedure Render(Buf: TScreenBuffer; SoundOn: Boolean); override;
  end;

implementation

procedure TVictoryState.OnEnter;
begin
  FWorld.HUD.UpdateHighScore(FWorld.Score);
end;

procedure TVictoryState.HandleInput(const Input: TInputState);
begin
  inherited HandleInput(Input);
  if (Input.LastAction = iaLaunch) or (Input.LastAction = iaConfirm) or (Input.LastAction = iaRestart) then
  begin
    FWorld.ResetGame;
    FWorld.TransitionTo(gsPlaying);
  end;
end;

procedure TVictoryState.Render(Buf: TScreenBuffer; SoundOn: Boolean);
begin
  inherited Render(Buf, SoundOn);
  Buf.FillRect(12, 8, 48, 16, ' ', dcWhite, dcBlue);
  Buf.DrawDoubleBox(12, 8, 48, 16, dcYellow, dcBlue);
  Buf.PutTextCentered(9, 13, 47, '★ ★ ★  VICTORY!  ★ ★ ★', dcYellow, dcBlue);
  Buf.PutTextCentered(11, 13, 47,
    Format('ALL %d RETRO STAGES CLEARED!', [TLevelFactory.TotalLevels]), dcLightGreen, dcBlue);
  Buf.PutTextCentered(13, 13, 47, Format('FINAL SCORE: %d', [FWorld.Score]), dcWhite, dcBlue);
  Buf.PutTextCentered(15, 13, 47, 'SPACE: PLAY AGAIN  Q: QUIT', dcLightCyan, dcBlue);
end;

end.
