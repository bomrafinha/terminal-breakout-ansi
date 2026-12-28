{ Unit que implementa o estado de transição após limpar uma fase.
  Exibe o bônus conquistado e o nome da próxima fase por alguns segundos
  (ou avança imediatamente se o jogador pressionar Espaço/Enter). }
unit LevelClearState;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, GameTypes, ScreenBuffer, LevelFactory, BaseGameState;

type
  { Estado intermediário exibido entre uma fase concluída e a próxima }
  TLevelClearState = class(TBaseGameState)
  private
    FTimer: Double;
  public
    { Inicia a contagem regressiva de transição para a próxima fase }
    procedure OnEnter; override;
    { Permite pular a espera pressionando Espaço ou Enter }
    procedure HandleInput(const Input: TInputState); override;
    { Decrementa o temporizador e carrega a próxima fase ao chegar em zero }
    procedure Update(Dt: Double); override;
    { Renderiza o painel de conclusão da fase com bônus e próximo título }
    procedure Render(Buf: TScreenBuffer; SoundOn: Boolean); override;
  end;

implementation

procedure TLevelClearState.OnEnter;
begin
  FTimer := 2.4;
end;

procedure TLevelClearState.HandleInput(const Input: TInputState);
begin
  inherited HandleInput(Input);
  if (Input.LastAction = iaLaunch) or (Input.LastAction = iaConfirm) then
  begin
    FWorld.LoadLevel(FWorld.Level + 1);
    FWorld.TransitionTo(gsPlaying);
  end;
end;

procedure TLevelClearState.Update(Dt: Double);
begin
  inherited Update(Dt);
  FTimer := FTimer - Dt;
  if FTimer <= 0 then
  begin
    FWorld.LoadLevel(FWorld.Level + 1);
    FWorld.TransitionTo(gsPlaying);
  end;
end;

procedure TLevelClearState.Render(Buf: TScreenBuffer; SoundOn: Boolean);
begin
  inherited Render(Buf, SoundOn);
  Buf.FillRect(14, 9, 46, 15, ' ', dcWhite, dcBlue);
  Buf.DrawDoubleBox(14, 9, 46, 15, dcLightGreen, dcBlue);
  Buf.PutTextCentered(10, 15, 45, '* STAGE CLEAR! *', dcYellow, dcBlue);
  Buf.PutTextCentered(12, 15, 45, Format('BONUS: +%d PTS', [500 * FWorld.Level]), dcLightGreen, dcBlue);
  Buf.PutTextCentered(14, 15, 45, 'NEXT: ' + TLevelFactory.LevelName(FWorld.Level + 1), dcLightCyan, dcBlue);
end;

end.
