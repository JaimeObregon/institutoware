{--------------------------------------------------------------}
{       TURBO PASCAL 4.0. UNIDAD DE INTERFACE CON RATON        }
{                                                              }
{                               Por Jeff Duntemann             }
{                               Turbo Pascal V4.0              }
{                               Ultima revisi¢n 26/10/87       }
{                                                              }
{--------------------------------------------------------------}

UNIT Raton;

INTERFACE

USES DOS, CRT;

VAR
  ContBoton : Integer;          { N£mero de botones del rat¢n }

FUNCTION EsLogitech : Boolean;          { Examina el controlador}

PROCEDURE ResetRaton;                        { Llamada a funci¢n 0 }

PROCEDURE PunteroOn2;                                           { 1 }

PROCEDURE PunteroOff2;                                          { 2 }

PROCEDURE LeerRaton2(VAR X,Y : Word;
VAR Izquierda,Centro,Derecha : Boolean);   { 3 }

PROCEDURE PunteroAXY(X,Y : Word);

PROCEDURE RangoColumna(Sup,Inf : Integer);                        { 7 }

PROCEDURE RangoFila(Sup,Inf : Word);                           { 8 }

PROCEDURE LlamaRaton(VAR M1,M2,M3,M4 : Word);



{---------------------------------------------------------------}
{                     SECCION DE EJECUCION                      }
{                                                               }
{  Hemos elegido redeclarar la lista de par metros en esta      }
{  secci¢n. Haciendo as¡ que sea m s f cil de leer y entender.  }
{  Obs‚rvese que el procedimiento de bajo nivel para acceder    }
{  al rat¢n, es privativo de la unidad y no puede accederse a   }
{  el desde el mundo exterior. Si el lector quiere probar cosas }
{  m s ex¢ticas con el controlador de rat¢n (como activa y      }
{  desactivar la emulaci¢n de lapiz ¢ptico) off) deber  mover   }
{  el procedimiento a la secci¢n de INTERFACE para hacerlo      }
{  accesible.                                                   }
{---------------------------------------------------------------}

IMPLEMENTATION


VAR
  M1,M2,M3,M4 : Word;



PROCEDURE LlamaRaton(VAR M1,M2,M3,M4 : Word);

VAR
  Regs : Registers;

BEGIN
  WITH Regs DO
    BEGIN
      AX := M1; BX := M2; CX := M3; DX := M4
    END;
  Intr(51,Regs);
  WITH Regs DO
    BEGIN
      M1 := AX; M2 := BX; M3 := CX; M4 := DX
    END
END;


FUNCTION NumeroDeBotones : Integer;

BEGIN
  M1 := 0;  { Se inicializa el rat¢n para contar los botones }
  LlamaRaton(M1,M2,M3,M4);
  NumeroDeBotones := M2
END;


function mouseinstalled : boolean; assembler; asm
  xor ax,ax; int 33h; cmp ax,-1; je @skip; xor al,al; @skip: end;

FUNCTION RatonInstalado : Boolean;

TYPE
  BytePtr = ^Byte;

VAR
  VectorPrueba : BytePtr;

BEGIN
  GetIntVec(51,Pointer(VectorPrueba));
  { $CF es el c¢digo binario de la instrucci¢n IRET; }
  { en muchos BIOS, el c¢digo de arranque del sistema }
  { llena con IRETs los vectores no utilizados }
  IF (VectorPrueba = NIL) OR (VectorPrueba^ = $CF) THEN
    RatonInstalado := False
  ELSE
    RatonInstalado := True
END;


{--------------------------------------------------------------}
{    LOS PROCEDIMIENTOS POR ENCIMA DE ESTE PUNTO SON PRIVADOS  }
{--------------------------------------------------------------}



FUNCTION EsLogitech : Boolean;

TYPE
  Signature = ARRAY[0..13] OF Char;
  SigPtr = ^Signature;

CONST LogitechSig : Signature = 'LOGITECH MOUSE';

VAR
  VectorPrueba : SigPtr;
  L          : longint;

BEGIN
  GetIntVec(51,Pointer(VectorPrueba));
  Longint(VectorPrueba) := LongInt(VectorPrueba) + 16;
  IF VectorPrueba^ = LogitechSig THEN
    EsLogitech := True
  ELSE
    EsLogitech := False
END;



PROCEDURE ResetRaton;

BEGIN
{  M1 := 0;
 LlamaRaton(M1,M2,M3,M4);}
   punteroaxy(320, 200);
END;


PROCEDURE PunteroOn2;

BEGIN
  M1 := 1;
  LlamaRaton(M1,M2,M3,M4)
END;


PROCEDURE PunteroOff2;

BEGIN
  M1 := 2;
  LlamaRaton(M1,M2,M3,M4)
END;

PROCEDURE LeerRaton2(VAR X,Y : Word; VAR Izquierda,Centro,Derecha : Boolean);

BEGIN
  M1 := 3;              { Realiza la llamada de funci¢n 3 del rat¢n }
  LlamaRaton(M1,M2,M3,M4);
  X := M3; Y := M4;     { Devuelve la posici¢n X,Y apuntada por el rat¢n }
  IF (M2 AND $01) = $01 THEN Izquierda := True ELSE Izquierda := False;
  IF (M2 AND $02) = $02 THEN Derecha := True ELSE Derecha := False;
  IF (M2 AND $04) = $04 THEN Centro := True ELSE Centro := False;
END;


PROCEDURE PunteroAXY(X,Y : Word);

BEGIN
  M1 := 4;
  M3 := X; M4 := Y;
  LlamaRaton(M1,M2,M3,M4)
END;


PROCEDURE RangoColumna(Sup,Inf : Integer);

BEGIN
  M1 := 7;
  M3 := Inf*2;
  M4 := Sup*2;
  If M3 > 620*2 Then M3:=619*2;
  If M4 < 5*2 Then M4:=6*2;
  LlamaRaton(M1,M2,M3,M4)
END;


PROCEDURE RangoFila(Sup,Inf : Word);

BEGIN
  M1 := 8;
  M3 := Inf*2;
  M4 := Sup*2;
  LlamaRaton(M1,M2,M3,M4)
END;

Procedure Salir;
  Begin
    While KeyPressed Do If ReadKey=#0 Then ;
    PunteroOff2;
    Halt;
  End;

{--------------------------------------------------------------}
{                   SECCION DE INICIALIZACION                  }
{                                                              }
{  La funci¢n RatonInstalado comprueba el vector de interrup.  }
{  51: si es igual a NIL (cero) o apunta a un IRET, se supone  }
{  que el rat¢n no est  instalado. Hay que tener presente que  }
{  una tabla de vectores llena de valores sin sentido puede    }
{  ser malinterpretada. Algunos BIOS de ordenadores as¡aticos  }
{  no inicializan la tabla de vectores de interrupci¢n de una  }
{  forma adecuada, lo que da lugar a que se produzcan errores  }
{  en la detecci¢n de los controladores instalados.            }
{--------------------------------------------------------------}

Procedure Error(Err : Byte);
  Procedure Center(Y : Byte; T : String);
    Begin
      GotoXY(40-(Length(T) Div 2), Y); Write(T);
    End;
  Var
    Solucion1, Solucion2, Motivo1, Motivo2              : String;
  Begin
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
    Center(7,  ' ³                                                            ³ ');
    Center(8,  ' ³                                                            ³ ');
    Center(9,  ' ³                                                            ³ ');
    Center(10, ' ³                                                            ³ ');
    Center(11, ' ³                                                            ³ ');
    Center(12, ' ³                                                            ³ ');
    Center(13, ' ³                                                            ³ ');
    Center(14, ' ³                                                            ³ ');
    Center(15, ' ³                                                            ³ ');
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
            Solucion1 := 'Asegurese de tener el driver en';
            Solucion2 := 'memoria.';
          End;
    End;
    GotoXY(30, 10); Write(Motivo1);
    GotoXY(30, 11); Write(Motivo2);
    GotoXY(30, 13); Write(Solucion1);
    GotoXY(30, 14); Write(Solucion2);
    TextBackground(0); TextColor(7);
    GotoXY(1, 19);
    PunteroOff2;
    Halt;
  End;

Begin

  If (NOT RatonInstalado) Or (Not MouseInstalled) Then
    Error(0);
  ContBoton := NumeroDeBotones;

End.