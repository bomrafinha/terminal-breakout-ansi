{ Unit que define as cápsulas de power-up que caem de blocos destruídos.
  Encapsula movimentação vertical, animação pulsante e metadados visuais
  (cor, símbolo e título) de cada tipo de bônus ou penalidade. }
unit PowerUp;

{$mode objfpc}{$H+}

interface

uses
  GameTypes, ScreenBuffer;

type
  { Entidade que representa uma cápsula coletável caindo pela arena }
  TPowerUp = class
  private
    FPos: TVec2;
    FKind: TPowerUpKind;
    FAlive: Boolean;
    FPulse: Double;
  public
    { Cria uma cápsula de power-up na posição e tipo especificados }
    constructor Create(AX, AY: Double; AKind: TPowerUpKind);
    { Desloca a cápsula para baixo e atualiza o efeito pulsante de fundo }
    procedure Update(Dt: Double);
    { Renderiza a cápsula no formato [X] no buffer de tela }
    procedure Render(Buf: TScreenBuffer);
    { Retorna a cor DOS associada ao tipo de power-up informado }
    class function ColorOf(AKind: TPowerUpKind): TDosColor;
    { Retorna o caractere símbolo exibido dentro da cápsula }
    class function SymbolOf(AKind: TPowerUpKind): string;
    { Retorna o texto de feedback exibido ao coletar o power-up }
    class function TitleOf(AKind: TPowerUpKind): string;
    property Pos: TVec2 read FPos write FPos;
    property Kind: TPowerUpKind read FKind;
    property Alive: Boolean read FAlive write FAlive;
  end;

implementation

constructor TPowerUp.Create(AX, AY: Double; AKind: TPowerUpKind);
begin
  inherited Create;
  FPos := Vec2(AX, AY);
  FKind := AKind;
  FAlive := True;
  FPulse := 0;
end;

procedure TPowerUp.Update(Dt: Double);
begin
  FPos.Y := FPos.Y + 6.5 * Dt;
  FPulse := FPulse + Dt * 8.0;
  if FPos.Y > FIELD_BOTTOM then
  begin
    FAlive := False;
  end;
end;

class function TPowerUp.ColorOf(AKind: TPowerUpKind): TDosColor;
begin
  case AKind of
    puExpand:    Result := dcLightGreen;
    puShrink:    Result := dcLightRed;
    puMultiBall: Result := dcLightCyan;
    puSlow:      Result := dcLightBlue;
    puLaser:     Result := dcLightMagenta;
    puFireBall:  Result := dcYellow;
    puExtraLife: Result := dcWhite;
  else
    Result := dcWhite;
  end;
end;

class function TPowerUp.SymbolOf(AKind: TPowerUpKind): string;
begin
  case AKind of
    puExpand:    Result := 'E';
    puShrink:    Result := 'S';
    puMultiBall: Result := 'M';
    puSlow:      Result := 'W';
    puLaser:     Result := 'L';
    puFireBall:  Result := 'F';
    puExtraLife: Result := '+';
  else
    Result := '?';
  end;
end;

class function TPowerUp.TitleOf(AKind: TPowerUpKind): string;
begin
  case AKind of
    puExpand:    Result := 'EXPAND!';
    puShrink:    Result := 'SHRINK!';
    puMultiBall: Result := 'MULTI-BALL!';
    puSlow:      Result := 'SLOW-MO!';
    puLaser:     Result := 'LASER!';
    puFireBall:  Result := 'FIREBALL!';
    puExtraLife: Result := '1UP!';
  else
    Result := 'BONUS!';
  end;
end;

procedure TPowerUp.Render(Buf: TScreenBuffer);
var
  X, Y: Integer;
  BG: TDosColor;
begin
  if not FAlive then
  begin
    Exit;
  end;
  X := Round(FPos.X);
  Y := Round(FPos.Y);
  if (Y < FIELD_TOP) or (Y > FIELD_BOTTOM) then
  begin
    Exit;
  end;
  if Sin(FPulse) > 0 then
  begin
    BG := dcBlue;
  end
  else
  begin
    BG := dcBlack;
  end;
  Buf.PutText(X - 1, Y, '[' + SymbolOf(FKind) + ']', ColorOf(FKind), BG);
end;

end.
