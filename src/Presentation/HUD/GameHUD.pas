{ Unit responsável pela interface gráfica em modo texto (HUD).
  Implementa IGameObserver para reagir a eventos da partida exibindo mensagens
  de status, flash na moldura, placar, recorde persistido, vidas, combo e
  barras de progresso dos power-ups ativos. }
unit GameHUD;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, Math, GameTypes, GameEvents, ScreenBuffer, Paddle;

type
  { Painel lateral e moldura da arena no estilo arcade clássico DOS }
  TGameHUD = class(TObject, IGameObserver)
  private
    FStatusMessage: string;
    FStatusColor: TDosColor;
    FStatusTimer: Double;
    FBorderFlashTimer: Double;
    FBorderFlashColor: TDosColor;
    FHighScore: Integer;
    { Retorna o caminho absoluto do arquivo de recorde junto ao executável }
    function HighScorePath: string;
    { Lê o recorde salvo no arquivo local, caso exista }
    procedure LoadHighScore;
    { Grava o recorde atual no arquivo local (falha não-fatal se somente leitura) }
    procedure SaveHighScore;
    { Desenha uma barra horizontal de progresso para um power-up temporário }
    procedure DrawProgressBar(Buf: TScreenBuffer; X, Y, Width: Integer;
      Ratio: Double; FG: TDosColor; const LabelChar: string);
  protected
    { Ciclo de vida controlado explicitamente por TGameWorld (sem ref-counting COM) }
    function QueryInterface(constref IID: TGUID; out Obj): HResult; {$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
    function _AddRef: Integer; {$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
    function _Release: Integer; {$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
  public
    { Inicializa o HUD e carrega o recorde salvo em disco }
    constructor Create;
    { Salva o recorde antes de liberar o HUD }
    destructor Destroy; override;
    { Reage aos eventos publicados no barramento atualizando status e efeitos de borda }
    procedure OnGameEvent(const Event: TGameEvent);
    { Atualiza os temporizadores das mensagens de status e do flash da moldura }
    procedure Update(Dt: Double);
    { Atualiza e persiste o recorde caso a pontuação atual o supere }
    procedure UpdateHighScore(Score: Integer);
    { Limpa mensagens de status e flash de borda ao iniciar ou reiniciar uma partida }
    procedure ResetStatus;
    { Desenha a moldura dupla ao redor da área jogável com o título do jogo }
    procedure RenderPlayfieldFrame(Buf: TScreenBuffer; ShakeAmount: Double = 0.0);
    { Renderiza todo o painel lateral direito com métricas, power-ups e controles }
    procedure RenderSidebar(Buf: TScreenBuffer; Score, Level: Integer;
      const LevelTitle: string; Lives, Combo, BricksLeft: Integer;
      APaddle: TPaddle; HasFireBall, HasSlowBall, SoundOn: Boolean);
    property HighScore: Integer read FHighScore;
    property BorderFlashTimer: Double read FBorderFlashTimer;
  end;

implementation

function TGameHUD.QueryInterface(constref IID: TGUID; out Obj): HResult; {$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
begin
  if GetInterface(IID, Obj) then
  begin
    Result := S_OK;
  end
  else
  begin
    Result := E_NOINTERFACE;
  end;
end;

function TGameHUD._AddRef: Integer; {$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
begin
  Result := -1;
end;

function TGameHUD._Release: Integer; {$IFNDEF WINDOWS}cdecl{$ELSE}stdcall{$ENDIF};
begin
  Result := -1;
end;

constructor TGameHUD.Create;
begin
  inherited Create;
  FStatusMessage := 'READY!';
  FStatusColor := dcLightCyan;
  FStatusTimer := 0;
  FBorderFlashTimer := 0;
  FBorderFlashColor := dcLightCyan;
  FHighScore := 0;
  LoadHighScore;
end;

destructor TGameHUD.Destroy;
begin
  SaveHighScore;
  inherited Destroy;
end;

function TGameHUD.HighScorePath: string;
begin
  Result := ExtractFilePath(ParamStr(0)) + HIGHSCORE_FILE;
end;

procedure TGameHUD.LoadHighScore;
var
  F: TextFile;
  ValStr, Path: string;
begin
  Path := HighScorePath;
  if FileExists(Path) then
  begin
    try
      AssignFile(F, Path);
      Reset(F);
      ReadLn(F, ValStr);
      CloseFile(F);
      FHighScore := StrToIntDef(Trim(ValStr), 0);
    except
      FHighScore := 0;
    end;
  end;
end;

procedure TGameHUD.SaveHighScore;
var
  F: TextFile;
begin
  try
    AssignFile(F, HighScorePath);
    Rewrite(F);
    WriteLn(F, FHighScore);
    CloseFile(F);
  except
    { Ignora erro caso o diretório não permita escrita }
  end;
end;

procedure TGameHUD.UpdateHighScore(Score: Integer);
begin
  if Score > FHighScore then
  begin
    FHighScore := Score;
    SaveHighScore;
  end;
end;

procedure TGameHUD.ResetStatus;
begin
  FStatusMessage := 'READY!';
  FStatusColor := dcLightCyan;
  FStatusTimer := 1.5;
  FBorderFlashTimer := 0;
end;

procedure TGameHUD.OnGameEvent(const Event: TGameEvent);
begin
  case Event.Kind of
    geBrickDestroyed:
      begin
        if Event.LabelText <> '' then
        begin
          FStatusMessage := Event.LabelText;
          if Event.LabelText = 'BOOM!' then
          begin
            FBorderFlashTimer := 0.25;
            FBorderFlashColor := dcYellow;
          end;
        end
        else
        begin
          FStatusMessage := '+' + IntToStr(Event.Value) + ' PTS';
        end;
        FStatusColor := Event.Color;
        FStatusTimer := 1.2;
      end;
    gePowerUpCollected:
      begin
        FStatusMessage := Event.LabelText;
        FStatusColor := Event.Color;
        FStatusTimer := 2.0;
        FBorderFlashTimer := 0.25;
        FBorderFlashColor := Event.Color;
      end;
    geLifeLost:
      begin
        FStatusMessage := 'BALL LOST!';
        FStatusColor := dcLightRed;
        FStatusTimer := 2.0;
        FBorderFlashTimer := 0.45;
        FBorderFlashColor := dcLightRed;
      end;
    geLevelCleared:
      begin
        FStatusMessage := 'STAGE CLEAR!';
        FStatusColor := dcLightGreen;
        FStatusTimer := 2.5;
        FBorderFlashTimer := 0.6;
        FBorderFlashColor := dcYellow;
      end;
    geComboUpdated:
      begin
        if Event.Value >= 4 then
        begin
          FStatusMessage := 'COMBO x' + IntToStr(Min(Event.Value, 6)) + '!';
          FStatusColor := dcYellow;
          FStatusTimer := 1.2;
        end;
      end;
    geBallLaunched:
      begin
        FStatusMessage := 'GO!';
        FStatusColor := dcLightGreen;
        FStatusTimer := 0.8;
      end;
  end;
end;

procedure TGameHUD.Update(Dt: Double);
begin
  if FStatusTimer > 0 then
  begin
    FStatusTimer := Max(0.0, FStatusTimer - Dt);
  end;
  if FBorderFlashTimer > 0 then
  begin
    FBorderFlashTimer := Max(0.0, FBorderFlashTimer - Dt);
  end;
end;

procedure TGameHUD.DrawProgressBar(Buf: TScreenBuffer; X, Y, Width: Integer;
  Ratio: Double; FG: TDosColor; const LabelChar: string);
var
  I, Filled: Integer;
begin
  Ratio := ClampDouble(Ratio, 0.0, 1.0);
  Filled := Round(Ratio * Width);
  Buf.PutText(X, Y, LabelChar + ' ', FG, dcBlack);
  for I := 0 to Width - 1 do
  begin
    if I < Filled then
    begin
      Buf.PutCell(X + 2 + I, Y, '█', FG, dcBlack);
    end
    else
    begin
      Buf.PutCell(X + 2 + I, Y, '░', dcDarkGray, dcBlack);
    end;
  end;
end;

procedure TGameHUD.RenderPlayfieldFrame(Buf: TScreenBuffer; ShakeAmount: Double);
var
  FrameColor: TDosColor;
  TitleOffset: Integer;
begin
  if FBorderFlashTimer > 0 then
  begin
    FrameColor := FBorderFlashColor;
  end
  else
  begin
    FrameColor := dcLightCyan;
  end;

  TitleOffset := 0;
  if ShakeAmount > 0 then
  begin
    if (Trunc(ShakeAmount * 45) mod 2) = 0 then
    begin
      TitleOffset := -1;
    end
    else
    begin
      TitleOffset := 1;
    end;
  end;

  Buf.DrawDoubleBox(FIELD_LEFT - 1, FIELD_TOP - 1, FIELD_RIGHT + 1, FIELD_BOTTOM + 1,
    FrameColor, dcBlack);
  Buf.PutText(FIELD_LEFT + 2 + TitleOffset, FIELD_TOP - 1, ' BREAKOUT // DOS EDITION ', dcYellow, dcBlue);
end;

procedure TGameHUD.RenderSidebar(Buf: TScreenBuffer; Score, Level: Integer;
  const LevelTitle: string; Lives, Combo, BricksLeft: Integer;
  APaddle: TPaddle; HasFireBall, HasSlowBall, SoundOn: Boolean);
var
  SX, I, Y: Integer;
begin
  SX := SIDEBAR_LEFT;
  Buf.DrawDoubleBox(SX - 1, 1, SCREEN_WIDTH, SCREEN_HEIGHT, dcCyan, dcBlack);
  Buf.PutTextCentered(1, SX, SCREEN_WIDTH - 1, ' STATUS ', dcYellow, dcBlue);

  Y := 3;
  Buf.PutTextCentered(Y, SX, SCREEN_WIDTH - 1, 'SCORE', dcLightCyan, dcBlack);
  Buf.PutTextCentered(Y + 1, SX, SCREEN_WIDTH - 1, Format('%.7d', [Score]), dcWhite, dcBlack);

  Y := 6;
  Buf.PutTextCentered(Y, SX, SCREEN_WIDTH - 1, 'HIGH SCORE', dcLightMagenta, dcBlack);
  Buf.PutTextCentered(Y + 1, SX, SCREEN_WIDTH - 1, Format('%.7d', [FHighScore]), dcYellow, dcBlack);

  Y := 9;
  Buf.PutText(SX + 1, Y, 'STAGE ' + IntToStr(Level), dcLightGreen, dcBlack);
  Buf.PutText(SX + 1, Y + 1, Copy(LevelTitle, 1, SIDEBAR_WIDTH - 3), dcGreen, dcBlack);

  Y := 12;
  Buf.PutText(SX + 1, Y, 'LIVES', dcLightRed, dcBlack);
  for I := 1 to MAX_LIVES do
  begin
    if I <= Lives then
    begin
      Buf.PutText(SX + 1 + (I - 1) * 2, Y + 1, '♥', dcLightRed, dcBlack);
    end
    else
    begin
      Buf.PutText(SX + 1 + (I - 1) * 2, Y + 1, '·', dcDarkGray, dcBlack);
    end;
  end;

  Y := 14;
  Buf.PutText(SX + 1, Y, 'BRICKS: ' + Format('%2d', [BricksLeft]), dcLightGray, dcBlack);
  if Combo >= 2 then
  begin
    Buf.PutText(SX + 1, Y + 1, 'COMBO: x' + IntToStr(Min(Combo, 6)), dcYellow, dcBlack);
  end
  else
  begin
    Buf.PutText(SX + 1, Y + 1, 'COMBO:  -', dcDarkGray, dcBlack);
  end;

  Y := 16;
  if APaddle.ExpandTimer > 0 then
  begin
    DrawProgressBar(Buf, SX + 1, Y, 11, APaddle.ExpandTimer / POWERUP_DURATION, dcLightGreen, 'E');
    Inc(Y);
  end;
  if APaddle.ShrinkTimer > 0 then
  begin
    DrawProgressBar(Buf, SX + 1, Y, 11, APaddle.ShrinkTimer / POWERUP_DURATION, dcLightRed, 'S');
    Inc(Y);
  end;
  if APaddle.HasLaser then
  begin
    DrawProgressBar(Buf, SX + 1, Y, 11, APaddle.LaserTimer / POWERUP_DURATION, dcLightMagenta, 'L');
    Inc(Y);
  end;
  if HasFireBall and (Y <= 18) then
  begin
    Buf.PutText(SX + 1, Y, 'F FIREBALL ON', dcYellow, dcRed);
    Inc(Y);
  end;
  if HasSlowBall and (Y <= 18) then
  begin
    Buf.PutText(SX + 1, Y, 'W SLOW-MO ON', dcLightBlue, dcBlack);
    Inc(Y);
  end;

  if FStatusTimer > 0 then
  begin
    Buf.PutTextCentered(19, SX, SCREEN_WIDTH - 1, Copy(FStatusMessage, 1, 16), FStatusColor, dcBlack);
  end;

  Buf.PutText(SX - 1, 20, '╠════════════════════╣', dcCyan, dcBlack);
  Buf.PutText(SX + 1, 21, '◄►/AD:Move SPC:Go', dcLightGray, dcBlack);
  if SoundOn then
  begin
    Buf.PutText(SX + 1, 22, 'P:Pause S:Snd ON ', dcLightGray, dcBlack);
  end
  else
  begin
    Buf.PutText(SX + 1, 22, 'P:Pause S:Snd OFF', dcDarkGray, dcBlack);
  end;
  Buf.PutText(SX + 1, 23, 'R:Reset  Q:Quit  ', dcLightGray, dcBlack);
end;

end.
