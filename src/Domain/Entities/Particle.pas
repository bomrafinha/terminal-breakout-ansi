{ Unit que define partículas visuais de faíscas e estilhaços.
  Dá retorno visual (juice) quando blocos são destruídos ou explodem. }
unit Particle;

{$mode objfpc}{$H+}

interface

uses
  Math, GameTypes, ScreenBuffer;

type
  { Entidade efêmera com física simples (velocidade + gravidade) e tempo de vida }
  TParticle = class
  private
    FPos: TVec2;
    FVel: TVec2;
    FLife: Double;
    FMaxLife: Double;
    FColor: TDosColor;
    FGlyph: string[4];
  public
    { Cria uma partícula com posição, velocidade, tempo de vida, cor e caractere }
    constructor Create(AX, AY, AVX, AVY, ALife: Double; AColor: TDosColor; const AGlyph: string);
    { Atualiza posição aplicando gravidade leve e reduz o tempo restante de vida }
    procedure Update(Dt: Double);
    { Indica se a partícula ainda está viva e dentro dos limites da arena }
    function IsAlive: Boolean; inline;
    { Desenha a partícula esmaecendo sua cor perto do fim da vida }
    procedure Render(Buf: TScreenBuffer);
  end;

implementation

constructor TParticle.Create(AX, AY, AVX, AVY, ALife: Double; AColor: TDosColor; const AGlyph: string);
begin
  inherited Create;
  FPos := Vec2(AX, AY);
  FVel := Vec2(AVX, AVY);
  FLife := ALife;
  FMaxLife := ALife;
  FColor := AColor;
  FGlyph := AGlyph;
end;

procedure TParticle.Update(Dt: Double);
begin
  FPos.X := FPos.X + FVel.X * Dt;
  FPos.Y := FPos.Y + FVel.Y * Dt;
  FVel.Y := FVel.Y + 18.0 * Dt;
  FLife := FLife - Dt;
end;

function TParticle.IsAlive: Boolean; inline;
begin
  Result := (FLife > 0) and
            (FPos.X >= FIELD_LEFT) and (FPos.X <= FIELD_RIGHT) and
            (FPos.Y >= FIELD_TOP) and (FPos.Y <= FIELD_BOTTOM);
end;

procedure TParticle.Render(Buf: TScreenBuffer);
var
  Col: TDosColor;
begin
  if not IsAlive then
  begin
    Exit;
  end;
  if FLife / Max(0.001, FMaxLife) < 0.35 then
  begin
    Col := dcDarkGray;
  end
  else
  begin
    Col := FColor;
  end;
  Buf.PutCell(Round(FPos.X), Round(FPos.Y), FGlyph, Col, dcBlack);
end;

end.
