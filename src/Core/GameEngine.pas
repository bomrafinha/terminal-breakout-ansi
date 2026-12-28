{ Unit responsável pelo motor principal do jogo (Facade / Game Loop).
  Coordena o adaptador de console, o mundo do jogo e a máquina de estados
  a uma taxa alvo de ~60 quadros por segundo. }
unit GameEngine;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, GameTypes, ConsoleAdapter, GameWorld, GameStateIntf,
  TitleState, PlayingState, PausedState, LevelClearState, GameOverState, VictoryState;

type
  { Controlador principal que gerencia o ciclo de vida, loop e troca de estados }
  TGameEngine = class
  private
    FConsole: TConsoleAdapter;
    FWorld: TGameWorld;
    FStates: array[TGameStateKind] of IGameState;
    FCurrentKind: TGameStateKind;
    FCurrentState: IGameState;
    { Executa a saída do estado atual e entra no novo estado solicitado }
    procedure ChangeState(NewKind: TGameStateKind);
  public
    { Inicializa gerador aleatório, console, mundo e pré-instancia os estados }
    constructor Create;
    { Libera referências de estados, mundo e adaptador de console }
    destructor Destroy; override;
    { Executa o loop principal do jogo até o usuário solicitar saída }
    procedure Run;
  end;

implementation

constructor TGameEngine.Create;
begin
  inherited Create;
  Randomize;
  FConsole := TConsoleAdapter.Create;
  FWorld := TGameWorld.Create;

  FStates[gsTitle]      := TTitleState.Create(FWorld, FConsole);
  FStates[gsPlaying]    := TPlayingState.Create(FWorld, FConsole);
  FStates[gsPaused]     := TPausedState.Create(FWorld, FConsole);
  FStates[gsLevelClear] := TLevelClearState.Create(FWorld, FConsole);
  FStates[gsGameOver]   := TGameOverState.Create(FWorld, FConsole);
  FStates[gsVictory]    := TVictoryState.Create(FWorld, FConsole);

  FCurrentKind := gsTitle;
  FCurrentState := FStates[gsTitle];
end;

destructor TGameEngine.Destroy;
var
  Kind: TGameStateKind;
begin
  FCurrentState := nil;
  for Kind := Low(TGameStateKind) to High(TGameStateKind) do
  begin
    FStates[Kind] := nil;
  end;
  FWorld.Free;
  FConsole.Free;
  inherited Destroy;
end;

procedure TGameEngine.ChangeState(NewKind: TGameStateKind);
begin
  if FCurrentState <> nil then
  begin
    FCurrentState.OnExit;
  end;
  FCurrentKind := NewKind;
  FCurrentState := FStates[NewKind];
  if FCurrentState <> nil then
  begin
    FCurrentState.OnEnter;
  end;
end;

procedure TGameEngine.Run;
var
  LastTick, NowTick, ElapsedMs: QWord;
  Dt: Double;
  Input: TInputState;
begin
  FConsole.Initialize;
  try
    FCurrentState.OnEnter;
    LastTick := GetTickCount64;

    while (not FWorld.RequestQuit) and (not FConsole.SignalQuitRequested) do
    begin
      NowTick := GetTickCount64;
      ElapsedMs := NowTick - LastTick;
      LastTick := NowTick;
      Dt := ClampDouble(ElapsedMs / 1000.0, 0.001, MAX_DELTA_TIME);

      Input := FConsole.PollInput(Dt);
      FCurrentState.HandleInput(Input);

      if FWorld.HasPendingState then
      begin
        FWorld.HasPendingState := False;
        ChangeState(FWorld.PendingState);
      end;

      FCurrentState.Update(Dt);

      if FWorld.HasPendingState then
      begin
        FWorld.HasPendingState := False;
        ChangeState(FWorld.PendingState);
      end;

      FCurrentState.Render(FConsole.Buffer, FConsole.SoundEnabled);
      FConsole.Present;

      NowTick := GetTickCount64;
      ElapsedMs := NowTick - LastTick;
      if ElapsedMs < FRAME_TIME_MS then
      begin
        Sleep(FRAME_TIME_MS - ElapsedMs);
      end;
    end;
  finally
    FConsole.Shutdown;
  end;
end;

end.
