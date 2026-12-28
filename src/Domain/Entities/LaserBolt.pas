{ Unit que define os projéteis de laser disparados pela raquete.
  Utilizada quando o jogador coleta o power-up de Laser duplo. }
unit LaserBolt;

{$mode objfpc}{$H+}

interface

uses
  GameTypes, ScreenBuffer;

type
  { Entidade que representa um tiro vertical de laser saindo da raquete }
  TLaserBolt = class
  private
    FPos: TVec2;
    FAlive: Boolean;
  public
    { Cria um novo projétil de laser nas coordenadas iniciais informadas }
    constructor Create(AX, AY: Double);
    { Move o laser para cima e desativa-o ao sair do topo da arena }
    procedure Update(Dt: Double);
    { Desenha o feixe vertical de laser no buffer de tela }
    procedure Render(Buf: TScreenBuffer);
    property Pos: TVec2 read FPos write FPos;
    property Alive: Boolean read FAlive write FAlive;
  end;

implementation

constructor TLaserBolt.Create(AX, AY: Double);
begin
  inherited Create;
  FPos := Vec2(AX, AY);
  FAlive := True;
end;

procedure TLaserBolt.Update(Dt: Double);
begin
  FPos.Y := FPos.Y - 26.0 * Dt;
  if FPos.Y < FIELD_TOP then
  begin
    FAlive := False;
  end;
end;

procedure TLaserBolt.Render(Buf: TScreenBuffer);
begin
  if not FAlive then
  begin
    Exit;
  end;
  Buf.PutCell(Round(FPos.X), Round(FPos.Y), '│', dcLightRed, dcBlack);
end;

end.
