{ Unit que define textos flutuantes temporários exibidos na arena.
  Usada para mostrar ganhos de pontos e nomes de power-ups coletados. }
unit FloatingText;

{$mode objfpc}{$H+}

interface

uses
  Math, GameTypes, ScreenBuffer;

type
  { Entidade textual animada que sobe lentamente e desaparece após um tempo }
  TFloatingText = class
  private
    FPos: TVec2;
    FText: string[24];
    FColor: TDosColor;
    FLife: Double;
    FMaxLife: Double;
  public
    { Cria um texto flutuante centralizado na posição informada }
    constructor Create(AX, AY: Double; const AText: string; AColor: TDosColor; ALife: Double = 0.85);
    { Desloca o texto para cima e reduz sua duração restante }
    procedure Update(Dt: Double);
    { Indica se o texto ainda deve continuar visível na tela }
    function IsAlive: Boolean; inline;
    { Renderiza o texto no buffer de tela, esmaecendo antes de desaparecer }
    procedure Render(Buf: TScreenBuffer);
  end;

implementation

constructor TFloatingText.Create(AX, AY: Double; const AText: string; AColor: TDosColor; ALife: Double);
begin
  inherited Create;
  FPos := Vec2(AX, AY);
  FText := AText;
  FColor := AColor;
  FLife := ALife;
  FMaxLife := ALife;
end;

procedure TFloatingText.Update(Dt: Double);
begin
  FPos.Y := FPos.Y - 3.2 * Dt;
  FLife := FLife - Dt;
end;

function TFloatingText.IsAlive: Boolean; inline;
begin
  Result := FLife > 0;
end;

procedure TFloatingText.Render(Buf: TScreenBuffer);
var
  Col: TDosColor;
  TX, TY: Integer;
begin
  if not IsAlive then
  begin
    Exit;
  end;
  if FLife / Max(0.001, FMaxLife) < 0.3 then
  begin
    Col := dcDarkGray;
  end
  else
  begin
    Col := FColor;
  end;
  TX := ClampInt(Round(FPos.X) - Length(FText) div 2, FIELD_LEFT + 1, FIELD_RIGHT - Length(FText));
  TY := ClampInt(Round(FPos.Y), FIELD_TOP, FIELD_BOTTOM);
  Buf.PutText(TX, TY, FText, Col, dcBlack);
end;

end.
