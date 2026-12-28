{ Unit adaptadora para entrada e saída no terminal (Adapter Pattern).
  Isola chamadas específicas de sistema operacional (Unix TermIO/BaseUnix ou
  fallback Crt no Windows) para modo raw, tela alternativa, som e leitura
  não-bloqueante do teclado. }
unit ConsoleAdapter;

{$mode objfpc}{$H+}

interface

uses
  SysUtils, GameTypes, ScreenBuffer
  {$IFDEF UNIX}
  , BaseUnix, TermIO
  {$ELSE}
  , Windows
  {$ENDIF}
  ;

type
  { Adaptador que controla o terminal em modo bruto e traduz teclas em ações do jogo }
  TConsoleAdapter = class
  private
    FBuffer: TScreenBuffer;
    FInitialized: Boolean;
    FSoundEnabled: Boolean;
    FHeldLeftTimer: Double;
    FHeldRightTimer: Double;
    {$IFDEF UNIX}
    FOrigTermIOS: Termios;
    FTermSaved: Boolean;
    {$ELSE}
    FInHandle: THandle;
    FOrigInMode: DWORD;
    FInModeSaved: Boolean;
    FOutHandle: THandle;
    FOrigOutMode: DWORD;
    FOutModeSaved: Boolean;
    FOrigOutCP: UINT;
    FOrigInCP: UINT;
    FCodePageSaved: Boolean;
    {$ENDIF}
    { Configura o terminal em modo não-canônico e sem eco de caracteres }
    procedure EnableRawMode;
    { Restaura as configurações originais do terminal antes de encerrar }
    procedure RestoreTerminal;
    { Lê todos os bytes disponíveis no stdin sem bloquear o loop principal }
    function ReadAvailableBytes(out Buf: AnsiString): Integer;
  public
    { Cria o adaptador e o buffer duplo de tela associado }
    constructor Create;
    { Garante o desligamento seguro do terminal e libera o buffer de tela }
    destructor Destroy; override;
    { Entra no modo raw, ativa tela alternativa e oculta o cursor }
    procedure Initialize;
    { Reseta cores, exibe o cursor, sai da tela alternativa e restaura o terminal }
    procedure Shutdown;
    { Envia para o terminal apenas as diferenças acumuladas no buffer }
    procedure Present;
    { Emite o sinal sonoro nativo do terminal (bell), se o som estiver habilitado }
    procedure Beep;
    { Lê e interpreta as teclas disponíveis, retornando o estado de entrada normalizado }
    function PollInput(Dt: Double): TInputState;
    property Buffer: TScreenBuffer read FBuffer;
    property SoundEnabled: Boolean read FSoundEnabled write FSoundEnabled;
    { Indica se o processo recebeu SIGINT/SIGTERM (Unix) para encerramento limpo }
    function SignalQuitRequested: Boolean;
  end;

implementation

{$IFDEF UNIX}
var
  GSignalQuit: Boolean = False;

procedure HandleTermSignal(Sig: LongInt); cdecl;
begin
  if (Sig = SIGINT) or (Sig = SIGTERM) then
  begin
    GSignalQuit := True;
  end;
end;
{$ENDIF}

constructor TConsoleAdapter.Create;
begin
  inherited Create;
  FBuffer := TScreenBuffer.Create(SCREEN_WIDTH, SCREEN_HEIGHT);
  FInitialized := False;
  FSoundEnabled := True;
  FHeldLeftTimer := 0.0;
  FHeldRightTimer := 0.0;
  {$IFDEF UNIX}
  FTermSaved := False;
  {$ELSE}
  FInHandle := INVALID_HANDLE_VALUE;
  FOrigInMode := 0;
  FInModeSaved := False;
  FOutHandle := INVALID_HANDLE_VALUE;
  FOrigOutMode := 0;
  FOutModeSaved := False;
  FOrigOutCP := 0;
  FOrigInCP := 0;
  FCodePageSaved := False;
  {$ENDIF}
end;

destructor TConsoleAdapter.Destroy;
begin
  Shutdown;
  FBuffer.Free;
  inherited Destroy;
end;

procedure TConsoleAdapter.EnableRawMode;
{$IFDEF UNIX}
var
  Raw: Termios;
begin
  if IsATTY(StdInputHandle) = 1 then
  begin
    if TCGetAttr(StdInputHandle, FOrigTermIOS) = 0 then
    begin
      FTermSaved := True;
      Raw := FOrigTermIOS;
      Raw.c_lflag := Raw.c_lflag and not (ICANON or ECHO);
      Raw.c_iflag := Raw.c_iflag and not (IXON or ICRNL);
      Raw.c_cc[VMIN] := 0;
      Raw.c_cc[VTIME] := 0;
      TCSetAttr(StdInputHandle, TCSANOW, Raw);
    end;
  end;
  GSignalQuit := False;
  FpSignal(SIGINT, SignalHandler(@HandleTermSignal));
  FpSignal(SIGTERM, SignalHandler(@HandleTermSignal));
end;
{$ELSE}
const
  ENABLE_VT_PROCESSING = $0004;
var
  Mode: DWORD;
begin
  { Ativa processamento de sequências ANSI (VT100) e UTF-8 no console Windows sem usar Crt }
  FOutHandle := GetStdHandle(STD_OUTPUT_HANDLE);
  if (FOutHandle <> INVALID_HANDLE_VALUE) and (FOutHandle <> 0) then
  begin
    if GetConsoleMode(FOutHandle, Mode) then
    begin
      FOrigOutMode := Mode;
      FOutModeSaved := True;
      SetConsoleMode(FOutHandle, Mode or ENABLE_VT_PROCESSING);
    end;
  end;

  FInHandle := GetStdHandle(STD_INPUT_HANDLE);
  if (FInHandle <> INVALID_HANDLE_VALUE) and (FInHandle <> 0) then
  begin
    if GetConsoleMode(FInHandle, Mode) then
    begin
      FOrigInMode := Mode;
      FInModeSaved := True;
      SetConsoleMode(FInHandle, Mode and not (ENABLE_ECHO_INPUT or ENABLE_LINE_INPUT));
    end;
  end;

  FOrigOutCP := GetConsoleOutputCP;
  FOrigInCP := GetConsoleCP;
  FCodePageSaved := True;
  SetConsoleOutputCP(CP_UTF8);
  SetConsoleCP(CP_UTF8);
end;
{$ENDIF}

procedure TConsoleAdapter.RestoreTerminal;
{$IFDEF UNIX}
begin
  if FTermSaved then
  begin
    TCSetAttr(StdInputHandle, TCSANOW, FOrigTermIOS);
    FTermSaved := False;
  end;
  FpSignal(SIGINT, SignalHandler(SIG_DFL));
  FpSignal(SIGTERM, SignalHandler(SIG_DFL));
end;
{$ELSE}
begin
  if FInModeSaved then
  begin
    SetConsoleMode(FInHandle, FOrigInMode);
    FInModeSaved := False;
  end;
  if FOutModeSaved then
  begin
    SetConsoleMode(FOutHandle, FOrigOutMode);
    FOutModeSaved := False;
  end;
  if FCodePageSaved then
  begin
    SetConsoleOutputCP(FOrigOutCP);
    SetConsoleCP(FOrigInCP);
    FCodePageSaved := False;
  end;
end;
{$ENDIF}

procedure TConsoleAdapter.Initialize;
begin
  if FInitialized then
  begin
    Exit;
  end;
  EnableRawMode;
  { Ativa tela alternativa, oculta cursor e limpa a tela }
  Write(#27'[?1049h'#27'[?25l'#27'[2J'#27'[H');
  Flush(Output);
  FBuffer.InvalidateAll;
  FInitialized := True;
end;

procedure TConsoleAdapter.Shutdown;
begin
  if not FInitialized then
  begin
    Exit;
  end;
  { Reseta atributos de cor, reexibe cursor e sai da tela alternativa }
  Write(#27'[0m'#27'[?25h'#27'[?1049l');
  Flush(Output);
  RestoreTerminal;
  FInitialized := False;
end;

procedure TConsoleAdapter.Present;
var
  Stream: AnsiString;
begin
  if not FInitialized then
  begin
    Exit;
  end;
  Stream := FBuffer.BuildDiffStream;
  if Length(Stream) > 0 then
  begin
    Write(Stream);
    Flush(Output);
  end;
end;

procedure TConsoleAdapter.Beep;
begin
  if FSoundEnabled and FInitialized then
  begin
    Write(#7);
    Flush(Output);
  end;
end;

function TConsoleAdapter.ReadAvailableBytes(out Buf: AnsiString): Integer;
{$IFDEF UNIX}
var
  FDSet: TFDSet;
  TV: TTimeVal;
  RawBuf: array[0..63] of Char;
  BytesRead: TSSize;
begin
  Buf := '';
  Result := 0;
  fpFD_ZERO(FDSet);
  fpFD_SET(StdInputHandle, FDSet);
  TV.tv_sec := 0;
  TV.tv_usec := 0;
  if fpSelect(StdInputHandle + 1, @FDSet, nil, nil, @TV) > 0 then
  begin
    BytesRead := fpRead(StdInputHandle, RawBuf[0], SizeOf(RawBuf));
    if BytesRead > 0 then
    begin
      SetString(Buf, PAnsiChar(@RawBuf[0]), BytesRead);
      Result := BytesRead;
    end;
  end;
end;
{$ELSE}
var
  NumEvents, EventsRead: DWORD;
  Rec: TInputRecord;
  Ch: Char;
begin
  Buf := '';
  Result := 0;
  if (FInHandle = INVALID_HANDLE_VALUE) or (FInHandle = 0) then
  begin
    Exit;
  end;

  NumEvents := 0;
  if not GetNumberOfConsoleInputEvents(FInHandle, NumEvents) then
  begin
    Exit;
  end;

  while NumEvents > 0 do
  begin
    EventsRead := 0;
    if (not ReadConsoleInput(FInHandle, Rec, 1, EventsRead)) or (EventsRead = 0) then
    begin
      Break;
    end;
    Dec(NumEvents);
    if (Rec.EventType = KEY_EVENT) and Rec.Event.KeyEvent.bKeyDown then
    begin
      case Rec.Event.KeyEvent.wVirtualKeyCode of
        VK_LEFT:
          Buf := Buf + #0#75;
        VK_RIGHT:
          Buf := Buf + #0#77;
        VK_ESCAPE:
          Buf := Buf + #27;
        VK_RETURN:
          Buf := Buf + #13;
        VK_SPACE:
          Buf := Buf + ' ';
      else
        Ch := Rec.Event.KeyEvent.AsciiChar;
        if Ch <> #0 then
        begin
          Buf := Buf + Ch;
        end;
      end;
    end;
  end;
  Result := Length(Buf);
end;
{$ENDIF}

function TConsoleAdapter.PollInput(Dt: Double): TInputState;
var
  Data: AnsiString;
  I: Integer;
  Ch: Char;
  HoldDuration: Double;
begin
  Result.LastAction := iaNone;
  HoldDuration := 0.085;

  if FHeldLeftTimer > 0 then
  begin
    FHeldLeftTimer := FHeldLeftTimer - Dt;
  end;
  if FHeldRightTimer > 0 then
  begin
    FHeldRightTimer := FHeldRightTimer - Dt;
  end;

  if ReadAvailableBytes(Data) > 0 then
  begin
    I := 1;
    while I <= Length(Data) do
    begin
      Ch := Data[I];
      if Ch = #27 then
      begin
        if (I + 2 <= Length(Data)) and (Data[I + 1] = '[') then
        begin
          case Data[I + 2] of
            'D':
              begin
                FHeldLeftTimer := HoldDuration;
                FHeldRightTimer := 0;
                Result.LastAction := iaLeft;
              end;
            'C':
              begin
                FHeldRightTimer := HoldDuration;
                FHeldLeftTimer := 0;
                Result.LastAction := iaRight;
              end;
          end;
          Inc(I, 3);
          Continue;
        end
        else if (I + 1 <= Length(Data)) and (Data[I + 1] = 'O') and (I + 2 <= Length(Data)) then
        begin
          case Data[I + 2] of
            'D':
              begin
                FHeldLeftTimer := HoldDuration;
                FHeldRightTimer := 0;
                Result.LastAction := iaLeft;
              end;
            'C':
              begin
                FHeldRightTimer := HoldDuration;
                FHeldLeftTimer := 0;
                Result.LastAction := iaRight;
              end;
          end;
          Inc(I, 3);
          Continue;
        end
        else
        begin
          Result.LastAction := iaQuit;
          Inc(I);
          Continue;
        end;
      end
      {$IFNDEF UNIX}
      else if (Ch = #0) or (Ch = #224) then
      begin
        if I + 1 <= Length(Data) then
        begin
          case Data[I + 1] of
            #75:
              begin
                FHeldLeftTimer := HoldDuration;
                FHeldRightTimer := 0;
                Result.LastAction := iaLeft;
              end;
            #77:
              begin
                FHeldRightTimer := HoldDuration;
                FHeldLeftTimer := 0;
                Result.LastAction := iaRight;
              end;
          end;
          Inc(I, 2);
          Continue;
        end;
      end
      {$ENDIF}
      else
      begin
        case UpCase(Ch) of
          'A', 'H':
            begin
              FHeldLeftTimer := HoldDuration;
              FHeldRightTimer := 0;
              Result.LastAction := iaLeft;
            end;
          'D', 'L':
            begin
              FHeldRightTimer := HoldDuration;
              FHeldLeftTimer := 0;
              Result.LastAction := iaRight;
            end;
          ' ':
            Result.LastAction := iaLaunch;
          #13, #10:
            Result.LastAction := iaConfirm;
          'P':
            Result.LastAction := iaPause;
          'Q':
            Result.LastAction := iaQuit;
          'R':
            Result.LastAction := iaRestart;
          'S':
            Result.LastAction := iaToggleSound;
        end;
      end;
      Inc(I);
    end;
  end;

  Result.LeftHeld := FHeldLeftTimer > 0;
  Result.RightHeld := FHeldRightTimer > 0;
end;

function TConsoleAdapter.SignalQuitRequested: Boolean;
begin
  {$IFDEF UNIX}
  Result := GSignalQuit;
  {$ELSE}
  Result := False;
  {$ENDIF}
end;

end.
