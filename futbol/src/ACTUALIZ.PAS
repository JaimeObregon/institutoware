{$G+}{$R-}
{
Carece de protector de pantalla;
}

Program Emparejamientos;

Uses
  Dos, Crt, Graph, Raton, Memory;

Label
  1;

{$I CONTADOR.INC}

Var
  OldKeyVec             : Pointer;

Procedure DevoradoraTeclas; Assembler;
  Asm
    PUSH AX
    PUSHF
    IN AL,60h
    IN AL,61h
    MOV AH,AL
    OR AL,80h
    OUT 61h,AL
    XCHG AH,AL
    OUT 61h,AL
    POPF
    CLI
    MOV AL,20h
    OUT 20h,AL
    POP AX
    IRET
  End;

Procedure Inhabilita;
  Begin
    GetIntVec(9, OldKeyVec);
    SetIntVec(9, @DevoradoraTeclas);
  End;

Procedure Habilita;
  Begin
    SetIntVec(9, OldKeyVec);
  End;

Var
  Y, Jorn                       : Word;
  MemXMSTotal                   : LongInt;
  Icono1                        : XMSHandle;
  Icono2                        : XMSHandle;
  Partido, Parte                : Byte;
  Ya                            : Boolean;
  Equipo, Resultado             : Boolean;
  FontTitulo                    : Pointer;
  FontGrande                    : Pointer;
  FontNormal                    : Pointer;
  PitchGrande                   : Array[0..97] Of Byte;
  PitchTitulo                   : Array[0..97] Of Byte;
  PitchNormal                   : Array[0..97] Of Byte;
  Ok, Opt                       : Byte;
  ActHasta                      : Byte;
  Jornada                       : Byte;
  Encuentros                    : Array[1..42] Of Array[1..11] Of Array[1..2] Of Byte;
  Resultados                    : Array[1..42] Of Array[1..11] Of Array[1..2] Of Byte;

Const
  Equipos                       : Array[0..22] Of String[15] =
  (
  'No definido',   { 00 }
  'Albacete',      { 01 }
  'Athletic',      { 02 }
  'Atl‚tico',      { 03 }
  'Barcelona',     { 04 }
  'Betis',         { 05 }
  'Celta',         { 06 }
  'Compostela',    { 07 }
  'Deportivo'  ,   { 08 }
  'Espanyol',      { 09 }
  'M‚rida',        { 10 }
  'Oviedo',        { 11 }
  'Racing',        { 12 }
  'Rayo Vallecano',{ 13 }
  'Real Madrid',   { 14 }
  'Real Sociedad', { 15 }
  'Salamanca',     { 16 }
  'Sevilla',       { 17 }
  'Sporting',      { 18 }
  'Tenerife',      { 19 }
  'Valencia',      { 20 }
  'Valladolid',    { 21 }
  'Zaragoza'       { 22 }
  );

Var
  Paleta                : Array[0..255] Of Array[1..3] Of Byte;

Procedure Pulsado(X1, Y1, X2, Y2 : Word);
  Begin
    SetColor(08);
    Line(X1, Y1, X2, Y1);
    Line(X1, Y1, X1, Y2);
    SetColor(15);
    Line(X2, Y1, X2, Y2);
    Line(X1, Y2, X2, Y2);
  End;

Procedure PonColor(C, R, G, B : Byte);
  Begin
    Port[$3C8] := C; Port[$3C9] := R; Port[$3C9] := G; Port[$3C9] := B;
    Port[$3C8] := C; Port[$3C9] := R; Port[$3C9] := G; Port[$3C9] := B;
  End;

Procedure CogeColor(C : Byte; Var R, G, B :  Byte);
  Begin
    Port[$3C8] := C; R := Port[$3C9]; G := Port[$3C9]; B := Port[$3C9];
    Port[$3C8] := C; R := Port[$3C9]; G := Port[$3C9]; B := Port[$3C9];
  End;

Procedure Apaga;
  Var
    R, G, B, X                  : Byte;
  Begin
    For Y:=0 To 255 Do CogeColor(Y, Paleta[Y][1], Paleta[Y][2], Paleta[Y][3]);
    For X:=0 To 63 Do
      For Y:=0 To 70 Do
        Begin
          CogeColor(Y, R, G, B);
          If R > 0 Then Dec(R);
          If G > 0 Then Dec(G);
          If B > 0 Then Dec(B);
          PonColor(Y, R, G, B);
        End;
  End;

Procedure Enciende;
  Var
    R, G, B, X                  : Byte;
  Begin
    For X:=0 To 63 Do
      For Y:=0 To 70 Do
        Begin
          CogeColor(Y, R, G, B);
          If R < Paleta[Y][1] Then Inc(R);
          If G < Paleta[Y][2] Then Inc(G);
          If B < Paleta[Y][3] Then Inc(B);
          PonColor(Y, R, G, B);
        End;
  End;

Procedure Marco(X1, Y1, X2, Y2 : Word);
  Var
    Izq, Cen, Der                 : Boolean;
    X, Y, Xa, Ya                  : Word;
  Begin
    Ok := 0;
    LeerRaton(X, Y, Izq, Cen, Der);
    If (X > X1) And (Y > Y1) And (X < X2) And (Y < Y2) Then
      Begin
        SetColor(1); PunteroOff; Rectangle(X1-3, Y1-3, X2+3, Y2+3); PunteroOn;
        Repeat
          LeerRaton(Xa, Ya, Izq, Cen, Der);
        Until (Izq) Or (Xa<X1) Or (Xa>X2) Or (Ya>Y2) Or (Ya<Y1);
        SetColor(2); PunteroOff; Rectangle(X1-3, Y1-3, X2+3, Y2+3); PunteroOn;
        If Izq Then
          Begin
            Ok:=1;
            PunteroOff;
            Pulsado(X1, Y1, X2, Y2);
            PunteroOn;
            Repeat
              LeerRaton(Xa, Ya, Izq, Cen, Der);
            Until NOT Izq;
            LeerRaton(X, Y, Izq, Cen, Der);
            If NOT ((X > X1) And (Y > Y1) And (X < X2) And (Y < Y2)) Then
              Begin
                PunteroOff;
                SetColor(15);
                Line(X1, Y1, X2, Y1);
                Line(X1, Y1, X1, Y2);
                SetColor(08);
                Line(X2, Y1, X2, Y2);
                Line(X1, Y2, X2, Y2);
                PunteroOn;
                Ok:=0;
                Exit;
              End;
          End;
      End;
  End;

Procedure DibujaIcono(A, B : Word; Nombre : XMSHandle);
  Var
    Linea                       : Array[0..32] Of Array[0..70] Of Byte;
    X, Y                        : Word;
  Begin
    XMS_2_RAM(@Linea, Nombre, 70*32);
    For Y:=1 To 29 Do
      Begin
        For X:=2 To 66 Do
          Begin
            If Linea[Y][X] <> 255 Then
              PutPixel(A+X, B+Y, Linea[Y][X]);
          End;
      End;
  End;

Procedure Recursos;
  Var
    Linea, X                    : Byte;
    DS, DF                      : LongInt;
  Begin
    TextColor(4);
    GotoXY(31, 16); WriteLn('Memoria extendida');
    GotoXY(15, 17); TextColor(8);
    Write('±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±');
    Linea := (XMS_Free*50) Div MemXMSTotal;
    GotoXY(15, 17); TextColor(2);
    For X:=0 To 50-Linea Do Write('²');
    WriteLn; TextColor(4);
    GotoXY(30, 19); WriteLn('Memoria convencional');
    GotoXY(15, 20); TextColor(8);
    Write('±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±');
    Linea := (MaxAvail*50) Div 640000;
    GotoXY(15, 20); TextColor(2);
    For X:=0 To 49-Linea Do Write('²');
    WriteLn; TextColor(7);
    TextColor(4);
    GotoXY(35, 22); WriteLn('Disco duro');
    GotoXY(15, 23); TextColor(8);
    Write('±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±');
    GotoXY(15, 23); TextColor(2);
    DS := DiskSize(0) Div 100;
    DF := DiskFree(0) Div 100;
    Linea := (DS-DF)*50 Div DS;
    For X:=0 To Linea Do Write('²');
    WriteLn; TextColor(7);
  End;

Procedure InicializaGraficos;
  Var
    GrMode, GrDriver            : Integer;
  Begin
    GrMode := Detect; GrDriver := Detect;
    InitGraph(GrMode, GrDriver, 'EGAVGA.BGI');
    If GraphResult <> GrOk Then
      Begin
        TextMode(3);
        WriteLn('Error 001:', GraphResult, '.');
        Writeln('  No se pudo inicializar los gr ficos.');
        Writeln('  Programa abortado.');
        WriteLn;
        Halt;
      End;
  End;

Function Cod(Car : Char) : Byte;
  Begin
    Case Car Of
      'a' : Cod:=00; 'b' : Cod:=01; 'c' : Cod:=02; 'd' : Cod:=03; 'e' : Cod:=04;
      'f' : Cod:=05; 'g' : Cod:=06; 'h' : Cod:=07; 'i' : Cod:=08; 'j' : Cod:=09;
      'k' : Cod:=10; 'l' : Cod:=11; 'm' : Cod:=12; 'n' : Cod:=13; '¤' : Cod:=14;
      'o' : Cod:=15; 'p' : Cod:=16; 'q' : Cod:=17; 'r' : Cod:=18; 's' : Cod:=19;
      't' : Cod:=20; 'u' : Cod:=21; 'v' : Cod:=22; 'w' : Cod:=23; 'x' : Cod:=24;
      'y' : Cod:=25; 'z' : Cod:=26; 'A' : Cod:=27; 'B' : Cod:=28; 'C' : Cod:=29;
      'D' : Cod:=30; 'E' : Cod:=31; 'F' : Cod:=32; 'G' : Cod:=33; 'H' : Cod:=34;
      'I' : Cod:=35; 'J' : Cod:=36; 'K' : Cod:=37; 'L' : Cod:=38; 'M' : Cod:=39;
      'N' : Cod:=40; '¥' : Cod:=41; 'O' : Cod:=42; 'P' : Cod:=43; 'Q' : Cod:=44;
      'R' : Cod:=45; 'S' : Cod:=46; 'T' : Cod:=47; 'U' : Cod:=48; 'V' : Cod:=49;
      'W' : Cod:=50; 'X' : Cod:=51; 'Y' : Cod:=52; 'Z' : Cod:=53; '0' : Cod:=54;
      '1' : Cod:=55; '2' : Cod:=56; '3' : Cod:=57; '4' : Cod:=58; '5' : Cod:=59;
      '6' : Cod:=60; '7' : Cod:=61; '8' : Cod:=62; '9' : Cod:=63; '§' : Cod:=64;
      '¦' : Cod:=65; '<' : Cod:=66; '>' : Cod:=67; ',' : Cod:=68; ';' : Cod:=69;
      '.' : Cod:=70; ':' : Cod:=71; '-' : Cod:=72; '_' : Cod:=73; '€' : Cod:=74;
      '‡' : Cod:=75; ' ' : Cod:=76; '‚' : Cod:=77; '¡' : Cod:=78; '¢' : Cod:=79;
      '£' : Cod:=80; '+' : Cod:=81; '*' : Cod:=82; '/' : Cod:=83; '\' : Cod:=84;
      '!' : Cod:=85; '­' : Cod:=86; '?' : Cod:=87; '¨' : Cod:=88; '"' : Cod:=89;
      '$' : Cod:=90; '%' : Cod:=91; '&' : Cod:=92; '(' : Cod:=93; ')' : Cod:=94;
      '=' : Cod:=95; ' ' : Cod:=96;  Else Cod:=96;
    End;
  End;

Procedure TextoTitulo(X, Y : Word; T : String; C : Byte; A : Byte);
  Var
    Codigos                     : Array[0..254] Of Byte;
    V, U, Z, W, Delay, R        : Word;
  Begin
    For Z:=0 To Length(T) Do Codigos[Z]:=Cod(T[Z+1]);
    If A = 0 Then
      Begin
        R:=0;
        For Z:=0 To Length(T) Do R:=R+PitchTitulo[Cod(T[Z+1])];
        X := 320; R:=R Div 2; Dec(X, R);
      End;
    Dec(X, 8); Delay := 0;
    For W:=0 To Length(T)-1 Do
      Begin
        Z := Codigos[W];
        For U:=0 To 19 Do
          For V:=0 To PitchTitulo[Codigos[W]] Do
            If Mem[Seg(FontTitulo^):Ofs(FontTitulo^)+((Z*400)+V+(U*20))]<>0 Then
              PutPixel(V+X+(PitchTitulo[Codigos[W-1]])+Delay, U+Y, {Mem[Seg(Font^):Ofs(Font^)+((Z*400)+V+(U*20))]}C);
        Inc(Delay, PitchTitulo[Codigos[W-1]]);
      End;
  End;

Function Num(V : String) :  LongInt;
  Var
    E           : Integer;
    A           : LongInt;
  Begin
    Val(V, A, E);
    Num := A;
  End;

Procedure TextoNormal(X, Y : Word; T : String; C : Byte; A : Byte);
  Var
    Codigos                     : Array[0..254] Of Byte;
    V, U, Z, W, Delay, R        : Word;
  Begin
    For Z:=0 To Length(T) Do Codigos[Z]:=Cod(T[Z+1]);
    If A = 0 Then
      Begin
        R:=0;
        For Z:=0 To Length(T) Do R:=R+PitchNormal[Cod(T[Z+1])];
        X := 320; R:=R Div 2; Dec(X, R);
      End;
    Dec(X, 5); Delay := 0;
    For W:=0 To Length(T)-1 Do
      Begin
        Z := Codigos[W];
        For U:=0 To 19 Do
          For V:=0 To PitchNormal[Codigos[W]] Do
            If Mem[Seg(FontNormal^):Ofs(FontNormal^)+((Z*400)+V+(U*20))]<>0 Then
              PutPixel(V+X+(PitchNormal[Codigos[W-1]])+Delay, U+Y, C);
        Inc(Delay, PitchNormal[Codigos[W-1]]);
      End;
  End;

Procedure TextoGrande(X, Y : Word; T : String; C : Byte; A : Byte);
  Var
    Codigos                     : Array[0..254] Of Byte;
    V, U, Z, W, Delay, R        : Word;
  Begin
    For Z:=0 To Length(T) Do Codigos[Z]:=Cod(T[Z+1]);
    If A = 0 Then
      Begin
        R:=0;
        For Z:=0 To Length(T) Do R:=R+PitchGrande[Cod(T[Z+1])];
        X := 320; R:=R Div 2; Dec(X, R);
      End;
    Dec(X, 15); Delay := 0;
    For W:=0 To Length(T)-1 Do
      Begin
        Z := Codigos[W];
        For U:=0 To 19 Do
          For V:=0 To PitchGrande[Codigos[W]] Do
            If Mem[Seg(FontGrande^):Ofs(FontGrande^)+((Z*400)+V+(U*20))]<>0 Then
              PutPixel(V+X+(PitchGrande[Codigos[W-1]])+Delay, U+Y, C);
        Inc(Delay, PitchGrande[Codigos[W-1]]);
      End;
  End;

Procedure CargarLetrasTitulo;
  Var
    X, Y, Z                     : LongInt;
    Fichero                     : File;
    Linea                       : Array[0..20] Of Byte;
    Nada                        : Array[1..640] of byte;
  Begin
    {$I-}
    Assign(Fichero, 'LETRAS.VGA'); Reset(Fichero, 1);
    {$I+}
    If IOResult<>0 Then
      Begin
        TextMode(3);
        WriteLn('Error 002:1.');
        Writeln('  No se pudo abrir "LETRAS.VGA".');
        Writeln('  Programa abortado.');
        WriteLn;
        Halt;
      End;
    For Z:=0 To 96 Do
      Begin
        If (Z >= 0) And (Z <= 25) Then
        Seek(Fichero, 34+(10240)+(Z*20)+((Z Div 25)*(640*19)));
        If (Z >= 25) And (Z <= 51) Then
        Seek(Fichero, 34+(10240)+(Z*20)+((Z Div 25)*(640*19))+20*7);
        If (Z >= 50) And (Z <= 75) Then
        Seek(Fichero, 34+(10240)+(Z*20)+((Z Div 25)*(640*19))+20*14);
        If (Z >= 75) And (Z <= 96) Then
        Seek(Fichero, 34+(10240)+(Z*20)+((Z Div 25)*(640*19))+20*21);
        For Y:=0 To 19 Do
          Begin
            BlockRead(Fichero, Linea, 20);
            For X:=0 To 19 Do
              If Linea[X]=0 Then
                Mem[Seg(FontTitulo^):Ofs(FontTitulo^)+((Z*400)+X+(Y*20))]:=15;
            BlockRead(Fichero, nada, 620);
            {
            Seek(Fichero, FilePos(Fichero)+620);
            }
          End;
      End;
    Close(Fichero);
  End;

Procedure CargarLetrasNormal;
  Var
    X, Y, Z                     : LongInt;
    Fichero                     : File;
    Linea                       : Array[0..20] Of Byte;
    Nada                        : Array[1..640] of byte;
  Begin
    {$I-}
    Assign(Fichero, 'LETRAS.VGA'); Reset(Fichero, 1);
    {$I+}
    If IOResult<>0 Then
      Begin
        TextMode(3);
        WriteLn('Error 002:3.');
        Writeln('  No se pudo abrir "LETRAS.VGA".');
        Writeln('  Programa abortado.');
        WriteLn;
        Halt;
      End;
    For Z:=0 To 96 Do
      Begin
        Seek(Fichero, 640*199+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))));
        If (Z >= 25) And (Z <= 51) Then
        Seek(Fichero, 640*199+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))+20*7));
        If (Z >= 50) And (Z <= 75) Then
        Seek(Fichero, 640*199+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))+20*14));
        If (Z >= 75) And (Z <= 96) Then
        Seek(Fichero, 640*199+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))+20*21));
        For Y:=0 To 19 Do
          Begin
            BlockRead(Fichero, Linea, 20);
            For X:=0 To 19 Do
              If Linea[X]=0 Then
                Mem[Seg(FontNormal^):Ofs(FontNormal^)+((Z*400)+X+(Y*20))]:=15;
            {
            Seek(Fichero, FilePos(Fichero)+620);
            }
            BlockRead(Fichero, nada, 620);
          End;
      End;
    Close(Fichero);
  End;

Procedure CargarLetrasGrande;
  Var
    X, Y, Z                     : LongInt;
    Fichero                     : File;
    Linea                       : Array[0..20] Of Byte;
    Nada                        : Array[1..640] of byte;
  Begin
    {$I-}
    Assign(Fichero, 'LETRAS.VGA'); Reset(Fichero, 1);
    {$I+}
    If IOResult<>0 Then
      Begin
        TextMode(3);
        WriteLn('Error 002:4.');
        Writeln('  No se pudo abrir "LETRAS.VGA".');
        Writeln('  Programa abortado.');
        WriteLn;
        Halt;
      End;
    For Z:=0 To 96 Do
      Begin
        If (Z >= 0) And (Z <= 25) Then
        Seek(Fichero, 640*99+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))));
        If (Z >= 25) And (Z <= 51) Then
        Seek(Fichero, 640*99+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))+20*7));
        If (Z >= 50) And (Z <= 75) Then
        Seek(Fichero, 640*99+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))+20*14));
        If (Z >= 75) And (Z <= 96) Then
        Seek(Fichero, 640*99+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))+20*21));
        For Y:=0 To 19 Do
          Begin
            BlockRead(Fichero, Linea, 20);
            For X:=0 To 19 Do
              If Linea[X]=0 Then
                Mem[Seg(FontGrande^):Ofs(FontGrande^)+((Z*400)+X+(Y*20))]:=15;
            {
            Seek(Fichero, FilePos(Fichero)+620);
            }
            BlockRead(Fichero, nada, 620);
          End;
      End;
    Close(Fichero);
  End;
Function Numero(Num : LongInt) : String;
  Var
    Cadena      : String;
    X, Y        : Byte;
  Begin
    Str(Num, Cadena);
    Y:=0;
    For X:=Length(Cadena) DownTo 2 Do
      Begin
        Inc(Y);
        If Y=3 Then
          Begin
            Y:=0;
            Insert('.', Cadena, X);
          End;
      End;
    Numero:=Cadena;
  End;

Procedure Boton(X1, Y1, X2, Y2 : Word; T : String);
  Var
    X, Y                : Word;
  Begin
    SetFillStyle(1, 7); Bar(X1, Y1, X2, Y2);
    SetColor(15);
    Line(X1, Y1, X2, Y1);
    Line(X1, Y1, X1, Y2);
    SetColor(08);
    Line(X2, Y1, X2, Y2);
    Line(X1, Y2, X2, Y2);
    Y := 0;
    For X:=1 To Length(T) Do Inc(Y, PitchTitulo[Cod(T[X])]);
    TextoTitulo((((X2-X1) Div 2)-(Y Div 2))+X1, (((Y2-Y1) Div 2)-8) +Y1, T, 0, 1);
  End;

Function Cadena(V : LongInt) : String;
  Var
    T                           : String;
  Begin
    Str(V, T);
    Cadena:=T;
  End;

Procedure CargaDatos;
  Var
    Origen             : File;
    Car1, Car2         : Char;
    Jornada, Partido   : Word;

  Begin
    Assign(Origen, 'FUTBOL.DAT'); Reset(Origen, 1);
    For Jornada := 1 To 42 Do
      For Partido := 1 To 11 Do
        Begin
          BlockRead(Origen, Car1, 1); BlockRead(Origen, Car2, 1);
          If Car1=#0 Then Car1:='0'; If Car1=#1 Then Car1:='1';
          If Car1=#2 Then Car1:='2'; If Car1=#3 Then Car1:='3';
          If Car1=#4 Then Car1:='4'; If Car1=#5 Then Car1:='5';
          If Car1=#6 Then Car1:='6'; If Car1=#7 Then Car1:='7';
          If Car1=#8 Then Car1:='8'; If Car1=#9 Then Car1:='9';
          If Car2=#0 Then Car2:='0'; If Car2=#1 Then Car2:='1';
          If Car2=#2 Then Car2:='2'; If Car2=#3 Then Car2:='3';
          If Car2=#4 Then Car2:='4'; If Car2=#5 Then Car2:='5';
          If Car2=#6 Then Car2:='6'; If Car2=#7 Then Car2:='7';
          If Car2=#8 Then Car2:='8'; If Car2=#9 Then Car2:='9';
          Encuentros[Jornada][Partido][1]:=Num(Car1+Car2);
          BlockRead(Origen, Car1, 1);
          If Car1=#0 Then Car1:='0'; If Car1=#1 Then Car1:='1';
          If Car1=#2 Then Car1:='2'; If Car1=#3 Then Car1:='3';
          If Car1=#4 Then Car1:='4'; If Car1=#5 Then Car1:='5';
          If Car1=#6 Then Car1:='6'; If Car1=#7 Then Car1:='7';
          If Car1=#8 Then Car1:='8'; If Car1=#9 Then Car1:='9';
          Resultados[Jornada][Partido][1]:=Num(Car1);
          BlockRead(Origen, Car1, 1); BlockRead(Origen, Car2, 1);
          If Car1=#0 Then Car1:='0'; If Car1=#1 Then Car1:='1';
          If Car1=#2 Then Car1:='2'; If Car1=#3 Then Car1:='3';
          If Car1=#4 Then Car1:='4'; If Car1=#5 Then Car1:='5';
          If Car1=#6 Then Car1:='6'; If Car1=#7 Then Car1:='7';
          If Car1=#8 Then Car1:='8'; If Car1=#9 Then Car1:='9';
          If Car2=#0 Then Car2:='0'; If Car2=#1 Then Car2:='1';
          If Car2=#2 Then Car2:='2'; If Car2=#3 Then Car2:='3';
          If Car2=#4 Then Car2:='4'; If Car2=#5 Then Car2:='5';
          If Car2=#6 Then Car2:='6'; If Car2=#7 Then Car2:='7';
          If Car2=#8 Then Car2:='8'; If Car2=#9 Then Car2:='9';
          Encuentros[Jornada][Partido][2]:=Num(Car1+Car2);
          BlockRead(Origen, Car2, 1);
          If Car2=#0 Then Car2:='0'; If Car2=#1 Then Car2:='1';
          If Car2=#2 Then Car2:='2'; If Car2=#3 Then Car2:='3';
          If Car2=#4 Then Car2:='4'; If Car2=#5 Then Car2:='5';
          If Car2=#6 Then Car2:='6'; If Car2=#7 Then Car2:='7';
          If Car2=#8 Then Car2:='8'; If Car2=#9 Then Car2:='9';
          Resultados[Jornada][Partido][2]:=Num(Car2);
        End;
    Close(Origen);
  End;

Procedure SalvarDatos;
  Var
    Origen             : File;
    Car1, Car2         : Char;
    Cad                : String;
    Jornada, Partido   : Word;

  Begin
    Assign(Origen, 'FUTBOL.DAT'); Rewrite(Origen, 1);
    For Jornada := 1 To 42 Do
      For Partido := 1 To 11 Do
        Begin
          If Encuentros[Jornada][Partido][1] < 10 Then
            Begin
              Car1:=#0;
              BlockWrite(Origen, Car1, 1);
              Car1:=Chr(Encuentros[Jornada][Partido][1]);
              BlockWrite(Origen, Car1, 1);
            End
          Else
            Begin
              Cad:=Numero(Encuentros[Jornada][Partido][1]);
              BlockWrite(Origen, Cad[1], 1);
              BlockWrite(Origen, Cad[2], 1);
            End;
          Car1:=Chr(Resultados[Jornada][Partido][1]);
          BlockWrite(Origen, Car1, 1);
          If Encuentros[Jornada][Partido][2] < 10 Then
            Begin
              Car1:=#0;
              BlockWrite(Origen, Car1, 1);
              Car1:=Chr(Encuentros[Jornada][Partido][2]);
              BlockWrite(Origen, Car1, 1);
            End
          Else
            Begin
              Cad:=Numero(Encuentros[Jornada][Partido][2]);
              BlockWrite(Origen, Cad[1], 1);
              BlockWrite(Origen, Cad[2], 1);
            End;
          Car1:=Chr(Resultados[Jornada][Partido][2]);
          BlockWrite(Origen, Car1, 1);
        End;
    Close(Origen);
  End;

Procedure Salir;
  Begin
    SalvarDatos;
    Apaga; PunteroOff;
    FreeMem_XMS(Icono1);
    FreeMem_XMS(Icono2);
    FreeMem(FontTitulo, 38800); FreeMem(FontGrande, 38800);
    FreeMem(FontNormal, 38800);
    Habilita;
    CloseGraph;
    Halt;
  End;

Procedure Pantalla;
  Var
    Y                   : Word;
  Begin
    PunteroOff;
    If Length(Numero(ActHasta)) = 2 Then
      TextoGrande(250, 53, Numero(ActHasta), 1, 1)
    Else
      TextoGrande(250, 53, '0'+Numero(ActHasta), 1, 1);
    If Length(Numero(Jorn)) = 2 Then
      TextoGrande(250, 67, Numero(Jorn), 1, 1)
    Else
      TextoGrande(250, 67, '0'+Numero(Jorn), 1, 1);
    TextoGrande(30, 90, 'Jornada', 1, 1);
    Boton(150, 90, 220, 110, ' ');
    Boton(300, 90, 370, 110, ' ');
    DibujaIcono(165, 85, Icono2);
    DibujaIcono(315, 85, Icono1);
    SetFillStyle(1, 2); Bar(242, 88, 278, 108);
    If Length(Numero(Jornada)) = 2 Then TextoGrande(245, 90, Numero(Jornada), 1, 1)
    Else TextoGrande(245, 90, '0'+Numero(Jornada), 1, 1);
    For Y:=1 To 11 Do Boton(30, 150+Y*25, 180, 150+Y*25+20, Equipos[Encuentros[Jornada][Y][1]]);
    For Y:=1 To 11 Do Boton(200, 150+Y*25, 350, 150+Y*25+20, Equipos[Encuentros[Jornada][Y][2]]);
    For Y:=1 To 11 Do Boton(370, 150+Y*25, 390, 150+Y*25+20, Numero(Resultados[Jornada][Y][1]));
    For Y:=1 To 11 Do Boton(395, 150+Y*25, 415, 150+Y*25+20, Numero(Resultados[Jornada][Y][2]));
    PunteroOn;
  End;

Procedure CargaIconos;
  Var
    Origen                      : File;
    Linea                       : Array[0..32] Of Array[0..70] Of Byte;
    X, Y                        : Word;
  Begin
    If XMS_Free < 210000 Then
      Begin
        TextMode(3);
        WriteLn('Error 004:2');
        Writeln('  No hay suficiente memoria XMS. Son necesarios 210k.');
        Writeln('  Programa abortado.');
        WriteLn;
        Halt;
      End;
    If NOT XMS_Presente Then
      Begin
        TextMode(3);
        WriteLn('Error 004:3');
        Writeln('  No hay memoria XMS.');
        Writeln('  Programa abortado.');
        WriteLn;
        Halt;
      End;
    GetMem_XMS(Icono1, 70*32);
    {-}
    Assign(Origen, 'ICONOS.VGA'); Reset(Origen, 1); Seek(Origen, 4);
    For Y:=4 To 32 Do
      Begin
        BlockRead(Origen, Linea[Y], 70);
        BlockRead(Origen, Linea, 640-70);
      End;
    RAM_2_XMS(@Linea, Icono1, 70*32);
    {-}
    GetMem_XMS(Icono2, 70*32);
    Assign(Origen, 'ICONOS.VGA'); Reset(Origen, 1); Seek(Origen, 75);
    For Y:=4 To 32 Do
      Begin
        BlockRead(Origen, Linea[Y], 70);
        BlockRead(Origen, Linea, 640-70);
      End;
    RAM_2_XMS(@Linea, Icono2, 70*32);
    {-}
    Close(Origen);
  End;

Procedure Aviso;
  Begin
    Apaga;
    SetFillStyle(1, 2);
    Bar(0, 0, 640, 480);
    TextoGrande(1, 20, 'Aviso', 1, 0);
    TextoGrande(1, 130, 'La baja velocidad de este ordenador puede', 0, 0);
    TextoGrande(1, 150, 'provocar pantallas oscuras y largas', 0, 0);
    TextoGrande(1, 170, 'esperas. Para obtener un rendimiento ', 0, 0);
    TextoGrande(1, 190, 'm¡nimo se recomienda un ordenador con ', 0, 0);
    TextoGrande(1, 210, 'al menos 40 MHz.', 0, 0);
    TextoGrande(1, 230, 'Usar un cach‚ de disco puede incrementar', 0, 0);
    TextoGrande(1, 250, 'bastante la eficiencia de este programa.', 0, 0);
    Boton(220, 420, 420, 450, 'Continuar');
    PunteroOn; Enciende; Ok:=0;
    Repeat
      Marco(220, 420, 420, 450); If Ok<>0 Then Opt:=1;
    Until Opt<>0;
  End;

Begin

  If NOT XMS_Presente Then
    Begin
      TextMode(3);
      WriteLn('Error 004:4');
      Writeln('  No hay memoria XMS.');
      Writeln('  Programa abortado.');
      WriteLn;
      Halt;
    End;
  MemXMSTotal := XMS_Free; If MemXMSTotal=0 Then MemXMSTotal:=1;
  FillChar(PitchTitulo, SizeOf(PitchTitulo), 10);
  PitchTitulo[04]:=09; PitchTitulo[05]:=07; PitchTitulo[08]:=06; PitchTitulo[09]:=06;
  PitchTitulo[11]:=06; PitchTitulo[12]:=14; PitchTitulo[15]:=09; PitchTitulo[18]:=07;
  PitchTitulo[20]:=06; PitchTitulo[23]:=13; PitchTitulo[24]:=09; PitchTitulo[25]:=09;
  PitchTitulo[27]:=12; PitchTitulo[29]:=12; PitchTitulo[30]:=12; PitchTitulo[31]:=10;
  PitchTitulo[32]:=10; PitchTitulo[33]:=12; PitchTitulo[34]:=12; PitchTitulo[35]:=05;
  PitchTitulo[36]:=07; PitchTitulo[37]:=12; PitchTitulo[39]:=14; PitchTitulo[40]:=12;
  PitchTitulo[41]:=12; PitchTitulo[42]:=13; PitchTitulo[44]:=14; PitchTitulo[48]:=12;
  PitchTitulo[50]:=15; PitchTitulo[51]:=13; PitchTitulo[52]:=12; PitchTitulo[53]:=12;
  PitchTitulo[54]:=08; PitchTitulo[55]:=10; PitchTitulo[56]:=10; PitchTitulo[57]:=10;
  PitchTitulo[58]:=10; PitchTitulo[59]:=10; PitchTitulo[60]:=10; PitchTitulo[61]:=10;
  PitchTitulo[62]:=10; PitchTitulo[63]:=10; PitchTitulo[64]:=08; PitchTitulo[65]:=08;
  PitchTitulo[68]:=06; PitchTitulo[69]:=06; PitchTitulo[70]:=06; PitchTitulo[71]:=06;
  PitchTitulo[72]:=06; PitchTitulo[73]:=08; PitchTitulo[74]:=12; PitchTitulo[75]:=10;
  PitchTitulo[78]:=07; PitchTitulo[81]:=13; PitchTitulo[82]:=08; PitchTitulo[83]:=06;
  PitchTitulo[84]:=06; PitchTitulo[85]:=05; PitchTitulo[86]:=05; PitchTitulo[87]:=09;
  PitchTitulo[88]:=09; PitchTitulo[89]:=06; PitchTitulo[90]:=13; PitchTitulo[91]:=15;
  PitchTitulo[92]:=13; PitchTitulo[93]:=08; PitchTitulo[94]:=07; PitchTitulo[96]:=08;
  FillChar(PitchNormal, SizeOf(PitchNormal), 9);
  PitchNormal[00]:=07; PitchNormal[02]:=07; PitchNormal[04]:=07; PitchNormal[05]:=05;
  PitchNormal[06]:=07; PitchNormal[08]:=04; PitchNormal[09]:=04; PitchNormal[11]:=04;
  PitchNormal[12]:=12; PitchNormal[15]:=08; PitchNormal[18]:=06; PitchNormal[19]:=07;
  PitchNormal[20]:=05; PitchNormal[23]:=12; PitchNormal[24]:=08; PitchNormal[25]:=08;
  PitchNormal[26]:=06; PitchNormal[27]:=11; PitchNormal[28]:=09; PitchNormal[29]:=11;
  PitchNormal[30]:=10; PitchNormal[31]:=10; PitchNormal[33]:=12; PitchNormal[34]:=11;
  PitchNormal[35]:=04; PitchNormal[36]:=08; PitchNormal[39]:=12; PitchNormal[40]:=11;
  PitchNormal[41]:=11; PitchNormal[42]:=12; PitchNormal[43]:=10; PitchNormal[44]:=12;
  PitchNormal[45]:=11; PitchNormal[46]:=11; PitchNormal[47]:=11; PitchNormal[48]:=12;
  PitchNormal[49]:=12; PitchNormal[50]:=14; PitchNormal[51]:=11; PitchNormal[52]:=11;
  PitchNormal[52]:=11; PitchNormal[53]:=10; PitchNormal[54]:=07; PitchNormal[60]:=08;
  PitchNormal[68]:=04; PitchNormal[69]:=04; PitchNormal[70]:=04; PitchNormal[71]:=04;
  PitchNormal[72]:=06; PitchNormal[74]:=12; PitchNormal[78]:=05; PitchNormal[79]:=08;
  PitchNormal[80]:=07; PitchNormal[81]:=08; PitchNormal[83]:=06; PitchNormal[84]:=06;
  PitchNormal[85]:=05; PitchNormal[86]:=05; PitchNormal[88]:=08; PitchNormal[89]:=07;
  PitchNormal[90]:=08; PitchNormal[91]:=12; PitchNormal[93]:=06;
  FillChar(PitchGrande, SizeOf(PitchGrande), 15);
  PitchGrande[01]:=14; PitchGrande[04]:=13; PitchGrande[05]:=14; PitchGrande[08]:=07;
  PitchGrande[09]:=12; PitchGrande[11]:=14; PitchGrande[12]:=15; PitchGrande[16]:=14;
  PitchGrande[20]:=13; PitchGrande[23]:=17; PitchGrande[25]:=13; PitchGrande[26]:=13;
  PitchGrande[32]:=14; PitchGrande[33]:=17; PitchGrande[34]:=16;
  PitchGrande[35]:=07; PitchGrande[36]:=13; PitchGrande[39]:=17; PitchGrande[40]:=16;
  PitchGrande[41]:=16; PitchGrande[42]:=16; PitchGrande[44]:=16; PitchGrande[46]:=19;
  PitchGrande[47]:=13; PitchGrande[48]:=17; PitchGrande[50]:=19; PitchGrande[51]:=16;
  PitchGrande[52]:=16; PitchGrande[54]:=14; PitchGrande[55]:=12; PitchGrande[57]:=14;
  PitchGrande[59]:=16; PitchGrande[63]:=17; PitchGrande[64]:=12; PitchGrande[65]:=08;
  PitchGrande[68]:=07; PitchGrande[69]:=07; PitchGrande[70]:=07; PitchGrande[71]:=07;
  PitchGrande[72]:=07; PitchGrande[74]:=17; PitchGrande[78]:=06; PitchGrande[80]:=13;
  PitchGrande[82]:=12; PitchGrande[83]:=10; PitchGrande[84]:=08; PitchGrande[85]:=08;
  PitchGrande[86]:=08; PitchGrande[87]:=12; PitchGrande[89]:=06; PitchGrande[90]:=16;
  PitchGrande[91]:=17; PitchGrande[92]:=16;
  TextMode(3); ClrScr; TextColor(7);
  WriteLn('Gestor de Emparejamientos. Copyright, (c), Jaime G¢mez Obreg¢n.');
  WriteLn('  Memoria convencional    : ', Numero(MaxAvail), ' bytes. '); Recursos; GotoXY(1, 4);
  GotoXY(1, 14); WriteLn('Utilizacion de los recursos del sistema:');
  If MaxAvail < 160000 Then
    Begin
      TextMode(3);
      WriteLn('Error 004:1.');
      Writeln('  No hay memoria suficiente. Son necesarios 160k libres.');
      Writeln('  Programa abortado.');
      WriteLn;
      Halt;
    End;
  IniTemporizacion;
  GetMem(FontTitulo, 38800); FillChar(Mem[Seg(FontTitulo^):Ofs(FontTitulo^)], 38800, 0);
  GetMem(FontGrande, 38800); FillChar(Mem[Seg(FontGrande^):Ofs(FontGrande^)], 38800, 0);
  GetMem(FontNormal, 38800); FillChar(Mem[Seg(FontNormal^):Ofs(FontNormal^)], 38800, 0);
  GotoXY(1, 3);
  WriteLn('  Memoria extendida (XMS) : ', Numero(XMS_Free), ' bytes. ');
  WriteLn('  CargaFont;              : Cargando juegos de caracteres.');
  CargarLetrasTitulo; CargarLetrasGrande; CargarLetrasNormal;
  Recursos;
  GotoXY(1, 2);
  WriteLn('  Memoria convencional    : ', Numero(MaxAvail), ' bytes.    ');
  GotoXY(1, 4);
  WriteLn('  CargaDatos;             : Cargando datos de la Liga.       ');
  Jorn:=42; CargaDatos;
  GotoXY(1, 4);
  WriteLn('  CargaIconos;            : Cargando iconos.                 ');
  CargaIconos;
  Recursos;
  GotoXY(1, 8);
  WriteLn('Pulse cualquier tecla para continuar.');
  FinTemporizacion;
  GotoXY(1, 5); Write('  Tiempo                  : ', LapsoTiempo, ' segundos.');
  GotoXY(1, 6); Write('  Velocidad               : ');

  Case Num(Numero(Velocidad)) Of
    00..35 : Begin
               WriteLn('Alta.');
             End;
    36..55 : Begin
               WriteLn('Media.');
             End;
    56..75 : Begin
               WriteLn('Baja.');
             End;
   76..999 : Begin
               WriteLn('Baj¡sima.');
             End;
  End;
  While KeyPressed Do If ReadKey=#0 Then ; Repeat Until KeyPressed;
  Apaga;
  Inhabilita;
  InicializaGraficos; PonColor(2, 10, 20, 30); PonColor(1, 50, 60, 60);
  Case Num(Numero(Velocidad)) Of
   56..999 : Begin
               ResetRaton;
               Aviso; PunteroOff;
             End;
  End;

  {
  ActHasta:=0; Ya := FALSE;
  For Jornada:=1 To 42 Do
    For Y:=1 To 11 Do
      For Opt:=1 To 2 Do
        Begin
          If NOT Ya Then
            Begin
              If Encuentros[Jornada][Y][1]=0 Then
                Begin
                  Ya:=TRUE;
                  ActHasta:=Jornada-1;
                End;
            End;
        End;
  If NOT Ya Then ActHasta:=42;
  }
  Jornada:=1;

  ActHasta:=0;
  For Ok:=1 To 42 Do
    For Y:=1 To 11 Do
      For Opt:=1 To 2 Do
        Begin
          If NOT Ya Then
            Begin
              If Encuentros[Ok][Y][1]=0 Then
                Begin
                  Ya:=TRUE;
                  ActHasta:=Ok-1;
                End;
            End;
        End;
  If NOT Ya Then ActHasta:=42;

  Jorn:=0; YA := FALSE;
  For Ok:=1 To 42 Do
    Begin
      If NOT Ya Then
      If (Resultados[Ok][1][1]=0) And (Resultados[Ok][1][2]=0) And
         (Resultados[Ok][2][1]=0) And (Resultados[Ok][2][2]=0) And
         (Resultados[Ok][3][1]=0) And (Resultados[Ok][3][2]=0) And
         (Resultados[Ok][4][1]=0) And (Resultados[Ok][4][2]=0) And
         (Resultados[Ok][5][1]=0) And (Resultados[Ok][5][2]=0) And
         (Resultados[Ok][6][1]=0) And (Resultados[Ok][6][2]=0) And
         (Resultados[Ok][7][1]=0) And (Resultados[Ok][7][2]=0) And
         (Resultados[Ok][8][1]=0) And (Resultados[Ok][8][2]=0) And
         (Resultados[Ok][9][1]=0) And (Resultados[Ok][9][2]=0) And
         (Resultados[Ok][10][1]=0) And (Resultados[Ok][10][2]=0) And
         (Resultados[Ok][11][1]=0) And (Resultados [Ok][11][2]=0) Then
           Begin Ya:=TRUE; Jorn:=Ok-1; End;
    End;
  If NOT Ya Then Jorn:=42;

  Apaga;
  SetFillStyle(1, 2); Bar(0, 0, 639, 479);
  TextoGrande(10, 12, 'Emparejamientos', 1, 0);
  TextoNormal(10, 28, 'Copyright, (c), 1996, Jaime G¢mez Obreg¢n', 1, 0);
  Boton(500, 440, 630, 470, 'Salir');
  SetColor(0); Line(140, 10, 640, 10); Line(0, 50, 500, 50);
  TextoNormal(30, 53, 'Encuentros hasta la Jornada', 1, 1);
  TextoNormal(30, 67, 'Resultados hasta la Jornada', 1, 1);
  For Y:=0 To 9 Do
    Begin
      If Odd(Y) Then
        Begin
          SetFillStyle(1, 0);
          Bar(30+Y*39-5, 125-5, 60+Y*39+4, 150+4);
          SetColor(2);
          Rectangle(30+Y*39-3, 125-3, 60+Y*39+2, 150+2);
        End;
    End;

  For Y:=1 To 22 Do Boton(440, 45+Y*17, 630, 58+Y*17, Equipos[Y]);
  For Y:=0 To 9 Do Boton(30+Y*39, 125, 60+Y*39, 150, Numero(Y));
  Pantalla; ResetRaton;PunteroOn; Enciende;

  Equipo := FALSE; Resultado := FALSE;

  1:

  Opt := 0;
  Repeat
    Marco(500, 440, 630, 470); If Ok <> 0 Then Opt:=1;
    RangoColumna(0, 640);
    RangoFila(0, 480);
    If Equipo Then
      Begin
        RangoFila(50, 430);
        RangoColumna(430, 640);
      End;
    If Resultado Then
      Begin
        RangoFila(115, 160);
        RangoColumna(10, 425);
      End;

    If (NOT Equipo) And (NOT Resultado) Then
      Begin
        Marco(150, 90, 220, 110); If Ok <> 0 Then Opt:=2;
        Marco(300, 90, 370, 110); If Ok <> 0 Then Opt:=3;
      End;
    If (NOT Equipo) And (NOT Resultado) Then
      For Y:=1 To 11 Do
        Begin
          Marco(30, 150+Y*25, 180, 150+Y*25+20); If Ok <> 0 Then
            Begin
              Opt:=Y+3; Equipo := TRUE; Resultado := FALSE;
            End;
          Marco(200, 150+Y*25, 350, 150+Y*25+20); If Ok <> 0 Then
            Begin
              Opt:=Y+14; Equipo := TRUE; Resultado := FALSE;
            End;
          Marco(370, 150+Y*25, 390, 150+Y*25+20);
          If Ok <> 0 Then
            Begin
              Opt:=Y+25; Equipo := FALSE; Resultado := TRUE;
            End;
          Marco(395, 150+Y*25, 415, 150+Y*25+20);
          If Ok <> 0 Then
            Begin
              Opt:=Y+36; Equipo := FALSE; Resultado := TRUE;
            End;
        End;
    If Equipo Then
      For Y:=1 To 22 Do
        Begin
          Marco(440, 45+Y*17, 630, 58+Y*17); If Ok <> 0 Then Opt:=Y+47;
        End;
    If Resultado Then
      For Y:=0 To 9 Do
        Begin
          Marco(30+Y*39, 125, 60+Y*39, 150); If Ok <> 0 Then Opt:=Y+70;
        End;
  Until Opt <> 0;

  Case Opt Of
    1 : Begin
          Salir;
        End;
    2 : Begin { < }
          If Jornada > 1 Then
            Begin
              Dec(Jornada);
              Pantalla;
            End;
          PunteroOff;
          Boton(150, 90, 220, 110, '<');
          DibujaIcono(165, 85, Icono2);
          PunteroOn;
          Goto 1;
        End;
    3 : Begin { > }
          If Jornada < 42 Then
            Begin
              Inc(Jornada);
              Pantalla;
            End;
          PunteroOff;
          Boton(300, 90, 370, 110, '>');
          DibujaIcono(315, 85, Icono1);
          PunteroOn;
          Goto 1;
        End;
4..25 : Begin { Equipo }
          Y:=1;
          Opt:=((((Opt-3)*2)-1) Div 2)+1;
          If Opt > 11 Then Begin Dec(Opt, 11); Y:=2; End;
          Partido := Opt;
          Parte := Y;
          Goto 1;
        End;
26..47: Begin { Resultado }
          Y:=1;
          Opt:=((((Opt-25)*2)-1) Div 2)+1;
          If Opt > 11 Then Begin Dec(Opt, 11); Y:=2; End;
          Partido := Opt;
          Parte := Y;
          Goto 1;
        End;
48..69: Begin { Uno de los 22 equipos }
          Opt:=Opt-47;
          Encuentros[Jornada][Partido][Parte]:=Opt;
          If Jornada >= 22 Then
            Begin
              If Parte = 1 Then Encuentros[Jornada-21][Partido][2]:=Opt;
              If Parte = 2 Then Encuentros[Jornada-21][Partido][1]:=Opt;
            End;
          If Jornada <= 21 Then
            Begin
              If Parte = 1 Then Encuentros[Jornada+21][Partido][2]:=Opt;
              If Parte = 2 Then Encuentros[Jornada+21][Partido][1]:=Opt;
            End;
          Equipo := FALSE; Resultado := FALSE;
          PunteroOff;
          Boton(440, 45+Opt*17, 630, 58+Opt*17, Equipos[Opt]);
          If Parte = 1 Then
            Boton(30, 150+Partido*25, 180, 150+Partido*25+20, Equipos[Encuentros[Jornada][Partido][Parte]])
          Else
            Boton(200, 150+Partido*25, 350, 150+Partido*25+20, Equipos[Encuentros[Jornada][Partido][2]]);
          PunteroOn;
          Goto 1;
        End;
70..79: Begin { Uno de los 10 resultados }
          Opt := Opt - 70;
          Resultados[Jornada][Partido][Parte]:=Opt;
          Equipo := FALSE; Resultado := FALSE;
          PunteroOff;
          Boton(30+Opt*39, 125, 60+Opt*39, 150, Numero(Opt));
          If Parte = 1 Then
            Boton(370, 150+Partido*25, 390, 150+Partido*25+20, Numero(Resultados[Jornada][Partido][1]));
          If Parte = 2 Then
            Boton(395, 150+Partido*25, 415, 150+Partido*25+20, Numero(Resultados[Jornada][Partido][2]));
          PunteroOn;
          Goto 1;
        End;
  End;
  Habilita;
  Salir;

End.
