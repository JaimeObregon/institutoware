Program Instalador;

Uses
  Dos, Crt, Raton, Teclado;

Var
  Result                      : Byte;
  UdO, UdD, DiO, DiD, DsD     : String;
  DirOr, DirDt                : String;


Label
  1;

Function LeerCadena(X, Y, L : Byte; Cadena : String) : String;
  Var
    I, P                : Byte;
    Tecla               : Word;
    Cad                 : String;
  Label
    1;
  Begin
    PunteroOff;
    GotoXY(X-1, Y);
    TextBackground(7); TextColor(14);
    For I:=0 To L+1 Do Write(' ');
    GotoXY(X, Y); Write(Cadena);
    While KeyPressed Do If ReadKey=#0 Then ;
    P:=Length(Cadena);
    Cad:=Cadena;
    1:
    GotoXY(X, Y);
    Write(Cad);
    GotoXY(X+P, Y);
    Repeat
      If P=L Then GotoXY(X+P-1, Y);
      Tecla:=ReadKeyEnh;
      Case Tecla Of
       3592 : Begin
                If P>0 Then
                  Begin
                    Dec(P);
                    Delete(Cad, P+1, 1);
                    GotoXY(X+P, Y); Write(' '); GotoXY(X+P, Y);
                    GotoXY(X, Y); Write(Cad+' '); GotoXY(X+P, Y);
                  End;

              End;
      21472 : Begin
                If P<L Then
                  Begin
                    Delete(Cad, P+1, 1);
                    GotoXY(X+P, Y); Write(' '); GotoXY(X+P, Y);
                    GotoXY(X, Y); Write(Cad+' '); GotoXY(X+P, Y);
                  End;
              End;
         19424 : Begin
                   If P = L Then
                     Begin
                       Dec(P); GotoXY(X+P, Y);
                     End;
                   If P > 0 Then
                     Begin
                       Dec(P); GotoXY(X+P, Y);
                     End;
                 End;
         19936 : Begin
                   If P < Length(Cad) Then
                     Begin
                       Inc(P); GotoXY(X+P, Y);
                     End;
                 End;
      End;
      Tecla:=ord(Upcase(chr(tecla)));
      Case Chr(Tecla) Of
        'A'..'Z', '\', ':', '.', '-', '_', '0'..'9', '!', 'ú', '$', '%', '&', '(',
        ')', '''', '­', '+', '€', '{', '}', '¦', '§', '¥' :
         Begin
           If P<L Then
             Begin
               GotoXY(X+P, Y); Write(Chr(Tecla));
               Inc(P);
               Insert(Chr(Tecla), Cad, P);
               Delete(Cad, L+1, 1);
             End;
           Goto 1;
         End;
       End;
    Until (Chr(Tecla)=#13) Or (Chr(Tecla)=#27);
    Case Chr(Tecla) Of
       #13: LeerCadena:=Cad;
       #27: LeerCadena:=Cadena;
    End;
    PunteroOn;
  End;

Procedure Config(D : Byte);
  Var
    Y                         : Byte;
    T                         : String;
  Function Megas(D : LongInt) : String;
    Var
      Cadena            : String;
    Begin
      If D=0 Then Begin Megas:='0 Mb libres'; Exit End;
      Str(D Div 1000000, Cadena);
      Megas:=Cadena+' Mb libres';
    End;
  Begin
    GetDir(0, DiO);
    DirOr:=T;
    UdO:=Copy(DiO, 1, 2);
    Delete(Dio, 1, 2);
    For Y:=D To D Do
      Begin
        GetDir(Y, T);
        DirDt:=T;
        UdD:=Copy(T, 1, 2);
        Delete(T, 1, 2);
        If DiskSize(Y)<0 Then Dsd:='No est  lista.' Else
        Dsd:=Megas(DiskSize(Y));
      End;
  End;

Procedure Mirar(D : Byte);
  Var
    Y                         : Byte;
  Function Megas(D : LongInt) : String;
    Var
      Cadena            : String;
    Begin
      If D=0 Then Begin Megas:='0 Mb libres'; Exit End;
      Str(D Div 1000000, Cadena);
      Megas:=Cadena+' Mb libres';
    End;
  Begin
    If DiskSize(D)<0 Then Dsd:='No est  lista.' Else
    Dsd:=Megas(DiskSize(D));
  End;

Procedure PonColor(C, R, G, B : Byte);
  Begin
    Port[$3C8] := C; Port[$3C9] := R; Port[$3C9] := G; Port[$3C9] := B;
    Port[$3C8] := C; Port[$3C9] := R; Port[$3C9] := G; Port[$3C9] := B;
  End;

Procedure CursorOn; Assembler;
  Asm
    MOV AH,3;
    MOV BH,0;
    INT $10;
    AND CH, NOT $20;
    MOV AH, 1;
    INT $10
  End;

Procedure CursorOff; Assembler;
  Asm
    MOV AH, 3;
    MOV BH, 0;
    INT $10;
    OR CH, $20;
    MOV AH, 1;
    INT $10
  End;

Procedure Paleta;
  Begin
    PonColor(1, 00, 10, 15);
    PonColor(2, 10, 20, 10);
    PonColor(3, 40, 40, 30);
    PonColor(5, 60, 40, 20);
    PonColor(7, 00, 10, 20);
  End;

Procedure MouseSensetivity(X, Y : Word); Assembler;
  Asm
    MOV AX, 1ah;
    MOV BX, X;
    MOV CX, Y;
    XOR DX, DX;
    INT 33h
  End;

Procedure Pantalla;
  Var
    X, Y                   : Word;
    Izq, Cen, Der          : Boolean;
    Marc                   : Byte;
  Const
    Hlp1                   = 'Comenzar la extracci¢n de los archivos en el Directorio de Destino';
    Hlp2                   = 'Alterar los Directorios y dem s par metros de la instalaci¢n';
    Hlp3                   = 'Ver este fichero de texto, que contiene informaci¢n sobre la instalaci¢n';
    Hlp4                   = 'Abandonar la instalaci¢n y regresar al Sistema Operativo';
  Procedure Center(Y : Byte; T : String);
    Begin
      GotoXY(40-(Length(T) Div 2), Y); Write(T);
    End;
  Procedure Help(T : String);
    Begin
      TextBackground(2); Textcolor(5);
      Center(24, '                                                                         ');
      Center(24, T);
    End;
  Procedure Opciones;
    Begin
      PunteroOff;
      TextBackground(7); TextColor(3);
      GotoXY(20, 4+2);  Write('  Comenzar la instalaci¢n  ');
      GotoXY(20, 6+2);  Write('  Cambiar par metros  ');
      GotoXY(20, 8+2);  Write('  Leer "INSTALAR.TXT"  ');
      GotoXY(20, 10+2); Write('  Salir al DOS  ');
      PunteroOn;
    End;
  Begin
    ResetRaton;
    CursorOff;
    TextBackground(2);
    ClrScr;
    TextBackground(1);
    For Y:=3 To 23 Do
      Begin
        GotoXY(1, Y);
        Write('                                                                                ');
      End;
    TextBackground(7);
    For Y:=5 To 13 Do
      Begin
        GotoXY(2, Y);
        Write('                                                     ');
      End;
    Opciones;
    TextBackground(2); TextColor(5);
    Center(1, 'Instalador del Gestor del Campeonato Nacional de Liga');
    TextColor(3); Center(25, 'Use el rat¢n para desplazarse por la pantalla');
    TextColor(3); Center(2, 'Copyright, (c), 1996, Jaime G¢mez Obreg¢n');
    TextBackground(1);
    TextColor(3); GotoXY(2, 21); Write('Directorio de Origen  :');
    GotoXY(2, 22); Write('Directorio de Destino :');
    TextBackground(7);
    TextColor(4); GotoXY(26, 21); Write(' '+UdO+DiO+' ');
    GotoXY(26, 22); Write(' '+UdD+DiD+' ');
    Opciones; PunteroOff;
    TextBackground(1); TextColor(4);
    TextColor(4); GotoXY(56, 5); Write(' Unidad '+UdD);
    TextColor(5); GotoXY(58, 6); Write(' '+DsD+' ');
    TextColor(3);
    Center(17, 'Porcentaje de Instalaci¢n');
    TextColor(1); TextBackground(2);
    For X:=2 To 70 Do
      Begin
        GotoXY(X, 19); Write('±');
      End;
    TextColor(3); TextBackground(1);
    Write(' 0 %');
    TextColor(4);
    GotoXY(20, 8+2); Write('  Leer "INSTALAR.TXT"  ');
    PunteroOn; PunteroOn; Marc:=3;
    TextColor(3); Help(Hlp3);
    Repeat
      LeerRaton(X, Y, Izq, Cen, Der);
      While KeyPressed Do If ReadKey=#0 Then ;
      X:=X Div 8 + 1; Y:=Y Div 8 + 1;
      If X < 2 Then PunteroaXY((2-1)*8, (Y-1)*8);
      If X > 54 Then PunteroaXY((54-1)*8, (Y-1)*8);
      If Y > 13 Then PunteroaXY((X-1)*8, (13-1)*8);
      If Y < 5 Then PunteroaXY((X-1)*8, (5-1)*8);
      If (X>0) And (Y>4) And (X<55) And (Y<7) Then
        If Marc <> 1 Then
          Begin
            Opciones; PunteroOff;
            TextBackground(1); TextColor(4);
            GotoXY(20, 4+2); Write('  Comenzar la instalaci¢n  ');
            Help(Hlp1);
            PunteroOn;
            Marc:=1;
          End;
      If (X>0) And (Y>7) And (X<55) And (Y<9) Then
        If Marc <> 2 Then
          Begin
            Opciones; PunteroOff;
            TextBackground(1); TextColor(4);
            GotoXY(20, 6+2); Write('  Cambiar par metros  ');
            Help(Hlp2);
            PunteroOn;
            Marc:=2;
          End;
      If (X>0) And (Y>9) And (X<55) And (Y<11) Then
        If Marc <> 3 Then
          Begin
            Opciones; PunteroOff;
            TextBackground(1); TextColor(4);
            GotoXY(20, 8+2); Write('  Leer "INSTALAR.TXT"  ');
            Help(Hlp3);
            PunteroOn;
            Marc:=3;
          End;
      If (X>0) And (Y>11) And (X<55) And (Y<14) Then
        If Marc <> 4 Then
          Begin
            Opciones; PunteroOff;
            TextBackground(1); TextColor(4);
            GotoXY(20, 10+2); Write('  Salir al DOS  ');
            Help(Hlp4);
            PunteroOn;
            Marc:=4;
          End;
    Until (Izq) And (Marc<>0);
    Repeat
      LeerRaton(X, Y, Izq, Cen, Der);
    Until Izq=FALSE;
    Result:=Marc;
  End;

Procedure Lector;
  Var
    X, Y                   : Word;
    Izq, Cen, Der          : Boolean;
    Marc                   : Byte;
  Procedure Center(Y : Byte; T : String);
    Begin
      GotoXY(40-(Length(T) Div 2), Y); Write(T);
    End;
  Const
    Max                         = 100;
  Label
    1;
  Var
    Lineas                      : Array[1..100] Of String[80];
    Linea                       : Word;
    Tot                         : Word;
  Procedure Muestra(Lin : Word);
    Var
      Y                         : Byte;
    Begin
      TextBackground(1); TextColor(3);
      For Y:=0 To 20 Do
        Begin
          GotoXY(1, Y+3);
          Write('                                                                                ');
          GotoXY(1, Y+3); Write(Lineas[Lin+Y]);
        End;
    End;
  Procedure CargaFichero;
    Var
      Fichero                   : Text;
    Begin
      Assign(Fichero, 'INSTALAR.TXT'); Reset(Fichero);
      Y:=1;
      Repeat
        ReadLn(Fichero, Lineas[Y]);
        Inc(Y);
      Until Eof(Fichero);
      Tot:=Y-1;
      Close(Fichero);
    End;
  Procedure Opciones;
    Begin
      PunteroOff;
      TextColor(3); TextBackground(2);
      GotoXY(43, 24); Write('  Avanzar  ');
      GotoXY(54, 24); Write('  Retroceder  ');
      GotoXY(68, 24); Write('  Regresar  ');
      PunteroOn;
    End;
  Begin
    ResetRaton; TextBackground(2); ClrScr; TextBackground(1);
    For Y:=3 To 23 Do
      Begin
        GotoXY(1, Y);
        Write('                                                                                ');
      End;
    TextBackground(2); TextColor(5);
    Center(1, 'Visor de Archivos de Texto');
    TextColor(3); Center(25, 'Use el rat¢n para desplazarse por la pantalla');
    TextColor(5); GotoXY(1, 24); Write('  INSTALAR.TXT         Linea');
    Opciones;
    TextColor(3); Center(2, 'Copyright, (c), 1996, Jaime G¢mez Obreg¢n');
    TextBackground(1);
    CargaFichero;
    Linea:=1;
    Muestra(Linea);
    PunteroOff;
    TextColor(4); TextBackground(1);
    GotoXY(43, 24); Write('  Avanzar  ');
    Marc:=1; PunteroOn; PunteroOn;

    1:

    TextBackground(2); TextColor(4);
    GotoXY(30, 24); Write(Linea, ' ');
    LeerRaton(X, Y, Izq, Cen, Der);
    If Izq=TRUE Then Delay(25);
    LeerRaton(X, Y, Izq, Cen, Der);
    X:=X Div 8 + 1; Y:=Y Div 8 + 1;
    If (X<43) Then PunteroaXY((43-1)*8, (24-1)*8);
    If (Y<>24) Then PunteroaXY((X-1)*8, (24-1)*8);
    While KeyPressed Do If ReadKey=#0 Then ;
    Repeat
       LeerRaton(X, Y, Izq, Cen, Der);
       While KeyPressed Do If ReadKey=#0 Then ;
       X:=X Div 8 + 1; Y:=Y Div 8 + 1;
       If (X<43) Then PunteroaXY((43-1)*8, (24-1)*8);
       If (Y<>24) Then PunteroaXY((X-1)*8, (24-1)*8);
       If (X > 43) And (X < 54) Then
         If Marc<>1 Then
           Begin
             PunteroOff; Opciones;
             TextColor(4); TextBackground(1);
             GotoXY(43, 24); Write('  Avanzar  ');
             PunteroOn;
             Marc:=1;
           End;
       If (X > 53) And (X < 68) Then
         If Marc<>2 Then
           Begin
             PunteroOff; Opciones;
             TextColor(4); TextBackground(1);
             GotoXY(54, 24); Write('  Retroceder  ');
             PunteroOn;
             Marc:=2;
           End;
       If (X > 67) And (X < 81) Then
         If Marc<>3 Then
           Begin
             PunteroOff; Opciones;
             TextColor(4); TextBackground(1);
             GotoXY(68, 24); Write('  Regresar  ');
             PunteroOn;
             Marc:=3;
           End;
    Until (Izq) And (Marc<>0);
    Case Marc Of
      1: If Linea<Tot-20 Then
           Begin
             Inc(Linea); PunteroOff; Muestra(Linea); PunteroOn; Goto 1;
           End;
      2: If Linea>1 Then
           Begin
             Dec(Linea); PunteroOff; Muestra(Linea); PunteroOn; Goto 1;
           End;
      3: Begin
           Repeat
             LeerRaton(X, Y, Izq, Cen, Der);
             While KeyPressed Do If ReadKey=#0 Then ;
             X:=X Div 8 + 1; Y:=Y Div 8 + 1;
             If (X<43) Then PunteroaXY((43-1)*8, (24-1)*8);
             If (Y<>24) Then PunteroaXY((X-1)*8, (24-1)*8);
           Until Izq=FALSE;
           Exit;
         End;
    End;
    Goto 1;
  End;

Procedure Salir;
  Begin
    CursorOn;
    TextMode(3);
    Halt;
  End;

Procedure Parametros;
  Label
    1;
  Procedure Center(Y : Byte; T : String);
    Begin
      GotoXY(40-(Length(T) Div 2), Y); Write(T);
    End;
  Procedure Opciones;
    Begin
      PunteroOff;
      TextBackground(2); TextColor(5);
      GotoXY(6, 11); Write('                                                                      ');
      GotoXY(6, 13); Write('                                                                      ');
      TextColor(4); TextBackground(7);
      GotoXY(32, 13); Write(' '+UdO+DiO+' ');
      GotoXY(32, 11); Write(' '+UdD+DiD+' ');
      TextBackground(2); TextColor(5);
      GotoXY(6, 11); Write('  Directorio de Destino : ');
      GotoXY(6, 13); Write('  Directorio de Origen  : ');
      TextBackground(2); TextColor(3);
      Center(15, '  Regresar  ');
      PunteroOn;
    End;
  Var
    Izq, Cen, Der          : Boolean;
    Y, X                   : Word;
    Marc                   : Byte;
  Procedure LeerDestino;
    Var
      Cadena                    : String;
    Begin
      CursorOn;
      DirDt:=LeerCadena(33, 11, 41, DirDt);
      UdD:=Copy(DirDt, 1, 2);
      DiD:=Copy(DirDt, 3, Length(DirDt));
      CursorOff;
    End;
  Procedure Aviso(G : Byte);
    Begin
      TextBackground(2); TextColor(5);
      If G=1 Then Center(24, '    Error. Tiene que teclear tambien la unidad. Ejemplo : C:\UTILS\LIGA.    ');
      If G=2 Then Center(24, '          Error. La cadena tiene menos de tres caracteres.         ');
      If G=3 Then Center(24, '     Error. Los Directorios de Origen y Destino no pueden ser el mismo.     ');
      LeerRaton(X, Y, Izq, Cen, Der);
      Repeat
        LeerRaton(X, Y, Izq, Cen, Der);
      Until NOT Izq;
      Repeat
        LeerRaton(X, Y, Izq, Cen, Der);
        X:=(X Div 8)+1; Y:=(Y Div 8)+1;
        If (Y<24) Or (Y>24) Then PunteroaXY((X-1)*8, 23*8);
      Until Izq;
    End;
  Procedure LeerOrigen;
    Var
      Cadena                    : String;
    Begin
      CursorOn;
      DirOr:=LeerCadena(33, 13, 41, DirOr);
      UdO:=Copy(DirOr, 1, 2);
      DiO:=Copy(DirOr, 3, Length(DirOr));
      CursorOff;
    End;
  Begin
    PunteroOff;
    TextColor(3);
    Center(8,  ' ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ ');
    For Y:=9 To 15 Do
      Center(Y, ' ³                                                                       ³ ');
    Center(16, ' ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ');
    For Y:=9 To 15 Do
      Begin
        GotoXY(6, Y);
        TextBackground(2);
        Write('                                                                      ');
      End;
    TextColor(3); TextBackground(7);
    Center(9,'                 Cambiar par metros de la instalaci¢n                  ');
    TextColor(5); TextBackground(2);
    1:
    Opciones;
    TextBackground(1); TextColor(4);
    Center(15, '  Regresar  ');
    PunteroOn;
    DirOr:=UdO+DiO; DirDt:=UdD+DiD; Marc:=3;
    Repeat
      LeerRaton(X, Y, Izq, Cen, Der);
      X:=X Div 8 + 1; Y:=Y Div 8 + 1;
      If X<5 Then PunteroaXY((5-1)*8, (Y-1)*8);
      If X>75 Then PunteroaXY((75-1)*8, (Y-1)*8);
      If Y<9 Then PunteroaXY((X-1)*8, (9-1)*8);
      If Y>15 Then PunteroaXY((X-1)*8, (15-1)*8);
      If (Y>12) And (Y<14) Then
        If Marc<>2 Then
          Begin
            PunteroOff;
            Opciones;
            TextBackground(1); TextColor(4);
            GotoXY(6, 13); Write('  Directorio de Origen  :  '+UdO+DiO+' ');
            PunteroOn;
            Marc:=2;
          End;
      If (Y>10) And (Y<12) Then
        If Marc<>1 Then
          Begin
            PunteroOff;
            Opciones;
            TextBackground(1); TextColor(4);
            GotoXY(6, 11); Write('  Directorio de Destino :  '+UdD+DiD+' ');
            PunteroOn;
            Marc:=1;
          End;
      If Y>14 Then
        If Marc<>3 Then
          Begin
            PunteroOff;
            Opciones;
            TextBackground(1); TextColor(4);
            Center(15, '  Regresar  ');
            PunteroOn;
            Marc:=3;
          End;
    Until (Marc<>0) And (Izq);
    Case Marc Of
      1 : Begin LeerDestino; PunteroOff; Goto 1; End;
      2 : Begin LeerOrigen; PunteroOff; Goto 1; End;
      3 : Begin End;
    End;
    If Marc=3 then
      Begin
        If Length(DirDt) < 3 Then
          Begin
            Aviso(2);
            Config(3);
          End;
        If Length(DirOr) < 3 Then
          Begin
            Aviso(2);
            Config(3);
          End;
        If DirDt[2]<>':' Then
          Begin
            Aviso(1);
            Config(3);
          End;
        If DirOr[2]<>':' Then
          Begin
            Aviso(1);
            Config(3);
          End;
        If DirOr=DirDt Then
          Begin
            Aviso(3);
            Config(3);
          End;
        Repeat
          LeerRaton(X, Y, Izq, Cen, Der);
        Until NOT Izq;
        Exit;
      End;
  End;

Procedure Install;
  Procedure Center(Y : Byte; T : String);
    Begin
      GotoXY(40-(Length(T) Div 2), Y); Write(T);
    End;
  Var
    X, Y                 : Word;
    Izq, Cen, Der        : Boolean;

  Procedure Aviso(G : Byte);
    Begin
      TextBackground(2); TextColor(5);
      If G=1 Then Center(24, '             Error. La unidad de origen no esta preparada.             ');
      If G=2 Then Center(24, '                    Instalaci¢n finalizada con ‚xito.                    ');
      LeerRaton(X, Y, Izq, Cen, Der);
      Repeat
        LeerRaton(X, Y, Izq, Cen, Der);
      Until NOT Izq;
      Repeat
        LeerRaton(X, Y, Izq, Cen, Der);
        X:=(X Div 8)+1; Y:=(Y Div 8)+1;
        If (Y<24) Or (Y>24) Then PunteroaXY((X-1)*8, 23*8);
      Until Izq;
    End;
  Begin
    If Dsd='No est  lista.' Then Begin Aviso(1); Exit; end;
    {
    I
    N
    S
    T
    A
    L
    A
    C
    I
    O
    N

    }
    Aviso(2);
    textbackground(1);
    ClrScr; TextColor(5);
    GotoXY(1, 5); WriteLn('  Se instalaria desde : ');
    GotoXY(6, 6); WriteLn(DirOr);
    GotoXY(1, 8); WriteLn('  Se instalaria a : ');
    GotoXY(6, 9); WriteLn(DirDt);
    repeat until keypressed;
    Exit;
  End;

Begin
  {
    tiene que comprobar que se instala en un sitio que sea un disco duro.
    (no disqutes)
    a¤adir fades
  }

  Paleta; MouseSensetivity(40, 40);
  Config(Ord(UdO[1])-64);
  UdO:='C:';
  UdD:='C:'; DiD:='\LIGA'; DirDt:='C:\LIGA'; DirOr:=Udo+DiO;

  1:

  Mirar(Ord(UdD[1])-64);
  Pantalla;
  Case Result Of
    1: Begin Install; Goto 1; End;
    2: Begin Parametros; Goto 1; End;
    3: Begin Lector; Goto 1; End;
    4: Begin Salir; End;
  End;

End.