Unit Graf;

Interface

Uses
  Crt, Graph, Raton, Memory;

Var
  PRaton                         : Pointer;
  PSize                          : Word;
  PosX, PosY, X3a, Y3a, X3b, Y3b : Word;
  I3a, I3B                       : Boolean;

Const
  DimX                          = 14;
  DimY                          = 27;

Var
  RatX, RatY                    : Word;

Type
  TTiempoString                 = String[20];

Var
  Puntero                       : Boolean;
  Icono1                        : XMSHandle;
  Icono2                        : XMSHandle;
  Icono3                        : XMSHandle;
  Paleta                        : Array[0..255] Of Array[1..3] Of Byte;
  ContadorPulsos                : LongInt Absolute $0040:$006C;
  Tinicio, Ttiempo              : LongInt;
  FadesDelay, Y                 : Byte;
  Velocidad                     : Word;
  OldKeyVec                     : Pointer;
  FontTitulo                    : Pointer;
  FontGrande                    : Pointer;
  FontEnanas                    : Pointer;
  FontNormal                    : Pointer;
  PitchGrande                   : Array[0..97] Of Byte;
  PitchTitulo                   : Array[0..97] Of Byte;
  PitchEnanas                   : Array[0..97] Of Byte;
  PitchNormal                   : Array[0..97] Of Byte;

Procedure CargarLetrasTitulo;
Procedure DevoradoraTeclas;
Procedure IniTemporizacion;
Function Numero(Num : LongInt) : String;
Procedure FinTemporizacion;
Function LapsoTiempo : TTiempoString;
Procedure CogeColor(C : Byte; Var R, G, B :  Byte);
Procedure Cero;
Procedure PonColor(C, R, G, B : Byte);
Procedure Apaga;
Procedure Enciende;
Procedure Pulsado(X1, Y1, X2, Y2 : Word);
Procedure MouseVel(X : Word);
Function GetCPU: Byte;
Procedure TextoTitulo(X, Y : Word; T : String; C : Byte; A : Byte);
Function Cod(Car : Char) : Byte;
Procedure TextoEnanas(X, Y : Integer; T : String; C : Byte; A : Byte);
Procedure TextoNormal(X, Y : Word; T : String; C : Byte; A : Byte);
Procedure TextoGrande(X, Y : Word; T : String; C : Byte; A : Byte);
Procedure CargarLetrasGrande;
Procedure CargarLetrasNormal;
Procedure CargarLetrasEnanas;
Procedure Error(Err : Byte);
Procedure DibujaIcono(A, B : Word; Nombre : XMSHandle);
Procedure CargaImagen;
Procedure LeerRaton(VAR X, Y : Word; VAR Izquierda, Centro, Derecha : Boolean);
Procedure PunteroOff;
Procedure PunteroOn;

Implementation

Procedure PunteroOff;
  Begin
    if puntero=TRUE then
    PutImage(X3a, Y3a, PRaton^, NORMALPut);
    Puntero:=FALSE;
  End;

Procedure CargarLetrasEnanas;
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
        Error(2);
      End;
    For Z:=0 To 96 Do
      Begin
        If (Z >= 0) And (Z <= 25) Then
        Seek(Fichero, 640*299+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))));
        If (Z >= 25) And (Z <= 51) Then
        Seek(Fichero, 640*299+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))+20*7));
        If (Z >= 50) And (Z <= 75) Then
        Seek(Fichero, 640*299+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))+20*14));
        If (Z >= 75) And (Z <= 96) Then
        Seek(Fichero, 640*299+(34+(640*16)+(Z*20)+((Z Div 25)*(640*19))+20*21));
        For Y:=0 To 19 Do
          Begin
            BlockRead(Fichero, Linea, 20);
            For X:=0 To 19 Do
              If Linea[X]=0 Then
                Mem[Seg(FontEnanas^):Ofs(FontEnanas^)+((Z*400)+X+(Y*20))]:=15;
            {
            Seek(Fichero, FilePos(Fichero)+620);
            }
            BlockRead(Fichero, nada, 620);
          End;
      End;
    Close(Fichero);
  End;

Procedure PunteroOn;
  Begin
    If Puntero=FALSE Then
      begin
        GetImage(RatX, RatY, RatX+DimX, RatY+DimY, PRaton^);
        DibujaIcono(RatX-2, RatY-2, Icono3);
      end;
    puntero:=TRUE;
  End;

Procedure LeerRaton(VAR X, Y : Word; VAR Izquierda, Centro, Derecha : Boolean);
  Begin
    Raton.LeerRaton2(X, Y, Izquierda, Centro, Derecha);
    X:=X Div 2; Y:=Y Div 2;
    X3b:=X; Y3b:=Y; i3b:=izquierda;
    RatX:=X; RatY:=Y;
    If (X3b=X3a) and (Y3b=Y3a) and (i3b=i3a) Then Exit;
    PutImage(X3a, Y3a, PRaton^, NORMALPut);
    GetImage(X, Y, X+DimX, Y+DimY, PRaton^);
    DibujaIcono(X-2, Y-2, Icono3);
    X3a:=X; Y3a:=Y; i3a:=izquierda;
  End;

Procedure CargaImagen;
  Var
    Origen              : File;
    X, Y                : Word;
    C, R, G, B          : Byte;
    F                   : Array[0..639] Of Byte;
    Izq, Cen, Der       : Boolean;
    Paleta              : Array[0..768] Of Byte;
  Begin
    Apaga;
    SetFillStyle(1, 15); Bar(0, 0, 639, 479);
    IniTemporizacion;
    {$I-}
    Assign(Origen, 'INTRO.VGA'); Reset(Origen, 640);
    {$I+}
    If IOResult<>0 Then Error(15);
    For Y:=0 To 479 Do
      Begin
        BlockRead(Origen, F, 1);
        For X:=0 To 639 Do
          If F[X]<>15 Then PutPixel(X, Y, F[X]);
      End;
    Close(Origen);
    Assign(Origen, 'INTRO.VGA'); Reset(Origen, 1); Seek(Origen, 640*480+4);
    BlockRead(Origen, Paleta, 768);
    Y:=0;
    For X:=0 To 255 Do
      Begin
        PonColor(X, Paleta[Y], Paleta[Y+1], Paleta[Y+2]); Inc(Y, 3);
      End;
    Close(Origen);
    FinTemporizacion;
    TextoEnanas(5, 1, LapsoTiempo+' s.', 0, 1);
    TextoEnanas(35, 455, 'Haga "click" con el rat¢n para comenzar.', 0, 1);
    ResetRaton; PunteroOn;
    Repeat
      LeerRaton(X, Y, Izq, Cen, Der);
    Until Izq;
    PunteroOff;
    SetFillStyle(1, 0); Bar(0, 0, 639, 479);
  End;

Procedure DibujaIcono(A, B : Word; Nombre : XMSHandle);
  Var
    Linea                       : Array[0..32] Of Array[0..70] Of Byte;
    X, Y                        : Word;
  Begin
    XMS_2_RAM(@Linea, Nombre, 70*32);
    For Y:=2 To 29 Do
      Begin
        For X:=2 To 66 Do
          Begin
            If Linea[Y][X] <> 255 Then
              PutPixel(A+X, B+Y, Linea[Y][X]);
          End;
      End;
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

Procedure Error(Err : Byte);
  Procedure Center(Y : Byte; T : String);
    Begin
      GotoXY(40-(Length(T) Div 2), Y); Write(T);
    End;
  Var
    Solucion1, Solucion2, Motivo1, Motivo2              : String;
    A, B                                                : LongInt;
  Begin
    A := MaxAvail;
    B := XMS_Free;
    TextMode(3);
    TextBackground(7);
    TextColor(1);
    Center(2, ' ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ ');
    Center(3, ' ³                                ³ ');
    Center(4, ' ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ');
    TextColor(4);
    Center(3, 'Error irrecuperable');
    TextColor(1);
    Center(6,  ' ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ ');
    For Y:=7 To 15 Do
      Center(Y,  ' ³                                                            ³ ');
    Center(16, ' ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ');
    TextColor(0);
    GotoXY(12, 8); Write('C¢digo de Error : ');
    GotoXY(12, 10); Write('Motivo          :');
    GotoXY(12, 13); Write('Soluci¢n        : ');
    TextColor(1);
    GotoXY(30, 8); Write(128+Err,'.');
    Solucion1:=''; Solucion2:=''; Motivo1:=''; Motivo2:='';
    Case Err Of
      0 : Begin
            Motivo1   := 'No se ha detectado un rat¢n.';
            Motivo2   := '';
            Solucion1 := 'Asegurese de tener el driver cargado';
            Solucion2 := 'en memoria.';
          End;
      1 : Begin
            Motivo1   := 'No se puede inicializar el modo';
            Motivo2   := 'gr fico.';
            Solucion1 := 'Libere mas memoria o ejecute este';
            Solucion2 := 'programa en un adaptador VGA.';
          End;
2, 3, 4, 17: Begin
            Motivo1   := 'No se puede abrir el fichero ';
            Motivo2   := '"LETRAS.VGA".';
            Solucion1 := 'Aseg£rese de que este fichero esta en';
            Solucion2 := 'el directorio actual.';
          End;
       5: Begin
            Motivo1   := 'Longitud del fichero de datos erronea.';
            Motivo2   := 'Alguien pudo alterar su contenido.';
            Solucion1 := 'H gase con una copia nueva del programa.';
            Solucion2 := '';
          End;
       6: Begin
            Motivo1   := 'No hay suficiente memoria XMS.';
            Motivo2   := 'Son necesarios 210k.';
            Solucion1 := 'Libere memoria XMS arrancando sin los';
            Solucion2 := 'ficheros AUTOEXEC.BAT y CONFIG.SYS';
          End;
       7: Begin
            Motivo1   := 'No existe memoria XMS.';
            Motivo2   := '';
            Solucion1 := '';
            Solucion2 := '';
          End;
       8: Begin
            Motivo1   := 'No hay suficiente espacio libre en';
            Motivo2   := 'el disco duro. Son necesarios 2 Mb.';
            Solucion1 := 'Libere mas espacio en su disco duro.';
            Solucion2 := '';
          End;
       9: Begin
            Motivo1   := 'El programa no se puede ejecutar';
            Motivo2   := 'desde un disco flexible.';
            Solucion1 := 'Copielo al disco duro.';
            Solucion2 := '';
          End;
      10: Begin
            Motivo1   := 'No se puede crear el fichero de';
            Motivo2   := 'configuraci¢n.';
            Solucion1 := 'As‚gurese de tener espacio libre.';
            Solucion2 := '';
          End;
      11: Begin
            Motivo1   := 'No se puede abrir el fichero de confi-';
            Motivo2   := 'guraci¢n.';
            Solucion1 := 'Asegurese de que se encuentra en el di-';
            Solucion2 := 'rectorio actual.';
          End;
      12: Begin
            Motivo1   := 'Longitud del fichero de configuracion';
            Motivo2   := 'erronea.';
            Solucion1 := 'H gase con una copia nueva del ';
            Solucion2 := 'programa.';
          End;
      13: Begin
            Motivo1   := 'No hay memoria XMS.';
            Motivo2   := '';
            Solucion1 := 'Libere memoria XMS arrancando sin los';
            Solucion2 := 'ficheros AUTOEXEC.BAT y CONFIG.SYS';
          End;
      14: Begin
            Motivo1   := 'No hay memoria RAM suficiente.';
            Motivo2   := 'Son necesarios 150Kb.';
            Solucion1 := 'Elimine programas residentes de la ';
            Solucion2 := 'memoria.';
          End;
      15: Begin
            Motivo1   := 'No se puede abrir el fichero';
            Motivo2   := '"INTRO.VGA".';
            Solucion1 := 'Aseg£rese de que se encuentra en el';
            Solucion2 := 'directorio actual.';
          End;
     16 : Begin
            Motivo1   := 'No se puede inicializar el modo';
            Motivo2   := 'gr fico.';
            Solucion1 := 'Asegurese de que existe el fichero';
            Solucion2 := 'FUTBOL.FXD en el directorio actual.';
          End;
     {17 ya ocupado}
     18 : Begin
          End;
    End;
    GotoXY(30, 10); Write(Motivo1);
    GotoXY(30, 11); Write(Motivo2);
    GotoXY(30, 13); Write(Solucion1);
    GotoXY(30, 14); Write(Solucion2);
    TextBackground(0); TextColor(7);
    GotoXY(1, 18);
    WriteLn('RAM libre -> ', numero(A)+' bytes. XMS Libre -> ', Numero(B)+' bytes.');
    WriteLn;
    WriteLn('Presione cualquier tecla para regresar al Sistema Operativo.');
    While KeyPressed Do If ReadKey=#0 Then ;
    Repeat Until KeyPressed;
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
        Error(3);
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
      Error(17);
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
        Error(4);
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

Procedure TextoEnanas(X, Y : Integer; T : String; C : Byte; A : Byte);
  Var
    Codigos                      : Array[0..254] Of Byte;
    V, U, Z, W, Delay, R, J1, J2 : Word;
  Begin
    For Z:=0 To Length(T)-1 Do Codigos[Z]:=Cod(T[Z+1]);
    If A = 0 Then
      Begin
        R:=0;
        For Z:=0 To Length(T) Do R:=R+PitchEnanas[Cod(T[Z+1])];
        X := 320; R:=R Div 2; Dec(X, R);
      End;
    If A = 1 Then
      Begin
        Dec(X, 8); Delay := 0;
        For W:=0 To Length(T)-1 Do
          Begin
            Z := Codigos[W];
            For U:=0 To 19 Do
              For V:=0 To PitchEnanas[Codigos[W]] Do
                If Mem[Seg(FontEnanas^):Ofs(FontEnanas^)+((Z*400)+V+(U*20))]<>0 Then
                  PutPixel(V+X+(PitchEnanas[Codigos[W-1]])+Delay, U+Y, C);
            Inc(Delay, PitchEnanas[Codigos[W-1]]);
          End;
        End;
    If A = 2 Then
      Begin
        Delay:=X; X:=Y; Y:=Delay;
        Dec(X, 7); Delay := 0;
        J1:=0;
        For W:=0 To Length(T)-2 Do
          Begin
            Inc(J1, PitchEnanas[Codigos[W]]);
          End;
        Dec(X, J1-40);
        For W:=Length(T)-1 DownTo 0 Do
          Begin
            Z := Codigos[W];
            For U:=0 To 19 Do
              For V:=0 To PitchEnanas[Codigos[W]] Do
                If Mem[Seg(FontEnanas^):Ofs(FontEnanas^)+((Z*400)+V+(U*20))]<>0 Then
                  PutPixel(U+Y, 20-V+X+(20)+Delay, C);
            Inc(Delay, PitchEnanas[Codigos[W-1]]);
          End;
        End;
  End;

Function Cod(Car : Char) : Byte;
  Begin
    Case Car Of
      'a'..'n' : Cod:=Ord(Car)-97;
      '¤': Cod:=14;
      'o'..'z' : Cod:=Ord(Car)-96;
      'A'..'N' : Cod:=Ord(Car)-65+27;
      '¥': Cod:=41+27;
      'O'..'Z' : Cod:=Ord(Car)-65+27+1;
      '0'..'9' : Cod:=Ord(Car)-48+54;
      '§' : Cod:=64;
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
    V, U, Z, W, Delay, R, J1, J2: Word;
  Begin
    For Z:=0 To Length(T) Do Codigos[Z]:=Cod(T[Z+1]);
    If A = 0 Then
      Begin
        R:=0;
        For Z:=0 To Length(T) Do R:=R+PitchTitulo[Cod(T[Z+1])];
        X := 320; R:=R Div 2; Dec(X, R);
      End;
    If A = 1 Then
      Begin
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
    If A = 2 Then
      Begin
        Delay:=X; X:=Y; Y:=Delay;
        Dec(X, 7); Delay := 0;
        J1:=0;
        For W:=0 To Length(T)-2 Do
          Begin
            Inc(J1, PitchTitulo[Codigos[W]]);
          End;
        Dec(X, J1-40);
        For W:=Length(T)-1 DownTo 0 Do
          Begin
            Z := Codigos[W];
            For U:=0 To 19 Do
              For V:=0 To PitchTitulo[Codigos[W]] Do
                If Mem[Seg(FontTitulo^):Ofs(FontTitulo^)+((Z*400)+V+(U*20))]<>0 Then
                  PutPixel(U+Y, 20-V+X+(20)+Delay, C);
            Inc(Delay, PitchTitulo[Codigos[W-1]]);
          End;
        End;
  End;

Function GetCPU: Byte; Assembler;
  Const
    Processor           : Byte = $FF;
  Asm
    mov  al, processor
    cmp  al, 0FFh
    jne  @get_out
    pushf
    xor  bx,bx
    push bx
    popf
    pushf
    pop  bx
    and  bx,0F000h
    cmp  bx,0F000h
    je   @no286
    mov  bx,07000h
    push bx
    popf
    pushf
    pop  bx
    and  bx,07000h
    jne  @test486
    mov  dl,6
    jmp  @end
@test486:
    mov  dl,7
    xor  si,si
    mov  ax,cs
{$IFDEF DPMI}
    add  ax,SelectorInc
{$ENDIF}
    mov  es,ax
    mov  byte ptr es:[@queue486+11], 46h     { 46h == "INC SI" }
@queue486:
    nop; nop; nop; nop; nop; nop; nop; nop; nop; nop; nop; nop
    or   si,si
    jnz  @end
    inc  dl
    db   66h ; pushf      { pushfd }
    db   66h ; pushf      { pushfd }
    db   66h ; pop  ax    { pop eax }
    db   66h ; mov  cx,ax { mov ecx,eax }
    db   66h,35h
    db   00h,00h,20h,00h  { xor eax,(1 shl 21) (Pentium ID flag) }
    db   66h ; push ax    { push eax }
    db   66h ; popf       { popfd }
    db   66h ; pushf      { pushfd }
    db   66h ; pop  ax    { pop eax }
    db   66h,25h
    db   00h,00h,20h,00h  { and eax,(1 shl 21) }
    db   66h,81h,0E1h
    db   00h,00h,20h,00h  { and ecx,(1 shl 21) }
    db   66h ; cmp ax,cx  { cmp eax,ecx }
    je   @is486
    inc  dl
@is486:
    db   66h ; popf       { popfd }
    jmp  @end
@no286:
    mov  dl,5
    mov  al,0FFh
    mov  cl,21h
    shr  al,cl
    jnz  @testdatabus
    mov  dl,2
    sti
    xor  si,si
    mov  cx,0FFFFh
{$IFDEF DPMI}
    push es
    push ds
    pop  es
{$ENDIF}
    rep  seges lodsb      { == rep lods byte ptr es:[si] }
{$IFDEF DPMI}
    pop  es
{$ENDIF}
    or   cx,cx
    jz   @testdatabus
    mov  dl,1
@testdatabus:
    push cs
{$IFDEF DPMI}
    pop  ax
    add  ax,SelectorInc
    mov  es,ax
{$ELSE}
    pop  es
{$ENDIF}
    xor  bx,bx
    std
    mov  al,90h
    mov  cx,3
    call @ip2di
    cli
    rep  stosb
    cld
    nop; nop; nop
    inc  bx
    nop
    sti
    or   bx,bx
    jz   @end      { v20 or 8086 or 80186 }
    cmp  dl,1
    je   @its8088
    cmp  dl,2
    je   @itsV30
    cmp  dl,5
    jne  @end
    mov  dl,4
    jmp  @end
@its8088:
    xor  dl,dl
    jmp  @end
@itsV30:
    mov  dl,3
    jmp  @end
@ip2di:
    pop  di
    push di
    add  di,9
    retn
@end:
    popf
    mov  al,dl
    mov  processor,al
@get_out:
  End;

Procedure MouseVel(X : Word);
  Begin
    X:=X*2;
    Inc(X, 15);
    Asm
      mov ax,1ah;
      mov bx,x;
      mov cx,X;
      xor dx,dx;
      int 33h
    End;
  End;

Procedure Pulsado(X1, Y1, X2, Y2 : Word);
  Begin
    SetColor(08);
    Line(X1, Y1, X2, Y1);
    Line(X1, Y1, X1, Y2);
    SetColor(15);
    Line(X2, Y1, X2, Y2);
    Line(X1, Y2, X2, Y2);
  End;
Procedure Enciende;
  Var
    R, G, B, X                  : Byte;
  Begin
    For X:=0 To 63 Do
      Begin
        Case FadesDelay Of
          1 :  Delay(0);
          2 :  Delay(2);
          3 :  Delay(4);
          4 :  Delay(8);
        End;
        For Y:=0 To 255 Do
          Begin
            CogeColor(Y, R, G, B);
            If R < Paleta[Y][1] Then Inc(R);
            If G < Paleta[Y][2] Then Inc(G);
            If B < Paleta[Y][3] Then Inc(B);
            PonColor(Y, R, G, B);
          End;
        {
        For Y:=20 To 20 Do
          Begin
            CogeColor(Y, R, G, B);
            If R < Paleta[Y][1] Then Inc(R);
            If G < Paleta[Y][2] Then Inc(G);
            If B < Paleta[Y][3] Then Inc(B);
            PonColor(Y, R, G, B);
          End;
        For Y:=56 To 63 Do
          Begin
            CogeColor(Y, R, G, B);
            If R < Paleta[Y][1] Then Inc(R);
            If G < Paleta[Y][2] Then Inc(G);
            If B < Paleta[Y][3] Then Inc(B);
            PonColor(Y, R, G, B);
          End;
        }
      End;
  End;

Procedure Apaga;
  Var
    R, G, B, X                  : Byte;
  Begin
    For Y:=0 To 255 Do CogeColor(Y, Paleta[Y][1], Paleta[Y][2], Paleta[Y][3]);
    For X:=0 To 63 Do
      Begin
        Case FadesDelay Of
          1 :  Delay(0);
          2 :  Delay(2);
          3 :  Delay(4);
          4 :  Delay(8);
        End;
        For Y:=0 To 255 Do
          Begin
            CogeColor(Y, R, G, B);
            If R > 0 Then Dec(R);
            If G > 0 Then Dec(G);
            If B > 0 Then Dec(B);
            PonColor(Y, R, G, B);
          End;
        {
        For Y:=20 To 20 Do
          Begin
            CogeColor(Y, R, G, B);
            If R > 0 Then Dec(R);
            If G > 0 Then Dec(G);
            If B > 0 Then Dec(B);
            PonColor(Y, R, G, B);
          End;
        For Y:=56 To 63 Do
          Begin
            CogeColor(Y, R, G, B);
            If R > 0 Then Dec(R);
            If G > 0 Then Dec(G);
            If B > 0 Then Dec(B);
            PonColor(Y, R, G, B);
          End;
        }
      End;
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

Procedure IniTemporizacion;
  Begin
    Tinicio := ContadorPulsos;
    Repeat Until Tinicio <> ContadorPulsos;
    Tinicio := ContadorPulsos;
  End;

Procedure FinTemporizacion;
  Begin
    Ttiempo := ContadorPulsos - Tinicio;
  End;

Function LapsoTiempo : TTiempoString;
  Var
    Temp        : String;
    Sec10       : LongInt;
    Borra       : TTiempoString;
  Begin
    Sec10 := Ttiempo  * 2470 Div 4497;
    Velocidad := Sec10;
    Str(Sec10:2, Temp);
    If Temp[1] = ' ' Then Temp[1] := '0';
    Inc(Temp[0]);
    Temp[length(Temp)] := Temp[pred(length(Temp))];
    Temp[pred(length(Temp))] := '.';
    LapsoTiempo := Temp;
  End;

Procedure Cero;
  Begin
    FinTemporizacion;
{    ContadorPulsos := 0;}  { Si habilitamos esta instrucci¢n, pondr 
el reloj interno a 0. (BUG). }
    Tinicio := 0;
    Ttiempo := 0;
    Velocidad := 0;
  End;

Begin
  FillChar(PitchEnanas, SizeOf(PitchEnanas), 5);
  PitchEnanas[05]:=04; PitchEnanas[06]:=05; PitchEnanas[08]:=03; PitchEnanas[09]:=03;
  PitchEnanas[11]:=03; PitchEnanas[12]:=07; PitchEnanas[14]:=04; PitchEnanas[18]:=03;
  PitchEnanas[20]:=04; PitchEnanas[23]:=06; PitchEnanas[27]:=07; PitchEnanas[28]:=07;
  PitchEnanas[29]:=07; PitchEnanas[30]:=07; PitchEnanas[31]:=06; PitchEnanas[32]:=05;
  PitchEnanas[33]:=07; PitchEnanas[35]:=02; PitchEnanas[39]:=09; PitchEnanas[40]:=07;
  PitchEnanas[41]:=07; PitchEnanas[42]:=07; PitchEnanas[43]:=06; PitchEnanas[44]:=06;
  PitchEnanas[45]:=06; PitchEnanas[46]:=06; PitchEnanas[47]:=06; PitchEnanas[48]:=06;
  PitchEnanas[49]:=06; PitchEnanas[50]:=07; PitchEnanas[51]:=07; PitchEnanas[52]:=07;
  PitchEnanas[53]:=06; PitchEnanas[68]:=03; PitchEnanas[69]:=03; PitchEnanas[70]:=03;
  PitchEnanas[71]:=03; PitchEnanas[72]:=03; PitchEnanas[55]:=04; PitchEnanas[61]:=04;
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
  PitchGrande[91]:=17; PitchGrande[92]:=16; PitchGrande[93]:=07;

End.