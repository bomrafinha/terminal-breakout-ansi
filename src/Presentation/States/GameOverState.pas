{ Unit que implementa o estado de fim de jogo (derrota).
  Garante a persistência do recorde e exibe a pontuação final com opções
  de reiniciar imediatamente ou encerrar o jogo. }
unit GameOverState;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, GameTypes, ScreenBuffer, BaseGameState;

type
  { Estado exibido quando o jogador perde todas as vidas }
  TGameOverState = class(TBaseGameState)
  public
    { Atualiza e salva o recorde assim que entra na tela de Game Over }
    procedure OnEnter; override;
    { Reinicia uma nova partida com Espaço, Enter ou R }
    procedure HandleInput(const Input: TInputState); override;
    { Desenha a janela modal vermelha com pontuação final e recorde }
    procedure Render(Buf: TScreenBuffer; SoundOn: Boolean); override;
  end;

implementation

procedure TGameOverState.OnEnter;
begin
  FWorld.HUD.UpdateHighScore(FWorld.Score);
end;

procedure TGameOverState.HandleInput(const Input: TInputState);
begin
  inherited HandleInput(Input);
  if (Input.LastAction = iaLaunch) or (Input.LastAction = iaConfirm) or (Input.LastAction = iaRestart) then
  begin
    FWorld.ResetGame;
    FWorld.TransitionTo(gsPlaying);
  end;
end;

procedure TGameOverState.Render(Buf: TScreenBuffer; SoundOn: Boolean);
begin
  inherited Render(Buf, SoundOn);
  Buf.FillRect(14, 9, 46, 16, ' ', dcWhite, dcRed);
  Buf.DrawDoubleBox(14, 9, 46, 16, dcYellow, dcRed);
  Buf.PutTextCentered(10, 15, 45, 'GAME OVER', dcYellow, dcRed);
  Buf.PutTextCentered(12, 15, 45, Format('FINAL SCORE: %d', [FWorld.Score]), dcWhite, dcRed);
  Buf.PutTextCentered(13, 15, 45, Format('HIGH SCORE:  %d', [FWorld.HUD.HighScore]), dcLightCyan, dcRed);
  Buf.PutTextCentered(15, 15, 45, 'SPACE: RETRY   Q: QUIT', dcWhite, dcRed);
end;

end.
