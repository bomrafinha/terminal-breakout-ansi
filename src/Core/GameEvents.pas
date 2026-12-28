{ Unit que define o contrato de observador de eventos do jogo (Observer Pattern).
  Permite que HUD, efeitos ou outros módulos reajam a acontecimentos da partida
  sem acoplamento direto com a lógica de física ou simulação. }
unit GameEvents;

{$mode objfpc}{$H+}

interface

uses
  GameTypes;

type
  { Interface implementada por qualquer componente interessado em eventos do jogo }
  IGameObserver = interface
    ['{D7D8C5A1-4B2E-4F90-9A11-7C3E8B5F2014}']
    { Chamado sempre que um novo evento de domínio é publicado no barramento }
    procedure OnGameEvent(const Event: TGameEvent);
  end;

implementation

end.
