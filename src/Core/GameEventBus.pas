{ Unit responsável pelo barramento de eventos do jogo (Observer Pattern).
  Gerencia a inscrição e notificação de observadores registrados. }
unit GameEventBus;

{$mode objfpc}{$H+}

interface

uses
  Classes, GameTypes, GameEvents;

type
  { Barramento que desacopla a simulação dos componentes de interface e feedback }
  TGameEventBus = class
  private
    FObservers: TInterfaceList;
  public
    { Inicializa a lista interna de observadores }
    constructor Create;
    { Libera a lista interna de observadores }
    destructor Destroy; override;
    { Inscreve um observador para receber eventos publicados }
    procedure Subscribe(const Observer: IGameObserver);
    { Remove a inscrição de um observador }
    procedure Unsubscribe(const Observer: IGameObserver);
    { Notifica todos os observadores inscritos sobre o evento informado }
    procedure Publish(const Event: TGameEvent);
  end;

implementation

constructor TGameEventBus.Create;
begin
  inherited Create;
  FObservers := TInterfaceList.Create;
end;

destructor TGameEventBus.Destroy;
begin
  FObservers.Free;
  inherited Destroy;
end;

procedure TGameEventBus.Subscribe(const Observer: IGameObserver);
begin
  if (Observer <> nil) and (FObservers.IndexOf(Observer) < 0) then
  begin
    FObservers.Add(Observer);
  end;
end;

procedure TGameEventBus.Unsubscribe(const Observer: IGameObserver);
begin
  if Observer <> nil then
  begin
    FObservers.Remove(Observer);
  end;
end;

procedure TGameEventBus.Publish(const Event: TGameEvent);
var
  I: Integer;
  Obs: IGameObserver;
begin
  for I := 0 to FObservers.Count - 1 do
  begin
    Obs := FObservers[I] as IGameObserver;
    if Obs <> nil then
    begin
      Obs.OnGameEvent(Event);
    end;
  end;
end;

end.
