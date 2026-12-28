{ Unit responsável pela construção das fases do jogo (Factory Method / Builder).
  Define 5 fases retrô inspiradas nos clássicos de DOS usando mapas ASCII
  simples de ler, manter e expandir. }
unit LevelFactory;

{$mode objfpc}{$H+}

interface

uses
  Generics.Collections, GameTypes, Brick;

type
  { Lista genérica de blocos com gerenciamento automático de memória }
  TBrickList = specialize TObjectList<TBrick>;

  { Modelo declarativo de uma fase: nome, bônus de velocidade e grade ASCII }
  TLevelBlueprint = record
    Name: string;
    BallSpeedBonus: Double;
    Rows: array[0..BRICK_ROWS - 1] of string[BRICK_COLS];
  end;

  { Fábrica responsável por instanciar os blocos de cada fase a partir do blueprint }
  TLevelFactory = class
  private
    { Retorna a cor DOS correspondente à linha do mapa para criar efeito arco-íris }
    class function RowColor(RowIdx: Integer): TDosColor;
    { Converte um caractere do mapa ASCII no tipo de bloco equivalente }
    class function CharToBrickKind(Ch: Char): TBrickKind;
    { Obtém o blueprint correspondente ao número da fase (limitado ao intervalo válido) }
    class function GetBlueprint(LevelNum: Integer): TLevelBlueprint;
  public
    { Retorna o número total de fases disponíveis no jogo }
    class function TotalLevels: Integer;
    { Retorna o título amigável da fase informada }
    class function LevelName(LevelNum: Integer): string;
    { Preenche OutBricks com os blocos da fase e retorna a velocidade base da bola }
    class function BuildLevel(LevelNum: Integer; OutBricks: TBrickList): Double;
  end;

implementation

const
  LEVEL_BLUEPRINTS: array[1..5] of TLevelBlueprint = (
    (
      Name: 'RAINBOW WALL';
      BallSpeedBonus: 0.0;
      Rows: (
        '...........',
        '.111111111.',
        '.1111X1111.',
        '.222222222.',
        '.111111111.',
        '...........',
        '...........',
        '...........',
        '...........'
      )
    ),
    (
      Name: 'PYRAMID FORT';
      BallSpeedBonus: 2.0;
      Rows: (
        '.....3.....',
        '....222....',
        '...21X12...',
        '..2111112..',
        '.211111112.',
        'G111111111G',
        '...........',
        '...........',
        '...........'
      )
    ),
    (
      Name: 'SPACE INVADER';
      BallSpeedBonus: 3.5;
      Rows: (
        '..1.....1..',
        '...1...1...',
        '..2222222..',
        '.22.3X3.22.',
        '.222222222.',
        '.2.22222.2.',
        '.2.2...2.2.',
        '....1.1....',
        '...........'
      )
    ),
    (
      Name: 'DIAMOND CORE';
      BallSpeedBonus: 5.0;
      Rows: (
        '.....3.....',
        '....2X2....',
        '...23G32...',
        '..21X3X12..',
        '.2113G3112.',
        '..2113112..',
        '...21112...',
        '....212....',
        '.....1.....'
      )
    ),
    (
      Name: 'DOS FORTRESS';
      BallSpeedBonus: 6.5;
      Rows: (
        '333.GXG.333',
        '2.2.3X3.2.2',
        '22X23332X22',
        '1.2.212.2.1',
        '11111X11111',
        '22.G222G.22',
        '.111111111.',
        '..G.....G..',
        '...........'
      )
    )
  );

class function TLevelFactory.TotalLevels: Integer;
begin
  Result := Length(LEVEL_BLUEPRINTS);
end;

class function TLevelFactory.RowColor(RowIdx: Integer): TDosColor;
const
  PALETTE: array[0..8] of TDosColor = (
    dcLightRed,
    dcRed,
    dcYellow,
    dcLightGreen,
    dcGreen,
    dcLightCyan,
    dcCyan,
    dcLightBlue,
    dcLightMagenta
  );
begin
  Result := PALETTE[RowIdx mod Length(PALETTE)];
end;

class function TLevelFactory.CharToBrickKind(Ch: Char): TBrickKind;
begin
  case Ch of
    '1': Result := bkSoft;
    '2': Result := bkMedium;
    '3': Result := bkHard;
    'G': Result := bkGold;
    'X': Result := bkExplosive;
  else
    Result := bkNone;
  end;
end;

class function TLevelFactory.GetBlueprint(LevelNum: Integer): TLevelBlueprint;
var
  Clamped: Integer;
begin
  Clamped := ClampInt(LevelNum, 1, TotalLevels);
  Result := LEVEL_BLUEPRINTS[Clamped];
end;

class function TLevelFactory.LevelName(LevelNum: Integer): string;
begin
  Result := GetBlueprint(LevelNum).Name;
end;

class function TLevelFactory.BuildLevel(LevelNum: Integer; OutBricks: TBrickList): Double;
var
  BP: TLevelBlueprint;
  R, C: Integer;
  RowStr: string;
  Kind: TBrickKind;
begin
  OutBricks.Clear;
  BP := GetBlueprint(LevelNum);
  Result := BALL_BASE_SPEED + BP.BallSpeedBonus;

  for R := 0 to BRICK_ROWS - 1 do
  begin
    RowStr := BP.Rows[R];
    for C := 0 to BRICK_COLS - 1 do
    begin
      if C + 1 <= Length(RowStr) then
      begin
        Kind := CharToBrickKind(RowStr[C + 1]);
        if Kind <> bkNone then
        begin
          OutBricks.Add(TBrick.Create(C, R, Kind, RowColor(R)));
        end;
      end;
    end;
  end;
end;

end.
