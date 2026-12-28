{ Programa principal do jogo Breakout DOS Edition.
  Responsável por instanciar o motor do jogo, iniciar o loop principal
  e garantir a liberação segura dos recursos ao encerrar. }
program BreakoutDOS;

{$mode objfpc}{$H+}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  GameEngine;

var
  Engine: TGameEngine;
begin
  Engine := TGameEngine.Create;
  try
    Engine.Run;
  finally
    Engine.Free;
  end;
end.
