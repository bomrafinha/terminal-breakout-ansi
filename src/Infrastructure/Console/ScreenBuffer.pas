{ Unit que implementa o buffer duplo (double-buffering) de tela em modo texto.
  Mantém uma matriz de células front/back e gera apenas as sequências ANSI
  das posições alteradas entre frames, eliminando flicker na renderização. }
unit ScreenBuffer;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, GameTypes;

type
  { Tela virtual DOS de tamanho fixo com renderização diferencial em ANSI }
  TScreenBuffer = class
  private
    FWidth: Integer;
    FHeight: Integer;
    FBack: array of TScreenCell;
    FFront: array of TScreenCell;
    FDirtyAll: Boolean;
    { Calcula o índice linear no vetor interno a partir das coordenadas 1-based }
    function IndexOf(X, Y: Integer): Integer; inline;
  public
    { Aloca os buffers front e back com as dimensões especificadas }
    constructor Create(AWidth, AHeight: Integer);
    { Preenche todo o buffer de desenho com espaços nas cores informadas }
    procedure Clear(AFG: TDosColor = dcLightGray; ABG: TDosColor = dcBlack);
    { Força o reenvio de todas as células da tela no próximo frame }
    procedure InvalidateAll;
    { Desenha um único caractere UTF-8 com cores nas coordenadas (X, Y) }
    procedure PutCell(X, Y: Integer; const AGlyph: string; AFG, ABG: TDosColor);
    { Escreve uma string UTF-8 horizontalmente a partir de (X, Y) }
    procedure PutText(X, Y: Integer; const AText: string; AFG, ABG: TDosColor);
    { Escreve um texto centralizado horizontalmente entre LeftX e RightX na linha Y }
    procedure PutTextCentered(Y, LeftX, RightX: Integer; const AText: string; AFG, ABG: TDosColor);
    { Preenche uma área retangular inteira com o mesmo glifo e cores }
    procedure FillRect(X1, Y1, X2, Y2: Integer; const AGlyph: string; AFG, ABG: TDosColor);
    { Desenha uma moldura retangular com linhas duplas no estilo DOS }
    procedure DrawDoubleBox(X1, Y1, X2, Y2: Integer; AFG, ABG: TDosColor);
    { Desenha uma moldura retangular com linhas simples no estilo DOS }
    procedure DrawSingleBox(X1, Y1, X2, Y2: Integer; AFG, ABG: TDosColor);
    { Compara Back e Front buffer e retorna o stream ANSI apenas das diferenças }
    function BuildDiffStream: AnsiString;
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
  end;

implementation

const
  ANSI_FG: array[TDosColor] of string = (
    '30', '34', '32', '36', '31', '35', '33', '37',
    '90', '94', '92', '96', '91', '95', '93', '97'
  );
  ANSI_BG: array[TDosColor] of string = (
    '40', '44', '42', '46', '41', '45', '43', '47',
    '100', '104', '102', '106', '101', '105', '103', '107'
  );

{ Extrai o próximo caractere UTF-8 completo da string e avança PosIdx }
function NextUtf8Char(const S: string; var PosIdx: Integer): string;
var
  B: Byte;
  Len: Integer;
begin
  if PosIdx > Length(S) then
  begin
    Result := '';
    Exit;
  end;

  B := Ord(S[PosIdx]);
  if (B and $80) = 0 then
  begin
    Len := 1;
  end
  else if (B and $E0) = $C0 then
  begin
    Len := 2;
  end
  else if (B and $F0) = $E0 then
  begin
    Len := 3;
  end
  else if (B and $F8) = $F0 then
  begin
    Len := 4;
  end
  else
  begin
    Len := 1;
  end;

  Result := Copy(S, PosIdx, Len);
  Inc(PosIdx, Len);
end;

{ Conta o número de caracteres visíveis (codepoints) em uma string UTF-8 }
function Utf8Length(const S: string): Integer;
var
  Idx: Integer;
begin
  Result := 0;
  Idx := 1;
  while Idx <= Length(S) do
  begin
    NextUtf8Char(S, Idx);
    Inc(Result);
  end;
end;

constructor TScreenBuffer.Create(AWidth, AHeight: Integer);
begin
  inherited Create;
  FWidth := AWidth;
  FHeight := AHeight;
  SetLength(FBack, FWidth * FHeight);
  SetLength(FFront, FWidth * FHeight);
  Clear(dcLightGray, dcBlack);
  FDirtyAll := True;
end;

function TScreenBuffer.IndexOf(X, Y: Integer): Integer; inline;
begin
  Result := (Y - 1) * FWidth + (X - 1);
end;

procedure TScreenBuffer.Clear(AFG: TDosColor; ABG: TDosColor);
var
  I: Integer;
  EmptyCell: TScreenCell;
begin
  EmptyCell := MakeCell(' ', AFG, ABG);
  for I := 0 to High(FBack) do
  begin
    FBack[I] := EmptyCell;
  end;
end;

procedure TScreenBuffer.InvalidateAll;
begin
  FDirtyAll := True;
end;

procedure TScreenBuffer.PutCell(X, Y: Integer; const AGlyph: string; AFG, ABG: TDosColor);
begin
  if (X < 1) or (X > FWidth) or (Y < 1) or (Y > FHeight) then
  begin
    Exit;
  end;
  FBack[IndexOf(X, Y)] := MakeCell(AGlyph, AFG, ABG);
end;

procedure TScreenBuffer.PutText(X, Y: Integer; const AText: string; AFG, ABG: TDosColor);
var
  Idx, Col: Integer;
  Ch: string;
begin
  if (Y < 1) or (Y > FHeight) then
  begin
    Exit;
  end;
  Idx := 1;
  Col := X;
  while Idx <= Length(AText) do
  begin
    Ch := NextUtf8Char(AText, Idx);
    if (Col >= 1) and (Col <= FWidth) then
    begin
      FBack[IndexOf(Col, Y)] := MakeCell(Ch, AFG, ABG);
    end;
    Inc(Col);
  end;
end;

procedure TScreenBuffer.PutTextCentered(Y, LeftX, RightX: Integer; const AText: string; AFG, ABG: TDosColor);
var
  AvailWidth, TextLen, StartX: Integer;
begin
  AvailWidth := RightX - LeftX + 1;
  TextLen := Utf8Length(AText);
  StartX := LeftX + (AvailWidth - TextLen) div 2;
  PutText(StartX, Y, AText, AFG, ABG);
end;

procedure TScreenBuffer.FillRect(X1, Y1, X2, Y2: Integer; const AGlyph: string; AFG, ABG: TDosColor);
var
  X, Y: Integer;
begin
  for Y := Y1 to Y2 do
  begin
    for X := X1 to X2 do
    begin
      PutCell(X, Y, AGlyph, AFG, ABG);
    end;
  end;
end;

procedure TScreenBuffer.DrawDoubleBox(X1, Y1, X2, Y2: Integer; AFG, ABG: TDosColor);
var
  X, Y: Integer;
begin
  PutCell(X1, Y1, '╔', AFG, ABG);
  PutCell(X2, Y1, '╗', AFG, ABG);
  PutCell(X1, Y2, '╚', AFG, ABG);
  PutCell(X2, Y2, '╝', AFG, ABG);
  for X := X1 + 1 to X2 - 1 do
  begin
    PutCell(X, Y1, '═', AFG, ABG);
    PutCell(X, Y2, '═', AFG, ABG);
  end;
  for Y := Y1 + 1 to Y2 - 1 do
  begin
    PutCell(X1, Y, '║', AFG, ABG);
    PutCell(X2, Y, '║', AFG, ABG);
  end;
end;

procedure TScreenBuffer.DrawSingleBox(X1, Y1, X2, Y2: Integer; AFG, ABG: TDosColor);
var
  X, Y: Integer;
begin
  PutCell(X1, Y1, '┌', AFG, ABG);
  PutCell(X2, Y1, '┐', AFG, ABG);
  PutCell(X1, Y2, '└', AFG, ABG);
  PutCell(X2, Y2, '┘', AFG, ABG);
  for X := X1 + 1 to X2 - 1 do
  begin
    PutCell(X, Y1, '─', AFG, ABG);
    PutCell(X, Y2, '─', AFG, ABG);
  end;
  for Y := Y1 + 1 to Y2 - 1 do
  begin
    PutCell(X1, Y, '│', AFG, ABG);
    PutCell(X2, Y, '│', AFG, ABG);
  end;
end;

function TScreenBuffer.BuildDiffStream: AnsiString;
var
  X, Y, Idx: Integer;
  LastX, LastY: Integer;
  CurFG, CurBG: TDosColor;
  ColorSet: Boolean;
  Cell: TScreenCell;
  OutBuf: AnsiString;
begin
  OutBuf := '';
  LastX := -1;
  LastY := -1;
  ColorSet := False;
  CurFG := dcLightGray;
  CurBG := dcBlack;

  for Y := 1 to FHeight do
  begin
    for X := 1 to FWidth do
    begin
      Idx := IndexOf(X, Y);
      Cell := FBack[Idx];
      if FDirtyAll or (not CellsEqual(Cell, FFront[Idx])) then
      begin
        if (Y <> LastY) or (X <> LastX + 1) then
        begin
          OutBuf := OutBuf + #27'[' + IntToStr(Y) + ';' + IntToStr(X) + 'H';
        end;

        if (not ColorSet) or (Cell.FG <> CurFG) or (Cell.BG <> CurBG) then
        begin
          OutBuf := OutBuf + #27'[' + ANSI_FG[Cell.FG] + ';' + ANSI_BG[Cell.BG] + 'm';
          CurFG := Cell.FG;
          CurBG := Cell.BG;
          ColorSet := True;
        end;

        OutBuf := OutBuf + Cell.Glyph;
        FFront[Idx] := Cell;
        LastX := X;
        LastY := Y;
      end;
    end;
  end;

  FDirtyAll := False;
  Result := OutBuf;
end;

end.
