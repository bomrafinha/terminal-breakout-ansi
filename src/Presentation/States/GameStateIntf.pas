{ Unit que define a interface dos estados da tela do jogo (State Pattern).
  Cada tela (título, jogo, pausa, vitória, etc.) implementa este contrato. }
unit GameStateIntf;

{$mode objfpc}{$H+}

interface

uses
  GameTypes, ScreenBuffer;

type
  { Contrato comum para todos os estados da máquina de estados do jogo }
  IGameState = interface
    ['{A2B4C6D8-1122-3344-5566-778899AABBCC}']
    { Executado uma vez quando o estado passa a ser o estado ativo }
    procedure OnEnter;
    { Executado uma vez imediatamente antes de sair deste estado }
    procedure OnExit;
    { Processa as entradas de teclado do jogador neste estado }
    procedure HandleInput(const Input: TInputState);
    { Atualiza a lógica do estado usando o delta de tempo (em segundos) }
    procedure Update(Dt: Double);
    { Desenha os elementos visuais deste estado no buffer de tela }
    procedure Render(Buf: TScreenBuffer; SoundOn: Boolean);
  end;

implementation

end.
