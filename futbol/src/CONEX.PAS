Program Conexion;

Uses
  Dos, Crt;

Const
  NumFicheros                   = 9;
  Ficheros                      : Array[1..NumFicheros] Of String[12] =
  (
  'EGAVGA.BGI',
  'FUTBOL.CFG',
  'FUTBOL.DAT',
  'GEMP.EXE',
  'LIGA.EXE',
  'FUTBOL.TXT',
  'LETRAS.VGA',
  'INTRO.VGA',
  'ICONOS.VGA'
  );
  Tamanos                       : Array[1..NumFicheros] Of LongInt =
  (
  5527,
  11,
  2772,
  45632,
  88288,
  6208,
  307204,
  307972,
  307972
  );

Begin

  ClrScr;
  If (ParamCount<>1) If ParamStr(1) Then
    Begin
      WriteLn('  Uso : CONEX U|S.');
      Halt;
    End;

End.