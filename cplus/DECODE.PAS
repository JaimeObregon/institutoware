Program Decoder;

Uses
  Dos, Crt;

Var
  Origen                        : File;
  Linea                         : Array[0..199] Of Array[0..319] Of Byte;
  X, Y                          : LongInt;
  Y1, Sig                       : Word;
  A, AOld                       : LongInt;
  Lista                         : Array[0..199] Of Word;

Begin

  Assign(Origen, 'CRUDO.RAW'); Reset(Origen, 1);
  Asm
    MOV AX, 0013h
    INT 10h
  End;

  For Y:=0 To 199 Do
    For X:=0 To 319 Do
      BlockRead(Origen, Linea[Y][X], 1);
  Close(Origen);
  For Y:=0 To 199 Do
    For X:=0 To 319 Do
      Mem[$A000:Y*320+X]:=Linea[Y][X];

  For Y1:=0 To 199 Do
    Begin
      AOld:=0;
      For Y:=0 To 199 Do
        Begin
          A:=0;
          For X:=0 To 319 Do A:=A+Linea[Y1][X]*Linea[Y][X]*X;
          If A > AOld Then Begin AOld:=A; Sig:=Y; End;
        End;
     Lista[Y1]:=Sig;
    End;

  For Y:=0 To 199 Do
    For X:=0 To 319 Do
      Mem[$A000:Y*320+X]:=Linea[Lista[Y]][X];
  ReadLn;


End.