{ Unit que define a entidade bloco (tijolo) do cenário.
  Representa blocos macios, reforçados, blindados, dourados indestrutíveis
  e explosivos (TNT), com suporte a resistência (HP) e flash visual de dano. }
unit Brick;

{$mode objfpc}{$H+}

interface

uses
  Math, GameTypes, ScreenBuffer;

type
  { Entidade que representa um bloco posicionado na grade da fase }
  TBrick = class
  private
    FGridX: Integer;
    FGridY: Integer;
    FLeft: Integer;
    FTop: Integer;
    FWidth: Integer;
    FKind: TBrickKind;
    FHP: Integer;
    FMaxHP: Integer;
    FBaseColor: TDosColor;
    FPoints: Integer;
    FAlive: Boolean;
    FFlashTimer: Double;
  public
    { Cria um bloco na célula de grade (AGridX, AGridY) conforme o tipo e cor }
    constructor Create(AGridX, AGridY: Integer; AKind: TBrickKind; AColor: TDosColor);
    { Atualiza o temporizador de brilho branco após receber dano }
    procedure Update(Dt: Double);
    { Aplica dano ao bloco e retorna True se ele foi destruído neste golpe }
    function TakeDamage(Damage: Integer): Boolean;
    { Informa se o bloco ainda está ativo e pode ser destruído pelo jogador }
    function IsDestructible: Boolean; inline;
    { Desenha o bloco no buffer de tela com aparência correspondente ao tipo e HP }
    procedure Render(Buf: TScreenBuffer);
    property GridX: Integer read FGridX;
    property GridY: Integer read FGridY;
    property Left: Integer read FLeft;
    property Top: Integer read FTop;
    property Width: Integer read FWidth;
    property Kind: TBrickKind read FKind;
    property HP: Integer read FHP;
    property MaxHP: Integer read FMaxHP;
    property BaseColor: TDosColor read FBaseColor;
    property Points: Integer read FPoints;
    property Alive: Boolean read FAlive write FAlive;
  end;

implementation

constructor TBrick.Create(AGridX, AGridY: Integer; AKind: TBrickKind; AColor: TDosColor);
begin
  inherited Create;
  FGridX := AGridX;
  FGridY := AGridY;
  FLeft := BRICK_ORIGIN_X + AGridX * BRICK_WIDTH;
  FTop := BRICK_ORIGIN_Y + AGridY * BRICK_HEIGHT;
  FWidth := BRICK_WIDTH;
  FKind := AKind;
  FBaseColor := AColor;
  FAlive := AKind <> bkNone;
  FFlashTimer := 0;

  case AKind of
    bkSoft:
      begin
        FMaxHP := 1;
        FPoints := 50;
      end;
    bkMedium:
      begin
        FMaxHP := 2;
        FPoints := 120;
      end;
    bkHard:
      begin
        FMaxHP := 3;
        FPoints := 250;
      end;
    bkExplosive:
      begin
        FMaxHP := 1;
        FPoints := 180;
      end;
    bkGold:
      begin
        FMaxHP := 999;
        FPoints := 0;
      end;
  else
    FMaxHP := 0;
    FPoints := 0;
  end;
  FHP := FMaxHP;
end;

procedure TBrick.Update(Dt: Double);
begin
  if FFlashTimer > 0 then
  begin
    FFlashTimer := Max(0.0, FFlashTimer - Dt);
  end;
end;

function TBrick.TakeDamage(Damage: Integer): Boolean;
begin
  Result := False;
  if (not FAlive) or (not IsDestructible) then
  begin
    Exit;
  end;
  Dec(FHP, Damage);
  FFlashTimer := 0.09;
  if FHP <= 0 then
  begin
    FHP := 0;
    FAlive := False;
    Result := True;
  end;
end;

function TBrick.IsDestructible: Boolean; inline;
begin
  Result := FAlive and (FKind <> bkGold) and (FKind <> bkNone);
end;

procedure TBrick.Render(Buf: TScreenBuffer);
var
  I: Integer;
  FG, BG: TDosColor;
  Glyph: string;
begin
  if not FAlive then
  begin
    Exit;
  end;

  if FFlashTimer > 0 then
  begin
    FG := dcWhite;
    BG := dcWhite;
    Glyph := '█';
  end
  else
  begin
    BG := dcBlack;
    case FKind of
      bkSoft:
        begin
          FG := FBaseColor;
          Glyph := '█';
        end;
      bkMedium:
        begin
          FG := FBaseColor;
          if FHP >= 2 then
          begin
            Glyph := '▓';
          end
          else
          begin
            Glyph := '▒';
          end;
        end;
      bkHard:
        begin
          if FHP >= 3 then
          begin
            FG := dcLightGray;
            BG := dcDarkGray;
            Glyph := '▓';
          end
          else if FHP = 2 then
          begin
            FG := dcYellow;
            BG := dcDarkGray;
            Glyph := '▒';
          end
          else
          begin
            FG := dcLightRed;
            BG := dcDarkGray;
            Glyph := '░';
          end;
        end;
      bkGold:
        begin
          FG := dcYellow;
          BG := dcBrown;
          Glyph := '▒';
        end;
      bkExplosive:
        begin
          FG := dcYellow;
          BG := dcRed;
          Glyph := '*';
        end;
    else
      Exit;
    end;
  end;

  for I := 0 to FWidth - 2 do
  begin
    if (FKind = bkExplosive) and (FFlashTimer <= 0) then
    begin
      if I = 0 then
      begin
        Buf.PutCell(FLeft + I, FTop, '[', dcLightRed, dcRed);
      end
      else if I = FWidth - 2 then
      begin
        Buf.PutCell(FLeft + I, FTop, ']', dcLightRed, dcRed);
      end
      else
      begin
        Buf.PutCell(FLeft + I, FTop, Glyph, FG, BG);
      end;
    end
    else if (FKind = bkHard) and (FFlashTimer <= 0) then
    begin
      if I = 0 then
      begin
        Buf.PutCell(FLeft + I, FTop, '╟', FG, BG);
      end
      else if I = FWidth - 2 then
      begin
        Buf.PutCell(FLeft + I, FTop, '╢', FG, BG);
      end
      else
      begin
        Buf.PutCell(FLeft + I, FTop, Glyph, FG, BG);
      end;
    end
    else
    begin
      Buf.PutCell(FLeft + I, FTop, Glyph, FG, BG);
    end;
  end;
end;

end.
