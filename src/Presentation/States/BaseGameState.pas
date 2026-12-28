{ Unit que fornece a classe base abstrata/comum para os estados do jogo.
  Compartilha referências ao mundo e ao console, além de tratar ações globais
  como sair do jogo (Q/Esc) e alternar o som (S). }
unit BaseGameState;

{$mode objfpc}{$H+}

interface

uses
  GameTypes, ScreenBuffer, ConsoleAdapter, GameWorld, LevelFactory, GameStateIntf;

type
  { Implementação base reutilizada por todos os estados concretos do jogo }
  TBaseGameState = class(TInterfacedObject, IGameState)
  protected
    FWorld: TGameWorld;
    FConsole: TConsoleAdapter;
  public
    { Recebe as dependências compartilhadas do mundo e do adaptador de console }
    constructor Create(AWorld: TGameWorld; AConsole: TConsoleAdapter);
    { Hook chamado ao entrar no estado (padrão vazio para sobrescrita) }
    procedure OnEnter; virtual;
    { Hook chamado ao sair do estado (padrão vazio para sobrescrita) }
    procedure OnExit; virtual;
    { Trata comandos globais comuns a todas as telas (sair e ligar/desligar som) }
    procedure HandleInput(const Input: TInputState); virtual;
    { Avança o tempo de animação global e atualiza temporizadores do HUD }
    procedure Update(Dt: Double); virtual;
    { Limpa a tela e renderiza a moldura da arena junto ao painel lateral (HUD) }
    procedure Render(Buf: TScreenBuffer; SoundOn: Boolean); virtual;
  end;

implementation

constructor TBaseGameState.Create(AWorld: TGameWorld; AConsole: TConsoleAdapter);
begin
  inherited Create;
  FWorld := AWorld;
  FConsole := AConsole;
end;

procedure TBaseGameState.OnEnter;
begin
end;

procedure TBaseGameState.OnExit;
begin
end;

procedure TBaseGameState.HandleInput(const Input: TInputState);
begin
  if Input.LastAction = iaQuit then
  begin
    FWorld.RequestQuit := True;
  end
  else if Input.LastAction = iaToggleSound then
  begin
    FConsole.SoundEnabled := not FConsole.SoundEnabled;
  end;
end;

procedure TBaseGameState.Update(Dt: Double);
begin
  FWorld.AnimTime := FWorld.AnimTime + Dt;
  FWorld.HUD.Update(Dt);
end;

procedure TBaseGameState.Render(Buf: TScreenBuffer; SoundOn: Boolean);
begin
  Buf.Clear(dcLightGray, dcBlack);
  FWorld.HUD.RenderPlayfieldFrame(Buf, FWorld.ScreenShake);
  FWorld.HUD.RenderSidebar(Buf, FWorld.Score, FWorld.Level,
    TLevelFactory.LevelName(FWorld.Level), FWorld.Lives, FWorld.Combo,
    FWorld.CountDestructibleBricks, FWorld.Paddle,
    FWorld.HasAnyFireBall, FWorld.HasAnySlowBall, SoundOn);
end;

end.
