(*{$G+, R-}*)
{

   Para que no me altere el reloj del sistema he quitado la opcion
   de "cero" en "graf".
   Durante el verano puedo distribuir una "demo" con las caracter¡sticas
   de la versi¢n.

   Fecha de distribuci¢n de la segunda versi¢n : Durante la jornada 5 del
   campeonato.

   arreglar este macrocomentario porque es un lio.

   HAY ERRORES DE PRECISION AL PULSAR EN BOTONES (MARCO Y MARCO2);
   Es mas rapido volcar desde un fichero hasta la memoria de video
   con MOVE que leer un punto y ponerle, etc... (Para intro.vga);

   permitir cambiar los cursores del raton. \ En curso
   Block de notas                           / En curso

   3.- AL DOCUMENTAR
   -----------------
     1.- Coger dos programas de shareware espa¤oles buenos y ojear la
         documentaci¢n.
     2.- Crear un fichero de texto que acompa¤e al programa, en el que se
         pueda ver esto, entre otras cosas :
           - Segun que criterios se hacen las clasificaciones:
               1. A mas puntos, mas arriba.
               2. A menor diferencia entre goles, mas arriba.
               3. Por orden alfab‚tico.
           - Que encontramos todas las secciones tal y como la dejamos
             (por ejemplo, "comparar"), porque se salvan en disco todos los
             parametros, y que la proxima vez asi se encontraran.
           - Que en "Partidos" y en "Emparejamientos", solo se graban los
             datos de la configuracion al salir, y que si reseteas o se
             bloquea antes de salir, se pierden los datos.
           - Que altera el reloj del sistema, y que no se extra¤e si tiene
             horas raras si resetea durante el programa.

   4.- ANTES DE DISTRIBUIR
   -----------------------
     1.- Testear en otros ordenadores, anotando con MSD y con MEM /C
         sus caracter¡sticas. Comprobar bajo Windows 3.1 y 95.

   6.- PARA NUEVAS VERSIONES
   -------------------------
     1.- Siempre se pueden a¤adir mas rutinas de tratamiento de errores.
     1.- Fecha y Hora en Menu Principal;
     2.- Mejorar la opcion "Emparejamientos" de la pantalla "Configurar"
     3.- Usar formato PCX en vez de VGA (para que ocupe menos).
     4.- Poner una estrella (*) en la clasificaci¢n cuando dos o mas
         quipos estan empatados a puntos y a diferencia de goles.
     5.- Intercambiar los nombre de Oceano y Estandar de las paletas.
     6.- Salida por impresora, en modo texto, o si encuentro alguna rutina
         para implementar impresi¢n gr fica, usar ‚sta.
     7.- A¤adir la estructura necesaria para que soporte "Partidos
         jugados", es decir, que gestione adecuadamente la liga aunque algun
         equipo no haya jugado todos los partidos.
     8.- A¤adir una pantalla a la pantalla de "Configurar" que permite
         cambiar los nombres de los equipos, y que los ordene por orden
         alfab‚tico y los guarde en el fichero de datos. De este modo se
         podr  usar el programa durante varias ligas cambiando solo los
         equipos y los emparejamientos. Tambien la posibilidad de modificar
         los puntos al ganar, empatar y perder en casa y fuera.
         Hay que tener cuidado, porque si hago un programa muy generico,
         que se pueda usar siempre cambiando solo los nombres de los equipos,
         los puntos al ganar, perder y empatar y el numero de equipos, el
         programa seria practicamente universal y me habria quedado sin
         "negocio".
     9.- Aprovechar la unit Memory para usar la memoria EMS si no se encuen-
         tra la XMS.
    10.- A¤adir algunos iconos.
    11.- A¤adir esto a la pantalla de arranque :
           - Raton              : Mouse Systems o Microsoft;
    12.- Optimizar algunas pantallas din micas lentas, como "Clasificaci¢n",
         para que sean mas r pidas. El 80% de la rapidez de estas pantallas
         depende del grado de optimizacion de los procedimientos relacionados
         con la escritura de caracteres en pantalla.
    13.- Comprobar en la pantalla de arranque si estan todos los ficheros y
         si tienen el tama¤o correcto.
    14.- Permitir la entrada por medio de teclado, simulando el rat¢n con
         las teclas del cursor.
    15.- Tengo el source code de un player de FLIs en pascal. Podria
         hacer alguna intro con el Autodesk Animator o el 3D Studio y plantarla
         al principio. (En vez del INTRO.VGA).
    16.- Al pinchar sobre un n£mero en la clasificaci¢n, que se habra
         una ventana con los datos.
    17.- A¤adir soporte para un numero variable de equipos en el campeonato.
         (22, 20, etc equipos).
    18.- Editor de textos. (Notas).
    19.- Unir todos los ficheros de datos en un solo fichero (con COPY /B)
         y cambiar todas las referencias a ellos en este programa y en
         ACTUALIZ.PAS.
         Ficheros de Datos :
             LETRAS.VGA      307204 bytes
             ICONOS.VGA      307972 bytes
             FUTBOL.DAT        2772 bytes
             FUTBOL.CFG          18 bytes
                             ------------
             FUTBOL.DAT      617966 bytes
         Una vez hecho esto, advertir en el fichero de texto que este
         macroarchivo se modifica por este programa y ACTUALIZ.PAS.
         (Se altera FUTBOL.CFG y FUTBOL.DAT).
    20.- Unir todos los ficheros con un programa mio e intentar comprimirlos,
         y luego crear un programa de instalaci¢n que los desempaquete.

   7.- BUGS
   --------
     1.- En el editor de textos, si existe el fichero numero 255, o no se
         graba o no se sobreescribe.
     2.- En emparejamientos, "Datos hasta la jornada ..." no varia cuando
         a¤adimos emparejamientos.
     3.- A veces se puede salir al dos dejando ficheros abiertos. (En
         errores irrecuperables).
     4.- Altera el reloj del sistema. (Mirar "Cero" en "Graf");
     5.- Velocidad de Raton En "configurar" no es uniforme.

   8.- DUDAS
   ---------
     1.- ¨Puede alguien decirme como escribir programas desde el IDE del
         Turbo Pascal que necesitan mas memoria convencional libre de la
         dejada por el compilador?
     2.- Necesito una rutina superrapida para poner puntos en la pantalla;

   ANTES DEL ULTIMO COMPILE
   ------------------------
     1.- Compilar la ultima vez :_( con todas las directivas bien puestas:
         ($B+/-, $S+/-, $R+/-,...)
     2.- Habilitar las "Debug_Const"

   COSAS DEL SHAREWARE
   -------------------
     1.- Este proyecto tiene cinco partes :
           1 ú Este gestor del campeonato.
           2 ú El gestor de emparejamientos.
           3 ú El programa de instalacion.
           4 ú La documentacion del gestor del campeonato y el de
               actualizaciones. (un solo fichero de texto)
           5 ú El fichero de texto de la instalaci¢n.
         Hay que hacer una version SHAREWARE y otra REGISTRADA de las
         CINCO partes. Primero har‚ la registrada de todas las partes.
         Despu‚s, modificar‚ las 5 y a los ejecutables les a¤adire
         de esto :
              30 segs de tiempo de espera al acabar el programa, junto
              con una pantalla diciendo que te registres (como en DOOM)
     2.- Asegurarme que TODA la informacion coincide en los dos ficheros
         de texto (requerimientos, etc...)
     3.- Asegurarme de tratar en TODOS los ficheros de texto al lector o
         de TU o de USTED, pero siguiendo una coherencia.
     5.- Poner en todos los sitios donde haga falta (ficheros de texto,
         titulos (del gestor, de actualiz y del instalador...) el numero
         de version.


   NOTAS
   -----
     2.- Se bloquea si arranco pulsando F5 al iniciar MS-DOS.
     3.- Los ficheros IMPRESCINDIBLES para el uso de este programa y
         ACTUALIZ.PAS son :
             FUTBOL    EXE
             ACTUALIZ  EXE
             FUTBOL    TXT
             FUTBOL    GFD
             LETRAS    VGA
             ICONOS    VGA
             FUTBOL    DAT
             FUTBOL    CFG
     4.- Una vez empaquetados y linkado el EGAVGA.BGI, quedaran :
             FUTBOL    EXE
             FUTBOL    DAT
             FUTBOL    TXT
             ACTUALIZ  EXE
     5.- Opciones para la pantalla de configuracion:
          [ ] MOSTRAR PANTALLA DE INICIO

}

Program Futbol;

Uses
  Dos, Crt, Graph, Raton, Memory, Graf, Teclado;

Const
  Debug_LoadEnanas              = TRUE;
  Debug_LoadGrande              = FALSE;
  Debug_LoadIntro               = TRUE;
  Debug_HabTeclado              = TRUE;
  Debug_WaitKey                 = TRUE;
  { Hasta aqui, todas TRUE para la versi¢n final }
  Debug_LoadNotas               = FALSE;
{ Estas constantes se usan mientras se desarrolla el programa para tener
  m s memoria para el compilador. En la version final debe estar en TRUE. }

Label
  1;

Const
  Version                       = 1;
  SubVersion                    = 0{Beta};
  CPUs                          : Array[1..9] Of String =
  (
  ('8088.'),
  ('NEC V20.'),
  ('NEC V30.'),
   ('80188.'),
  ('80186.'),
  ('80286.'),
  ('80386.'),
  ('80486.'),
  ('80486 o superior.')
  );

Var
  Tec                           : Boolean;
  NumIco                        : Byte;
  Jornada                       : Byte;
  MVel                          : Byte;
  UnMinuto                      : LongInt;
  Clasificaciones               : Array[1..42] Of Array[1..22] Of Byte;
  Retardo                       : Byte;
  Preferente                    : Byte;
  ClasifNo, PartidosNo          : Byte;
  Compara1, Compara2, Turno     : Byte;
  Buscar1, Buscar2, NoPaleta    : Byte;
  MemXMSTotal                   : LongInt;
  Ya                            : Boolean;
  Jorn                          : Byte;
  Ok, Opt, Y                    : Byte;
  ActHasta                      : Byte;
  Encuentros                    : Array[1..42] Of Array[1..11] Of Array[1..2] Of Byte;
  Ganados                       : Array[0..23] Of Byte;
  Empatados                     : Array[0..23] Of Byte;
  Perdidos                      : Array[0..23] Of Byte;
  Resultados                    : Array[1..42] Of Array[1..11] Of Array[1..2] Of Byte;
  CPuntos, CGolesF, CGolesC     : Array[1..44] Of Array[1..22] Of Byte;

Const
  Equipos                       : Array[0..22] Of String[15] =
  (
  'No definido',   { 00 }
  'Albacete',      { 01 }
  'Athl‚tic',      { 02 }
  'Atl‚tico',      { 03 }
  'Barcelona',     { 04 }
  'Betis',         { 05 }
  'Celta',         { 06 }
  'Compostela',    { 07 }
  'Deportivo',     { 08 }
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

Procedure Inhabilita;
  Begin
    If Tec=TRUE Then
      Begin
        Tec:=FALSE;
        If Debug_HabTeclado Then
          Begin
            GetIntVec(9, OldKeyVec);
            SetIntVec(9, @DevoradoraTeclas);
          End;
      End;
  End;

Procedure Habilita;
  Begin
    If Tec=FALSE Then
      Begin
        Tec:=TRUE;
        If Debug_HabTeclado Then SetIntVec(9, OldKeyVec);
      End;
  End;

Procedure Salir;
  Begin
    While KeyPressed Do If ReadKey=#0 Then ;
    Habilita;
    FreeMem_XMS(Icono1);
    FreeMem_XMS(Icono2);
    FreeMem_XMS(Icono3);
    If FontTitulo<>NIL Then FreeMem(FontTitulo, 38800);
    If FontGrande<>NIL Then FreeMem(FontGrande, 38800);
    If FontNormal<>NIL Then FreeMem(FontNormal, 38800);
    If FontEnanas<>NIL Then FreeMem(FontEnanas, 38800);
    If PRaton<>NIL Then FreeMem(PRaton, PSize);
    MouseVel(9);
    Halt;
  End;

Procedure Error(Err : Byte);
  Begin
    Graf.Error(Err);
    Salir;
  End;

Procedure CreaClasificaciones;
  Var
    Clasif                              : Array[1..22] Of Byte;
    Jornada, Partido, X, Z, Y           : Byte;

  Begin
    FillChar(CPuntos, SizeOf(CPuntos), 0);
    FillChar(CGolesF, SizeOf(CGolesF), 0);
    FillChar(CGolesC, SizeOf(CGolesC), 0);
    For Jornada:=1 To Jorn Do
      For Partido:=1 To 11 Do
        Begin
          If Resultados[Jornada][Partido][1] > Resultados[Jornada][Partido][2] Then
            CPuntos[Jornada][Encuentros[Jornada][Partido][1]]:=3;
          If Resultados[Jornada][Partido][1] < Resultados[Jornada][Partido][2] Then
            CPuntos[Jornada][Encuentros[Jornada][Partido][2]]:=3;
          If Resultados[Jornada][Partido][1] = Resultados[Jornada][Partido][2] Then
            Begin
              CPuntos[Jornada][Encuentros[Jornada][Partido][1]]:=1;
              CPuntos[Jornada][Encuentros[Jornada][Partido][2]]:=1;
            End;
          CGolesF[Jornada][Encuentros[Jornada][Partido][1]]:=Resultados[Jornada][Partido][1];
          CGolesF[Jornada][Encuentros[Jornada][Partido][2]]:=Resultados[Jornada][Partido][2];
          CGolesC[Jornada][Encuentros[Jornada][Partido][1]]:=Resultados[Jornada][Partido][2];
          CGolesC[Jornada][Encuentros[Jornada][Partido][2]]:=Resultados[Jornada][Partido][1];
        End;
    For Partido:=1 To 22 Do
      For Jornada:=2 To Jorn Do
        Begin
          CPuntos[Jornada][Partido]:=CPuntos[Jornada][Partido]+CPuntos[Jornada-1][Partido];
          CGolesF[Jornada][Partido]:=CGolesF[Jornada][Partido]+CGolesF[Jornada-1][Partido];
          CGolesC[Jornada][Partido]:=CGolesC[Jornada][Partido]+CGolesC[Jornada-1][Partido];
        End;

    For Jornada:=1 To Jorn Do
      Begin
        X:=1;
        For Z:=126 DownTo 0 Do
          For Y:=1 To 22 Do
            If CPuntos[Jornada][Y]=Z Then
              Begin
                Clasificaciones[Jornada][X]:=Y;
                Inc(X);
              End;

        For Z:=1 To 22 Do
          For Y:=1 To 22 Do
            If Clasificaciones[Jornada][Z]<>Clasificaciones[Jornada][Y] then
              If CPuntos[Jornada][Clasificaciones[Jornada][Z]]=CPuntos[Jornada][Clasificaciones[Jornada][Y]] Then
                Begin
                  If CGolesF[Jornada][Clasificaciones[Jornada][Z]]-CGolesC[Jornada][Clasificaciones[Jornada][Z]] >
                     CGolesF[Jornada][Clasificaciones[Jornada][Y]]-CGolesC[Jornada][Clasificaciones[Jornada][Y]] Then
                    Begin
                      X:=Clasificaciones[Jornada][Z];
                      Clasificaciones[Jornada][Z]:=Clasificaciones[Jornada][Y];
                      Clasificaciones[Jornada][Y]:=X;
                    End;
                End;
      End;
  End;

Procedure SalvaConfig;
  Var
    Origen              : File;
  Begin
    {$I-}
    Assign(Origen, 'FUTBOL.CFG'); Rewrite(Origen, 1);
    {$I+}
    If IOResult<>0 Then Error(10);
    BlockWrite(Origen, Preferente, 1);
    BlockWrite(Origen, Compara1, 1);
    BlockWrite(Origen, Compara2, 1);
    BlockWrite(Origen, Turno, 1);
    BlockWrite(Origen, Buscar1, 1);
    BlockWrite(Origen, Buscar2, 1);
    BlockWrite(Origen, ClasifNo, 1);
    BlockWrite(Origen, PartidosNo, 1);
    BlockWrite(Origen, NoPaleta, 1);
    BlockWrite(Origen, FadesDelay, 1);
    BlockWrite(Origen, Retardo, 1);
    BlockWrite(Origen, MVel, 1);
    BlockWrite(Origen, Jornada, 1);
    BlockWrite(Origen, NumIco, 1);
    Close(Origen);
  End;

Procedure CargaConfig;
  Var
    Origen              : File;
  Begin
    {$I-}
    Assign(Origen, 'FUTBOL.CFG'); Reset(Origen, 1);
    {$I+}
    If IOResult<>0 Then
      Begin
        Error(11);
      End;
    If FileSize(Origen)<>14 Then Error(12);
    BlockRead(Origen, Preferente, 1);
    BlockRead(Origen, Compara1, 1);
    BlockRead(Origen, Compara2, 1);
    BlockRead(Origen, Turno, 1);
    BlockRead(Origen, Buscar1, 1);
    BlockRead(Origen, Buscar2, 1);
    BlockRead(Origen, ClasifNo, 1);
    BlockRead(Origen, PartidosNo, 1);
    BlockRead(Origen, NoPaleta, 1);
    BlockRead(Origen, FadesDelay, 1);
    BlockRead(Origen, Retardo, 1);
    BlockRead(Origen, MVel, 1);
    BlockRead(Origen, Jornada, 1);
    BlockRead(Origen, NumIco, 1);
    Close(Origen);
  End;

Procedure Marco(X1, Y1, X2, Y2 : Word);
  Var
    Izq, Cen, Der                 : Boolean;
    X, Y, Xa, Ya, Spax, Spay      : Word;
  Procedure Suma;
    Var
      PX, PY, SX, SY              : Word;
      I, C, D                     : Boolean;
    Begin
      FinTemporizacion;
      If LapsoTiempo = Numero(Retardo*60)+'.0' Then
        If NOT Izq Then
        Begin
          cero;
          Apaga;
          SX:=X; Sy:=Y;
          I:=Izq; C:=Cen; D:=Der;
          LeerRaton(X, Y, Izq, Cen, Der);
          Repeat
            LeerRaton(PX, PY, Izq, Cen, Der);
          Until (PX<>X) Or (PY<>Y);
          Izq:=I; Cen:=C; Der:=D;
          PunteroaXY(SX, SY);
          Enciende;
        End;
    End;

  Begin
    LeerRaton(X, Y, Izq, Cen, Der);
    For SpAx:=1 to 100 do ;
    LeerRaton(Xa, Ya, Izq, Cen, Der);
    If (Xa<>X) Or (Ya<>Y) Then Cero;
    Ok := 0;
    LeerRaton(X, Y, Izq, Cen, Der);
    LeerRaton(Xa, Ya, Izq, Cen, Der);
    If (Xa<>X) Or (Ya<>Y) Or Izq Then Cero
    Else Suma;
    If (X > X1) And (Y > Y1-7) And (X < X2) And (Y < Y2) Then
      Begin
        Cero;
        SetColor(1); PunteroOff; Rectangle(X1-3, Y1-3, X2+3, Y2+3); PunteroOn;
        Repeat
          LeerRaton(Xa, Ya, Izq, Cen, Der);
          Spax:=Xa; Spay:=Ya;
          Repeat
            LeerRaton(Xa, Ya, Izq, Cen, Der);
            Suma;
          Until (Xa<>Spax) Or (Ya<>Spay) Or (Izq);
          cero;
        Until (Izq) Or (Xa<X1) Or (Xa>X2) Or (Ya>Y2) Or (Ya<Y1-7);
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
            If NOT ((X > X1) And (Y > Y1-7) And (X < X2) And (Y < Y2)) Then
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
    If T=Equipos[Preferente] Then
      TextoTitulo((((X2-X1) Div 2)-(Y Div 2))+X1, (((Y2-Y1) Div 2)-8) +Y1, T, 4, 1)
    Else
      TextoTitulo((((X2-X1) Div 2)-(Y Div 2))+X1, (((Y2-Y1) Div 2)-8) +Y1, T, 0, 1);
  End;


Function Num(V : String) :  LongInt;
  Var
    E           : Integer;
    A           : LongInt;
  Begin
    Val(V, A, E);
    Num := A;
  End;

Procedure InicializaGraficos;
  Function DetectVGA256 : Integer;
    Var
      DetectedDriver : Integer;
      SuggestedMode  : Integer;
    Begin
      DetectGraph(DetectedDriver, SuggestedMode);
      If (DetectedDriver < 9) Then
        Error(1);
      If (DetectedDriver = VGA) or (DetectedDriver = MCGA) Then
        DetectVGA256 := 0
      Else
        DetectVGA256 := GrError;
    End;
  Var
    GrDriver, GrMode    : Integer;

  Begin
    GrDriver := DetectVGA256;
    GrDriver := InstallUserDriver('SVGA256', @DetectVGA256);
    GrDriver := Detect;
    GrDriver := InstallUserDriver('SVGA256', Nil);
    GrMode   := 2;
    InitGraph(GrDriver,GrMode,'');
    SetGraphMode(GrMode);
  End;

Procedure CargaDatos;
  Var
    Origen             : File;
    Car1, Car2         : Char;
    Jornada, Partido   : Word;

  Begin
{    FillChar(Puntos, SizeOf(Puntos), 0);}
    FillChar(Ganados, SizeOf(Ganados), 0);
    FillChar(Empatados, SizeOf(Empatados), 0);
    FillChar(Perdidos, SizeOf(Perdidos), 0);
    Assign(Origen, 'FUTBOL.DAT'); Reset(Origen, 1);
    If FileSize(Origen)<>2772 Then
      Begin
        Error(5);
      End;
    For Jornada := 1 To Jorn Do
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
          If Resultados[Jornada][Partido][1] = Resultados[Jornada][Partido][2] Then
            Begin
              Inc(Empatados[Encuentros[Jornada][Partido][1]]);
              Inc(Empatados[Encuentros[Jornada][Partido][2]]);
              Inc(CPuntos[Jornada][Encuentros[Jornada][Partido][1]], 1);
              Inc(CPuntos[Jornada][Encuentros[Jornada][Partido][2]], 1);
            End;
          If Resultados[Jornada][Partido][1] > Resultados[Jornada][Partido][2] Then
            Begin
              Inc(Ganados[Encuentros[Jornada][Partido][1]]);
              Inc(Perdidos[Encuentros[Jornada][Partido][2]]);
              Inc(CPuntos[Jornada][Encuentros[Jornada][Partido][1]], 3);
            End;
          If Resultados[Jornada][Partido][2] > Resultados[Jornada][Partido][1] Then
            Begin
              Inc(Ganados[Encuentros[Jornada][Partido][2]]);
              Inc(Perdidos[Encuentros[Jornada][Partido][1]]);
              Inc(CPuntos[Jornada][Encuentros[Jornada][Partido][2]], 3);
            End;
        End;
    Close(Origen);
    CreaClasificaciones;
  End;

Function CadenaDec(Num : Real) : String;
  Var
    Cadena      : String;
    X, Y        : Byte;
  Begin
    Str(Num, Cadena);
    Y:=0;
    If Cadena[17]='1' Then
      Begin
        Insert(' 0,', Cadena, 1);
        Delete(Cadena, 4, 1); Delete(Cadena, 5, 100);
        While Pos('.', Cadena) > 0 Do Cadena[Pos('.', Cadena)] := ',';
        CadenaDec:=Cadena;
        Exit;
      End;
    Delete(Cadena, 5, 100);
    While Pos('.', Cadena) > 0 Do Cadena[Pos('.', Cadena)] := ',';
    CadenaDec:=Cadena;
  End;

Function CadenaPor(Num : Real) : String;
  Var
    Cadena      : String;
    X, Y        : Byte;
  Begin
    Str(Num, Cadena);
    Y:=0;
    If Cadena[17]='1' Then
      Begin
        Insert(',', Cadena, 5);
        Delete(Cadena, 3, 1);
        Delete(Cadena, 6, 100);
        Delete(Cadena, 1, 1);
      End;
    Delete(Cadena, 5, 100);
    While Pos('.', Cadena) > 0 Do Cadena[Pos('.', Cadena)] := ',';
    CadenaPor:=Cadena;
  End;

Procedure Oceano;
  Var
    Paleta1, Paleta2             : Array[0..255] Of Array[1..3] Of Byte;
    Z, R, G, B                   : Byte;
  Begin
    FillChar(Paleta1, SizeOf(Paleta1), 0);
    Paleta2[0][1]:=00 ; Paleta2[0][2]:= 00 ; Paleta2[0][3]:= 00 ;
    Paleta2[1][1]:= 50 ; Paleta2[1][2]:= 60 ; Paleta2[1][3]:= 54 ;
    Paleta2[2][1]:= 10 ; Paleta2[2][2]:= 20 ; Paleta2[2][3]:= 30 ;
    Paleta2[3][1]:= 00 ; Paleta2[3][2]:= 42 ; Paleta2[3][3]:= 42 ;
    Paleta2[4][1]:= 42 ; Paleta2[4][2]:= 00 ; Paleta2[4][3]:= 00 ;
    Paleta2[5][1]:= 42 ; Paleta2[5][2]:= 00 ; Paleta2[5][3]:= 42 ;
    Paleta2[6][1]:= 42 ; Paleta2[6][2]:= 21 ; Paleta2[6][3]:= 00 ;
    Paleta2[7][1]:= 42 ; Paleta2[7][2]:= 42 ; Paleta2[7][3]:= 42 ;
    Paleta2[8][1]:= 21 ; Paleta2[8][2]:= 21 ; Paleta2[8][3]:= 21 ;
    Paleta2[9][1]:= 21 ; Paleta2[9][2]:= 21 ; Paleta2[9][3]:= 63 ;
    Paleta2[10][1]:= 21 ; Paleta2[10][2]:= 63 ; Paleta2[10][3]:= 21 ;
    Paleta2[11][1]:= 51 ; Paleta2[11][2]:= 63 ; Paleta2[11][3]:= 63 ;
    Paleta2[12][1]:= 63 ; Paleta2[12][2]:= 21 ; Paleta2[12][3]:= 21 ;
    Paleta2[13][1]:= 63 ; Paleta2[13][2]:= 21 ; Paleta2[13][3]:= 63 ;
    Paleta2[14][1]:= 63 ; Paleta2[14][2]:= 63 ; Paleta2[14][3]:= 21 ;
    Paleta2[15][1]:= 63 ; Paleta2[15][2]:= 63 ; Paleta2[15][3]:= 63 ;
    For Y:=1 To 63 Do
      Begin
        For Z:=0 To 15 Do
          Begin
            CogeColor(Z, R, G, B);
            If R < Paleta2[Z][1] Then Inc(R) Else If R > Paleta2[Z][1] Then Dec(R);
            If G < Paleta2[Z][2] Then Inc(G) Else If G > Paleta2[Z][2] Then Dec(G);
            If B < Paleta2[Z][3] Then Inc(B) Else If B > Paleta2[Z][3] Then Dec(B);
            PonColor(Z, R, G, B);
          End;
        Case FadesDelay Of
          1 :  Delay(0+2);
          2 :  Delay(2+2);
          3 :  Delay(4+2);
          4 :  Delay(8+2);
        End;
      End;

  End;

Procedure Fuego;
  Var
    Paleta1, Paleta2             : Array[0..255] Of Array[1..3] Of Byte;
    Z, R, G, B                   : Byte;
  Begin
    FillChar(Paleta1, SizeOf(Paleta1), 0);
    Paleta2[0][1]:= 00 ; Paleta2[0][2]:= 00 ; Paleta2[0][3]:= 00 ;
    Paleta2[1][1]:= 60 ; Paleta2[1][2]:= 60 ; Paleta2[1][3]:= 54 ;
    Paleta2[2][1]:= 30 ; Paleta2[2][2]:= 10 ; Paleta2[2][3]:= 10 ;
    Paleta2[3][1]:= 10 ; Paleta2[3][2]:= 42 ; Paleta2[3][3]:= 42 ;
    Paleta2[4][1]:= 52 ; Paleta2[4][2]:= 00 ; Paleta2[4][3]:= 00 ;
    Paleta2[5][1]:= 52 ; Paleta2[5][2]:= 00 ; Paleta2[5][3]:= 42 ;
    Paleta2[6][1]:= 52 ; Paleta2[6][2]:= 21 ; Paleta2[6][3]:= 00 ;
    Paleta2[7][1]:= 52 ; Paleta2[7][2]:= 42 ; Paleta2[7][3]:= 42 ;
    Paleta2[8][1]:= 31 ; Paleta2[8][2]:= 21 ; Paleta2[8][3]:= 21 ;
    Paleta2[9][1]:= 31 ; Paleta2[9][2]:= 21 ; Paleta2[9][3]:= 63 ;
    Paleta2[10][1]:= 31 ; Paleta2[10][2]:= 63 ; Paleta2[10][3]:= 21 ;
    Paleta2[11][1]:= 61 ; Paleta2[11][2]:= 63 ; Paleta2[11][3]:= 63 ;
    Paleta2[12][1]:= 63 ; Paleta2[12][2]:= 21 ; Paleta2[12][3]:= 21 ;
    Paleta2[13][1]:= 63 ; Paleta2[13][2]:= 21 ; Paleta2[13][3]:= 63 ;
    Paleta2[14][1]:= 63 ; Paleta2[14][2]:= 63 ; Paleta2[14][3]:= 21 ;
    Paleta2[15][1]:= 63 ; Paleta2[15][2]:= 63 ; Paleta2[15][3]:= 63 ;
    For Y:=1 To 63 Do
      Begin
        For Z:=0 To 15 Do
          Begin
            CogeColor(Z, R, G, B);
            If R < Paleta2[Z][1] Then Inc(R) Else If R > Paleta2[Z][1] Then Dec(R);
            If G < Paleta2[Z][2] Then Inc(G) Else If G > Paleta2[Z][2] Then Dec(G);
            If B < Paleta2[Z][3] Then Inc(B) Else If B > Paleta2[Z][3] Then Dec(B);
            PonColor(Z, R, G, B);
          End;
        Case FadesDelay Of
          1 :  Delay(0+2);
          2 :  Delay(2+2);
          3 :  Delay(4+2);
          4 :  Delay(8+2);
        End;
      End;
  End;

Procedure Estandar;
  Var
    Paleta1, Paleta2             : Array[0..255] Of Array[1..3] Of Byte;
    Z, R, G, B                   : Byte;
  Begin
    FillChar(Paleta1, SizeOf(Paleta1), 0);
    {
    Paleta2[0][1]:= 00 ; Paleta2[0][2]:= 00 ; Paleta2[0][3]:= 00 ;
    Paleta2[1][1]:= 45 ; Paleta2[1][2]:= 55 ; Paleta2[1][3]:= 55 ;
    Paleta2[2][1]:= 12 ; Paleta2[2][2]:= 32 ; Paleta2[2][3]:= 22 ;
    Paleta2[3][1]:= 20 ; Paleta2[3][2]:= 32 ; Paleta2[3][3]:= 45 ;
    Paleta2[4][1]:= 10 ; Paleta2[4][2]:= 40 ; Paleta2[4][3]:= 30 ;
    Paleta2[5][1]:= 42 ; Paleta2[5][2]:= 00 ; Paleta2[5][3]:= 42 ;
    Paleta2[20][1]:= 42 ; Paleta2[20][2]:= 21 ; Paleta2[20][3]:= 00 ;
    Paleta2[7][1]:= 45 ; Paleta2[7][2]:= 45 ; Paleta2[7][3]:= 45 ;
    Paleta2[56][1]:= 21 ; Paleta2[56][2]:= 21 ; Paleta2[56][3]:= 21 ;
    Paleta2[57][1]:= 21 ; Paleta2[57][2]:= 21 ; Paleta2[57][3]:= 63 ;
    Paleta2[58][1]:= 21 ; Paleta2[58][2]:= 63 ; Paleta2[58][3]:= 21 ;
    Paleta2[59][1]:= 51 ; Paleta2[59][2]:= 63 ; Paleta2[59][3]:= 63 ;
    Paleta2[60][1]:= 00 ; Paleta2[60][2]:= 60 ; Paleta2[60][3]:= 43 ;
    Paleta2[61][1]:= 20 ; Paleta2[61][2]:= 10 ; Paleta2[61][3]:= 63 ;
    Paleta2[62][1]:= 13 ; Paleta2[62][2]:= 63 ; Paleta2[62][3]:= 63 ;
    Paleta2[63][1]:= 63 ; Paleta2[63][2]:= 63 ; Paleta2[63][3]:= 63 ;
    }
    Paleta2[0][1]:= 00 ; Paleta2[0][2]:= 00 ; Paleta2[0][3]:= 00 ;
    Paleta2[1][1]:= 45 ; Paleta2[1][2]:= 55 ; Paleta2[1][3]:= 55 ;
    Paleta2[2][1]:= 12 ; Paleta2[2][2]:= 32 ; Paleta2[2][3]:= 22 ;
    Paleta2[3][1]:= 20 ; Paleta2[3][2]:= 32 ; Paleta2[3][3]:= 45 ;
    Paleta2[4][1]:= 10 ; Paleta2[4][2]:= 40 ; Paleta2[4][3]:= 30 ;
    Paleta2[5][1]:= 42 ; Paleta2[5][2]:= 00 ; Paleta2[5][3]:= 42 ;
    Paleta2[6][1]:= 42 ; Paleta2[6][2]:= 21 ; Paleta2[6][3]:= 00 ;
    Paleta2[7][1]:= 45 ; Paleta2[7][2]:= 45 ; Paleta2[7][3]:= 45 ;
    Paleta2[8][1]:= 21 ; Paleta2[8][2]:= 21 ; Paleta2[8][3]:= 21 ;
    Paleta2[9][1]:= 21 ; Paleta2[9][2]:= 21 ; Paleta2[9][3]:= 63 ;
    Paleta2[10][1]:= 21 ; Paleta2[10][2]:= 63 ; Paleta2[10][3]:= 21 ;
    Paleta2[11][1]:= 51 ; Paleta2[11][2]:= 63 ; Paleta2[11][3]:= 63 ;
    Paleta2[12][1]:= 00 ; Paleta2[12][2]:= 60 ; Paleta2[12][3]:= 43 ;
    Paleta2[13][1]:= 20 ; Paleta2[13][2]:= 10 ; Paleta2[13][3]:= 63 ;
    Paleta2[14][1]:= 13 ; Paleta2[14][2]:= 63 ; Paleta2[14][3]:= 63 ;
    Paleta2[15][1]:= 63 ; Paleta2[15][2]:= 63 ; Paleta2[15][3]:= 63 ;
    For Y:=1 To 63 Do
      Begin
        For Z:=0 To 15 Do
          Begin
            CogeColor(Z, R, G, B);
            If R < Paleta2[Z][1] Then Inc(R) Else If R > Paleta2[Z][1] Then Dec(R);
            If G < Paleta2[Z][2] Then Inc(G) Else If G > Paleta2[Z][2] Then Dec(G);
            If B < Paleta2[Z][3] Then Inc(B) Else If B > Paleta2[Z][3] Then Dec(B);
            PonColor(Z, R, G, B);
          End;
        Case FadesDelay Of
          1 :  Delay(0+2);
          2 :  Delay(2+2);
          3 :  Delay(4+2);
          4 :  Delay(8+2);
        End;
      End;
  End;

Procedure Monocromo;
  Var
    Paleta1, Paleta2             : Array[0..255] Of Array[1..3] Of Byte;
    Z, R, G, B                   : Byte;
  Begin
    FillChar(Paleta1, SizeOf(Paleta1), 0);
    {
    Paleta2[0][1]:=00; Paleta2[0][2]:= 00 ; Paleta2[0][3]:=00;
    Paleta2[1][1]:=55; Paleta2[1][2]:= 55 ; Paleta2[1][3]:=55;
    Paleta2[2][1]:=15; Paleta2[2][2]:= 15 ; Paleta2[2][3]:=15;
    Paleta2[3][1]:=48; Paleta2[3][2]:= 48 ; Paleta2[3][3]:=48;
    Paleta2[4][1]:=25; Paleta2[4][2]:= 25 ; Paleta2[4][3]:=25;
    Paleta2[5][1]:=42; Paleta2[5][2]:= 00 ; Paleta2[5][3]:=42;
    Paleta2[20][1]:=42; Paleta2[20][2]:= 21 ; Paleta2[20][3]:=00;
    Paleta2[7][1]:=42; Paleta2[7][2]:= 42 ; Paleta2[7][3]:=42;
    Paleta2[56][1]:=21; Paleta2[56][2]:= 21 ; Paleta2[56][3]:=21;
    Paleta2[57][1]:=21; Paleta2[57][2]:= 21 ; Paleta2[57][3]:=63;
    Paleta2[58][1]:=62; Paleta2[58][2]:= 62 ; Paleta2[58][3]:=62;
    Paleta2[59][1]:=51; Paleta2[59][2]:= 63 ; Paleta2[59][3]:=63;
    Paleta2[60][1]:=40; Paleta2[60][2]:= 40 ; Paleta2[60][3]:=40;
    Paleta2[61][1]:=20; Paleta2[61][2]:= 20 ; Paleta2[61][3]:=20;
    Paleta2[62][1]:=63; Paleta2[62][2]:= 63 ; Paleta2[62][3]:=63;
    Paleta2[63][1]:=63; Paleta2[63][2]:= 63 ; Paleta2[63][3]:=63;
    }
    Paleta2[0][1]:=00; Paleta2[0][2]:= 00 ; Paleta2[0][3]:=00;
    Paleta2[1][1]:=55; Paleta2[1][2]:= 55 ; Paleta2[1][3]:=55;
    Paleta2[2][1]:=15; Paleta2[2][2]:= 15 ; Paleta2[2][3]:=15;
    Paleta2[3][1]:=48; Paleta2[3][2]:= 48 ; Paleta2[3][3]:=48;
    Paleta2[4][1]:=25; Paleta2[4][2]:= 25 ; Paleta2[4][3]:=25;
    Paleta2[5][1]:=42; Paleta2[5][2]:= 00 ; Paleta2[5][3]:=42;
    Paleta2[6][1]:=42; Paleta2[6][2]:= 21 ; Paleta2[6][3]:=00;
    Paleta2[7][1]:=42; Paleta2[7][2]:= 42 ; Paleta2[7][3]:=42;
    Paleta2[8][1]:=21; Paleta2[8][2]:= 21 ; Paleta2[8][3]:=21;
    Paleta2[9][1]:=21; Paleta2[9][2]:= 21 ; Paleta2[9][3]:=63;
    Paleta2[10][1]:=62; Paleta2[10][2]:= 62 ; Paleta2[10][3]:=62;
    Paleta2[11][1]:=51; Paleta2[11][2]:= 63 ; Paleta2[11][3]:=63;
    Paleta2[12][1]:=40; Paleta2[12][2]:= 40 ; Paleta2[12][3]:=40;
    Paleta2[13][1]:=20; Paleta2[13][2]:= 20 ; Paleta2[13][3]:=20;
    Paleta2[14][1]:=63; Paleta2[14][2]:= 63 ; Paleta2[14][3]:=63;
    Paleta2[15][1]:=63; Paleta2[15][2]:= 63 ; Paleta2[15][3]:=63;
    For Y:=1 To 63 Do
      Begin
        For Z:=0 To 15 Do
          Begin
            CogeColor(Z, R, G, B);
            If R < Paleta2[Z][1] Then Inc(R) Else If R > Paleta2[Z][1] Then Dec(R);
            If G < Paleta2[Z][2] Then Inc(G) Else If G > Paleta2[Z][2] Then Dec(G);
            If B < Paleta2[Z][3] Then Inc(B) Else If B > Paleta2[Z][3] Then Dec(B);
            PonColor(Z, R, G, B);
          End;
        Case FadesDelay Of
          1 :  Delay(0+2);
          2 :  Delay(2+2);
          3 :  Delay(4+2);
          4 :  Delay(8+2);
        End;
      End;
  End;

Function Cadena(V : LongInt) : String;
  Var
    T                           : String;
  Begin
    Str(V, T);
    Cadena:=T;
  End;

Procedure Clasificacion;
  Var
    Y, Z, X, Ja, Eq, G  : Word;
    T                   : Boolean;
  Label
    1;
  Begin
    Ja := ClasifNo;
    T:=TRUE;
    1:
    If T Then
      Begin
        Apaga;
        PunteroOff;
        SetFillStyle(1, 2); Bar(0, 0, 639, 479);
        TextoGrande(0, 20, 'Clasificaci¢n', 1, 0);
        TextoGrande(50, 50, 'Equipo', 1, 1);
        TextoGrande(172, 50, 'Puntos', 1, 1);
        TextoGrande(275, 50, 'P.G', 1, 1);
        TextoGrande(501, 245, 'Jornada', 1, 1);
        TextoGrande(345, 50, 'P.E', 1, 1);
        TextoGrande(415, 50, 'P.P', 1, 1);
        Boton(490, 420, 615, 450, 'Regresar');
        For Y:=0 To 8 Do
          TextoNormal(32, 75+Y*17, Cadena(Y+1), 1, 1);
        For Y:=9 To 21 Do
          TextoNormal(24, 75+Y*17, Cadena(Y+1), 1, 1);
        For Y:=0 To 21 Do
          Begin
            If Odd(Y) Then SetFillStyle(1, 0) Else SetFillStyle(1, 2);
            Bar(50, 75+Y*17, 460, 75+Y*17+17);
          End;
        Boton(490, 270, 615, 300, ' ');
        Boton(490, 340, 615, 370, ' ');
        DibujaIcono(529, 270, Icono2);
        DibujaIcono(529, 340, Icono1);
        SetFillStyle(1, 0); Bar(475, 100, 620, 185);
        SetColor(1); Rectangle(475, 100, 620, 185);
        TextoGrande(480, 80, 'Goles', 1, 1);
        TextoNormal(480, 100, 'en la Liga', 1, 1);
        TextoNormal(480, 140, 'en la Jornada', 1, 1);
        G:=0;
        For Y:=1 To Jorn Do
          For Z:=1 To 11 Do
            For Eq:=1 To 2 Do
              Inc(G, Resultados[Y][Z][Eq]);
        TextoGrande(500, 120, Numero(G), 15, 1);
        PunteroOn;
      End;
    PunteroOff;
    G:=0;
    For Z:=1 To 11 Do
      For Eq:=1 To 2 Do
        Inc(G, Resultados[Ja][Z][Eq]);
    SetFillStyle(1, 0); Bar(500, 160, 600, 180);
    TextoGrande(500, 160, Numero(G), 15, 1);
    FillChar(Ganados, SizeOf(Ganados), 0);
    FillChar(Empatados, SizeOf(Empatados), 0);
    FillChar(Perdidos, SizeOf(Perdidos), 0);
    For Eq:=1 To 22 Do
    For X:=1 To Ja Do
      Begin
        Ya := FALSE;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Eq Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Inc(Ganados[Eq]);
              If Resultados[X][Z][1] = Resultados[X][Z][2] Then Inc(Empatados[Eq]);
              If Resultados[X][Z][1] < Resultados[X][Z][2] Then Inc(Perdidos[Eq]);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Eq Then
              Begin
                If Resultados[X][Z][2] > Resultados[X][Z][1] Then Inc(Ganados[Eq]);
                If Resultados[X][Z][2] = Resultados[X][Z][1] Then Inc(Empatados[Eq]);
                If Resultados[X][Z][2] < Resultados[X][Z][1] Then Inc(Perdidos[Eq]);
              End;
      End;
    SetFillStyle(1, 2);
    Bar(530, 310, 570, 330);
    If Length(Numero(Ja)) = 2 Then
      TextoGrande(536, 310, Numero(Ja), 1, 1);
    If Length(Numero(Ja)) = 1 Then
      TextoGrande(536, 310, '0'+Numero(Ja), 1, 1);
    For Y:=0 To 21 Do
      Begin
        If Odd(Y) Then SetFillStyle(1, 0) Else SetFillStyle(1, 2);
        Bar(50, 75+Y*17, 180, 75+Y*17+16);
        If Clasificaciones[Ja][Y+1]=Preferente Then
          Begin
            TextoTitulo(50, 75+Y*17, Equipos[Clasificaciones[Ja][Y+1]], 12, 1);
            Bar(212, 75+Y*17, 228, 75+Y*17+16);
            TextoNormal(210, 75+Y*17, Numero(CPuntos[Ja][Clasificaciones[Ja][Y+1]]), 12, 1);
            Bar(286, 75+Y*17, 303, 75+Y*17+16);
            TextoNormal(285, 75+Y*17, Numero(Ganados[Clasificaciones[Ja][Y+1]]), 12, 1);
            Bar(356, 75+Y*17, 376, 75+Y*17+16);
            TextoNormal(355, 75+Y*17, Numero(Empatados[Clasificaciones[Ja][Y+1]]), 12, 1);
            Bar(426, 75+Y*17, 443, 75+Y*17+16);
            TextoNormal(425, 75+Y*17, Numero(Perdidos[Clasificaciones[Ja][Y+1]]), 12, 1);
          End
        Else
          Begin
            TextoTitulo(50, 75+Y*17, Equipos[Clasificaciones[Ja][Y+1]], 1, 1);
            Bar(212, 75+Y*17, 228, 75+Y*17+16);
            TextoNormal(210, 75+Y*17, Numero(CPuntos[Ja][Clasificaciones[Ja][Y+1]]), 1, 1);
            Bar(286, 75+Y*17, 303, 75+Y*17+16);
            TextoNormal(285, 75+Y*17, Numero(Ganados[Clasificaciones[Ja][Y+1]]), 1, 1);
            Bar(356, 75+Y*17, 376, 75+Y*17+16);
            TextoNormal(355, 75+Y*17, Numero(Empatados[Clasificaciones[Ja][Y+1]]), 1, 1);
            Bar(426, 75+Y*17, 443, 75+Y*17+16);
            TextoNormal(425, 75+Y*17, Numero(Perdidos[Clasificaciones[Ja][Y+1]]), 1, 1);
          End;
      End;
    Opt := 0;
    PunteroOn;
    If T Then Enciende;
    T:=FALSE;
    Repeat
      Marco(490, 420, 615, 450); If Ok <> 0 Then Opt := 1;
      Marco(490, 270, 615, 300); If Ja > 1 Then If Ok <> 0 Then Opt := 2;
      If (Ja = 1) And (Ok <> 0) Then
        Begin
          PunteroOff;
          Boton(490, 270, 615, 300, ' ');
          DibujaIcono(529, 270, Icono2);
          PunteroOn;
        End;
      Marco(490, 340, 615, 370); If Ja < Jorn Then If Ok <> 0 Then Opt := 3;
      If (Ja = Jorn) And (Ok <> 0) Then
        Begin
          PunteroOff;
          Boton(490, 340, 615, 370, ' ');
          DibujaIcono(529, 340, Icono1);
          PunteroOn;
        End;
    Until Opt <> 0;
    Case Opt Of
      1 : Begin
            ClasifNo:=Ja;
            CargaDatos;
            Exit;
          End;
      2 : Begin
            If Ja > 1 Then
              Begin
                Dec(Ja);
                PunteroOff;
                Boton(490, 270, 615, 300, ' ');
                DibujaIcono(529, 270, Icono2);
                PunteroOn;
              End;
            Goto 1;
          End;
      3 : Begin
            If Ja < Jorn Then
              Begin
                Inc(Ja);
                PunteroOff;
                Boton(490, 340, 615, 370, ' ');
                DibujaIcono(529, 340, Icono1);
                PunteroOn;
              End;
            Goto 1;
          End;
    End;
  End;

Procedure Emparejamientos;
  Label
    1;
  Var
    Equipo, Resultado             : Boolean;
    Partido, Parte                : Byte;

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

Begin


  Apaga;

  SalvaConfig;
  Jornada:=1;
  CargaConfig;

  SetFillStyle(1, 2); Bar(0, 0, 639, 479);
  TextoGrande(10, 20, 'Emparejamientos', 1, 0);
  Boton(500, 440, 630, 470, 'Salir');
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
  Pantalla; PunteroOn; Enciende;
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
          SalvarDatos; SalvaConfig; PunteroOn; Exit;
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

  PunteroOn;Exit;
  End;


Procedure Configurar;
  Var
    Y           : Word;
  Label
    1, 2;
  Begin
    2:
    Apaga;
    PunteroOff;
    SetFillStyle(1, 2); Bar(0, 0, 639, 479);
    TextoGrande(0, 20, 'Configurar', 1, 0);
    TextoGrande(20, 60, 'Paleta de Colores', 1, 1);
    Boton(60, 90, 260, 110, 'Oc‚ano');
    Boton(60, 120, 260, 140, 'Fuego');
    Boton(60, 150, 260, 170, 'Est ndar');
    Boton(60, 180, 260, 200, 'Monocromo');
    TextoGrande(300, 60, 'Velocidad de los fades', 1, 1);
    Boton(340, 90, 540, 110, 'Instantaneo');
    Boton(340, 120, 540, 140, 'R pido');
    Boton(340, 150, 540, 170, 'Normal');
    Boton(340, 180, 540, 200, 'Lento');
    TextoGrande(20, 230, 'Retardo del SalvaPantallas (en minutos)', 1, 1);
    Boton(60, 260, 260, 280, Numero(Retardo));
    TextoGrande(20, 300, 'Velocidad del rat¢n', 1, 1);
    Boton(60, 335, 155, 365, ' '); DibujaIcono(85, 335, Icono2);
    Boton(210, 335, 305, 365, ' '); DibujaIcono(235, 335, Icono1);
    TextoGrande(166, 340, Numero(MVel), 1, 1);
    Boton(500, 420, 625, 450, 'Regresar');
    Boton(310-290, 420, 470-290, 450, 'Emparejamientos');
    Opt := 0;
    Case NoPaleta Of
      1: Begin
           Pulsado(60, 90, 260, 110);
         End;
      2: Begin
           Pulsado(60, 120, 260, 140);
         End;
      3: Begin
           Pulsado(60, 150, 260, 170);
         End;
      4: Begin
           Pulsado(60, 180, 260, 200);
         End;
    End;
    Case FadesDelay Of
      1: Begin
           Pulsado(340, 90, 540, 110);
         End;
      2: Begin
           Pulsado(340, 120, 540, 140);
         End;
      3: Begin
           Pulsado(340, 150, 540, 170);
         End;
      4: Begin
           Pulsado(340, 180, 540, 200);
         End;
    End;
    PunteroOn; Enciende;
    1:
    Opt:=0;
    Repeat
      Marco(500, 420, 625, 450); If Ok <> 0 Then Opt := 1;
      If NoPaleta<>1 Then Begin Marco(60, 90, 260, 110);  If Ok <> 0 Then Opt := 2; End;
      If NoPaleta<>2 Then Begin Marco(60, 120, 260, 140); If Ok <> 0 Then Opt := 3; End;
      If NoPaleta<>3 Then Begin Marco(60, 150, 260, 170); If Ok <> 0 Then Opt := 4; End;
      If NoPaleta<>4 Then Begin Marco(60, 180, 260, 200); If Ok <> 0 Then Opt := 5; End;
      If FadesDelay<>1 Then Begin Marco(340, 90, 540, 110);  If Ok <> 0 Then Opt := 6; End;
      If FadesDelay<>2 Then Begin Marco(340, 120, 540, 140); If Ok <> 0 Then Opt := 7; End;
      If FadesDelay<>3 Then Begin Marco(340, 150, 540, 170); If Ok <> 0 Then Opt := 8; End;
      If FadesDelay<>4 Then Begin Marco(340, 180, 540, 200); If Ok <> 0 Then Opt := 9; End;
      Marco(60, 260, 260, 280);  If Ok <> 0 Then Opt := 10;
      Marco(60, 335, 155, 365);  If Ok <> 0 Then Opt := 11;
      Marco(210, 335, 305, 365); If Ok <> 0 Then Opt := 12;
      Marco(310-290, 420, 470-290, 450); If Ok <> 0 Then Opt := 13;
    Until Opt <> 0;
    Case Opt Of
      1 : Begin
            Exit;
          End;
   2..5 : Begin
            PunteroOff;
            Case NoPaleta Of
              1: Begin
                   Boton(60, 90, 260, 110, 'Oc‚ano');
                   Oceano;
                 End;
              2: Begin
                   Boton(60, 120, 260, 140, 'Fuego');
                   Fuego;
                 End;
              3: Begin
                   Boton(60, 150, 260, 170, 'Est ndar');
                   Estandar;
                 End;
              4: Begin
                   Boton(60, 180, 260, 200, 'Monocromo');
                   MonoCromo;
                 End;
            End;
            PunteroOn;
            NoPaleta:=Opt-1;
            Case NoPaleta Of
              1: Oceano;
              2: Fuego;
              3: Estandar;
              4: MonoCromo;
            End;
            Goto 1;
          End;
   6..9 : Begin
            PunteroOff;
            Case FadesDelay Of
              1: Begin
                   Boton(340, 90, 540, 110, 'Instantaneo');
                 End;
              2: Begin
                   Boton(340, 120, 540, 140, 'R pido');
                 End;
              3: Begin
                   Boton(340, 150, 540, 170, 'Normal');
                 End;
              4: Begin
                   Boton(340, 180, 540, 200, 'Lento');
                 End;
             End;
            PunteroOn;
            FadesDelay:=Opt-5;
            Goto 1;
          End;
     10 : Begin
            PunteroOff;
            For Y:=1 To 9 Do
              Boton(320, 240+Y*19, 350, 255+Y*19, Numero(Y));
            PunteroOn;
            Opt:=0;
            RangoColumna(310, 355);
            RangoFila(247, 430);
            Repeat
              For Y:=1 To 9 Do
                Begin
                  Marco(320, 240+Y*19, 350, 255+Y*19);
                  If Ok<>0 Then Opt:=Y;
                End;
            Until Opt<>0;
            Case Opt Of
              1..9 : Begin
                       PunteroOff;
                       Boton(60, 260, 260, 280, Numero(Retardo));
                       SetFillStyle(1, 2);
                       Bar(310, 247, 355, 430);
                       Retardo:=Opt;
                       Boton(60, 260, 260, 280, Numero(Retardo));
                       PunteroOn;
                     End;
              End;
            RangoColumna(0, 640);
            RangoFila(0, 480);
            Goto 1;
          End;
     11 : Begin
            PunteroOff;
            If MVel > 10 Then
              Begin
                Dec(MVel, 5);
                SetFillStyle(1, 2); Bar(160, 330, 200, 360);
                TextoGrande(166, 340, Numero(MVel), 1, 1);
              End;
            Boton(60, 335, 155, 365, ' '); DibujaIcono(85, 335, Icono2);
            MouseVel(MVel);
            PunteroOn;
            Goto 1;
          End;
     12 : Begin
            PunteroOff;
            If MVel < 95 Then
              Begin
                Inc(MVel, 5);
                SetFillStyle(1, 2); Bar(160, 330, 200, 360);
                TextoGrande(166, 340, Numero(MVel), 1, 1);
              End;
            Boton(210, 335, 305, 365, ' '); DibujaIcono(235, 335, Icono1);
            MouseVel(MVel);
            PunteroOn;
            Goto 1;
          End;
     13 : Begin
            PunteroOff;
            Emparejamientos;
            PunteroOn;
            Goto 2;
          End;
    End;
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

Procedure CuadroResultados;
  Var
    A, B, C             : Word;
  Const
    Z                   = 20;
  Begin
    Apaga;
    PunteroOff;
    SetFillStyle(1, 2); Bar(0, 0, 639, 479);
    TextoGrande(0, 20, 'Resultados', 1, 0);
    For Y:=1 To 22 Do
      Begin
        If Y MOD 4 = 0 Then SetFillStyle(1, 0);
        If Y MOD 4 = 0 Then Bar(Z+Y*21+87, 45, Z+Y*21+83+21, 408);
        If Y=Preferente Then
          Begin
            SetFillStyle(1, 4); Bar(Z+Y*21+87, 43, Z+Y*21+83+21, 408);
          End;
      End;
    For Y:=1 To 22 Do
      Begin
        If Y MOD 4 = 0 Then SetFillStyle(1, 0);
        If Y MOD 4 = 0 Then Bar(Z+14, Y*13+108, Z+573, Y*13+105+12);
        If Y=Preferente Then
          Begin
            SetFillStyle(1, 4); Bar(Z+14, Y*13+108, Z+573, Y*13+105+12);
          End;
      End;
    For Y:=1 To 22 Do
      If Y=Preferente Then
        TextoEnanas(Z+23, Y*13+100, Equipos[Y], 1, 1)
      Else
        TextoEnanas(Z+23, Y*13+100, Equipos[Y], 15, 1);
    For Y:=1 To 22 Do
      If Y=Preferente Then
        TextoEnanas(Z+Y*21+83, 46, Equipos[Y], 1, 2)
      Else
        TextoEnanas(Z+Y*21+83, 46, Equipos[Y], 15, 2);
    For A:=1 To Jorn Do
      For B:=1 To 11 Do
        Begin
          If (Resultados[A][B][1]=1) And (Resultados[A][B][1] = 1) Then
          TextoEnanas(Z+114+Encuentros[A][B][2]*21-21, 114+Encuentros[A][B][1]*13-13,
            Numero(Resultados[A][B][1])+'-'+Numero(Resultados[A][B][2]), 15, 1)
          Else
          TextoEnanas(Z+113+Encuentros[A][B][2]*21-21, 114+Encuentros[A][B][1]*13-13,
            Numero(Resultados[A][B][1])+'-'+Numero(Resultados[A][B][2]), 15, 1);
        End;
    Boton(500, 430, 625, 460, 'Regresar');
    PunteroOn;
    Enciende;
    Opt:=0;
    Repeat
      Marco(500, 430, 625, 460); If Ok <> 0 Then Opt:=1;
    Until Opt<>0;
    Case Opt Of
      1 : Begin
            PunteroOn;
            Exit;
          End;
    End;
  End;

Procedure Partidos;
  Var
    Y           : Word;
    JornadaP    : Byte;
    Tecla       : Char;
    Partido,
    Parte       : Byte;

  Label
    1, 2, 3;

  Procedure Buscar;
    Procedure Marco2(X1, Y1, X2, Y2 : Word);
      Var
        Izq, Cen, Der                 : Boolean;
        X, Y, Xa, Ya, Spax, Spay, ax, ay: Word;
      Procedure Suma;
        Var
          PX, PY, SX, SY              : Word;
          I, C, D                     : Boolean;
         Begin
      fintemporizacion;

      If LapsoTiempo = Numero(Retardo*60)+'.0' Then
      If NOT Izq Then
        Begin
          cero;
          SX:=X; Sy:=Y; I:=Izq; C:=Cen; D:=Der;
          Apaga;
          LeerRaton(X, Y, Izq, Cen, Der);
          Repeat
            LeerRaton(PX, PY, Izq, Cen, Der);
          Until (PX<>X) Or (PY<>Y);
          Izq:=I; Cen:=C; Der:=D;
          PunteroaXY(SX, SY);
          Enciende;
        End;
      End;
      Begin
        leerraton(x, y, izq, cen, der);
        for spax:=1 to 100 do ;
        LeerRaton(Xa, Ya, Izq, Cen, Der);
        if (xa<>X) or (Ya<>y) then cero;
        Ok := 0;
        LeerRaton(X, Y, Izq, Cen, Der);
        Suma;
        If (X > X1) And (Y > Y1-4) And (X < X2) And (Y < Y2) Then
          Begin
          cero;
            SetColor(1); PunteroOff; Rectangle(X1-3, Y1-3, X2+3, Y2+3); PunteroOn;
            Repeat
              LeerRaton(Xa, Ya, Izq, Cen, Der);
              repeat
                leerraton(ax, ay, izq, cen, deR);
                suma;
              until (ax<>xa) or (ay<>ya) Or (Izq);
              Cero;
              Suma;
            Until (Izq) Or (Xa<X1) Or (Xa>X2) Or (Ya>Y2) Or (Ya<Y1-4);
          cero;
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
                If NOT ((X > X1) And (Y > Y1-4) And (X < X2) And (Y < Y2)) Then
                  Begin
                    PunteroOff;
                    SetColor(08);
                    Line(X1, Y1, X2, Y1);
                    Line(X1, Y1, X1, Y2);
                    SetColor(15);
                    Line(X2, Y1, X2, Y2);
                    Line(X1, Y2, X2, Y2);
                    PunteroOn;
                    Ok:=0;
                    Exit;
                  End;
              End;
          End;
      End;
    Label
      1;
    Var
      Y, P1, P2, X              : Word;
    Begin
      Apaga;
      PunteroOff;
      SetFillStyle(1, 2); Bar(0, 0, 640, 480);
      TextoGrande(0, 20, 'Buscar un Partido', 1, 0);
      For Y:=1 To 22 Do
        Begin
          Boton(20, Y*18+35, 180, Y*18+49, #1+Equipos[Y]+#1);
          Boton(200, Y*18+35, 360, Y*18+49, #1+Equipos[Y]+#1);
        End;
      Boton(500, 420, 625, 450, 'Regresar');
      SetFillStyle(1, 0); Bar(385, 60, 620, 135);
      SetColor(1); Rectangle(385, 60, 620, 135);
      P1 := Buscar1; P2 := Buscar2;
      Pulsado(200, P2*18+35, 360, P2*18+49);
      Pulsado(20, P1*18+35, 180, P1*18+49);
      TextoGrande(390, 90, 'Jornada', 1, 1);
      TextoGrande(390, 110, 'Resultado', 1, 1);
      PunteroOn; Enciende;
      If (P1 <> 0) And (P2 <> 0) Then
        Begin
          PunteroOff;
          SetFillStyle(1, 0); Bar(390, 68, 605, 88);
          Bar(500, 90, 535, 110);
          TextoNormal(390, 70, Equipos[P1]+'-'+Equipos[P2], 1, 1);
          PunteroOn;
          For Y:=1 To 42 Do
            Begin
              For Opt := 1 To 11 Do
                If (Encuentros[Y][Opt][1]=P1) And (Encuentros[Y][Opt][2]=P2) Then
                  Begin
                    PunteroOff;
                    TextoGrande(500, 90, Numero(Y), 1, 1);
                    For Y:=1 To 42 Do
                       Begin
                         For Opt := 1 To 11 Do
                         If (Encuentros[Y][Opt][1]=P1) And (Encuentros[Y][Opt][2]=P2) Then
                           Begin
                             PunteroOff;
                             TextoGrande(500, 90, Numero(Y), 15, 1);
                             If Y<=Jorn Then
                               Begin
                                 For X:=1 To 11 Do
                                   If Encuentros[Y][X][1]=P1 Then
                            TextoGrande(530, 110, Numero(Resultados[Y][X][P1])+'-'+Numero(Resultados[Y][X][P2]), 15, 1);
                               End
                             Else
                               TextoGrande(530, 110, '--', 15, 1);
                             PunteroOn;
                           End;
                         End;
                    PunteroOn;
                  End;
            End;
        End;
      1:
      Opt:=0;
      Repeat
        Marco(500, 420, 625, 450); If Ok <> 0 Then Opt:=1;
        For Y:=1 To 22 Do
          Begin
            If Y=P1 Then Marco2(20, Y*18+35, 180, Y*18+48)
            Else Marco(20, Y*18+35, 180, Y*18+49);
            If Ok <> 0 Then Opt:=Y+1;
            If Y=P2 Then Marco2(200, Y*18+35, 360, Y*18+48)
            Else Marco(200, Y*18+35, 360, Y*18+49);
            If Ok <> 0 Then Opt:=Y+23;
          End;
      Until Opt<>0;
      Case Opt Of
        1: Begin
             Buscar1:=P1; Buscar2:=P2;
             Exit;
           End;
        2..23: Begin
                 If Opt-1 = P2 Then
                   Begin
                     PunteroOff;
                     Boton(20, (Opt-1)*18+35, 180, (Opt-1)*18+49, #1+Equipos[Opt-1]+#1);
                     PunteroOn;
                     Goto 1;
                   End;
                 If (Opt-1<>P1) Then
                   Begin
                     PunteroOff;
                     Boton(20, (P1)*18+35, 180, (P1)*18+49, #1+Equipos[P1]+#1);
                     PunteroOn;
                     P1:=Opt-1;
                     If (P1 <> 0) And (P2 <> 0) Then
                       Begin
                         PunteroOff;
                         SetFillStyle(1, 0); Bar(390, 68, 605, 88);
                         Bar(500, 90, 535, 110);
                         Bar(530, 110, 567, 130);
                         TextoNormal(390, 70, Equipos[P1]+'-'+Equipos[P2], 1, 1);
                         For Y:=1 To 42 Do
                           Begin
                             For Opt := 1 To 11 Do
                             If (Encuentros[Y][Opt][1]=P1) And (Encuentros[Y][Opt][2]=P2) Then
                               Begin
                                 PunteroOff;
                                 TextoGrande(500, 90, Numero(Y), 15, 1);
                                 If Y<=Jorn Then
                                   Begin
                                     For X:=1 To 11 Do
                                       If Encuentros[Y][X][1]=P1 Then
                                TextoGrande(530, 110, Numero(Resultados[Y][X][1])+'-'+Numero(Resultados[Y][X][2]), 15, 1);
                                   End
                                 Else
                                  TextoGrande(530, 110, '--', 15, 1);
                                  PunteroOn;
                               End;
                            End;
                         PunteroOn;
                        End;
                     Goto 1;
                   End;
                 Goto 1;
               End;
       24..45: Begin
                 If Opt-23 = P1 Then
                   Begin
                     PunteroOff;
                     Boton(200, (Opt-23)*18+35, 360, (Opt-23)*18+49, #1+Equipos[Opt-23]+#1);
                     PunteroOn;
                     Goto 1;
                   End;
                 If (Opt-23<>P2) Then
                   Begin
                     PunteroOff;
                     Boton(200, (P2)*18+35, 360, (P2)*18+49, #1+Equipos[P2]+#1);
                     PunteroOn;
                     P2:=Opt-23;
                     If (P1 <> 0) And (P2 <> 0) Then
                       Begin
                         PunteroOff;
                         SetFillStyle(1, 0); Bar(390, 68, 605, 88);
                         Bar(500, 90, 535, 110);
                         Bar(530, 110, 567, 130);
                         TextoNormal(390, 70, Equipos[P1]+'-'+Equipos[P2], 1, 1);
                         For Y:=1 To 42 Do
                           Begin
                             For Opt := 1 To 11 Do
                             If (Encuentros[Y][Opt][1]=P1) And (Encuentros[Y][Opt][2]=P2) Then
                               Begin
                                 PunteroOff;
                                 TextoGrande(500, 90, Numero(Y), 15, 1);
                                 If Y<=Jorn Then
                                   Begin
                                     For X:=1 To 11 Do
                                       If Encuentros[Y][X][1]=P1 Then
                                TextoGrande(530, 110, Numero(Resultados[Y][X][1])+'-'+Numero(Resultados[Y][X][2]), 15, 1);
                                   End
                                 Else
                                   TextoGrande(530, 110, '--', 15, 1);
                                 PunteroOn;
                               End;
                            End;
                         PunteroOn;
                        End;
                     Goto 1;
                   End;
                 Goto 1;
               End;
      End;
    End;
  Var
    T            : Boolean;

  Begin

    3:

    Apaga;
    JornadaP := PartidosNo;
    If JornadaP = 0 Then Jornada := 1;
    PunteroOff;
    SetFillStyle(1, 2); Bar(0, 0, 639, 479);
    TextoGrande(0, 20, 'Partidos', 1, 0);
    Boton(500, 420, 625, 450, 'Regresar');
    Boton(350, 420, 475, 450, 'Buscar');
    Boton(200, 420, 325, 450, 'Resultados');
    TextoGrande(50, 60, 'Jornada', 1, 1);
    T:=TRUE;
    Boton(200, 55, 280, 85, ' ');
    Boton(360, 55, 440, 85, ' ');
    DibujaIcono(220, 54, Icono2);
    DibujaIcono(380, 54, Icono1);

    1:

    If JornadaP < 10 Then TextoGrande(302, 60, '0'+Numero(JornadaP), 1, 1)
    Else TextoGrande(302, 60, Numero(JornadaP), 1, 1);
    For Y:=1 To 11 Do
      Begin
        If Odd(Y) Then SetFillStyle(1, 2) Else SetFillStyle(1, 0);
        Bar(210, 97+(Y-2)*25+25, 350, 96+(Y-2)*25+50);
        Bar(45, 97+Y*25, 200, 96+Y*25+25);
        If Encuentros[JornadaP][Y][1] = Preferente Then
          TextoTitulo(50, 100+Y*25, Equipos[Encuentros[JornadaP][Y][1]], 12, 1)
        Else
          TextoTitulo(50, 100+Y*25, Equipos[Encuentros[JornadaP][Y][1]], 1, 1);
      End;
    SetFillStyle(1, 0); Bar(210, 97+10*25+25, 350, 96+10*25+50);

    For Y:=1 To 11 Do
      Begin
        If Encuentros[JornadaP][Y][2] = Preferente Then
          TextoTitulo(220, 100+Y*25, Equipos[Encuentros[JornadaP][Y][2]], 12, 1)
        Else
          TextoTitulo(220, 100+Y*25, Equipos[Encuentros[JornadaP][Y][2]], 1, 1);
      End;

    SetColor(1);
    For Y:=1 To 11 Do Boton(410, 100+Y*25-2, 440, 100+Y*25+20-2, ' ');
    For Y:=1 To 11 Do Boton(360, 100+Y*25-2, 390, 100+Y*25+20-2, ' ');
    For Y:=1 To 11 Do TextoGrande(370-3, 101+Y*25-2, Numero(Resultados[JornadaP][Y][1]), 0, 1);
    For Y:=1 To 11 Do TextoGrande(420-3, 101+Y*25-2, Numero(Resultados[JornadaP][Y][2]), 0, 1);
    If T Then Enciende; T:=FALSE;

    2:

    Opt := 0;
    PunteroOn;
    Repeat
      Marco(500, 420, 625, 450); If Ok <> 0 Then Opt := 1;
      Marco(200, 55, 280, 85);{ If JornadaP > 1 Then }If Ok <> 0 Then Opt := 2;
      Marco(360, 55, 440, 85);{ If JornadaP < 42 Then }If Ok <> 0 Then Opt := 3;
      Marco(350, 420, 475, 450); If Ok <> 0 Then Opt := 26;
      For Y:=1 To 11 Do
        Begin
          Marco(410, 100+Y*25-2, 440, 100+Y*25+20-2); If Ok <> 0 Then Opt := Y+3;
          Marco(360, 100+Y*25-2, 390, 100+Y*25+20-2); If Ok <> 0 Then Opt := Y+14;
        End;
      Marco(200, 420, 325, 450); If Ok <> 0 Then Opt := 27;
    Until Opt <> 0;
    Case Opt Of
      2 : Begin
            If JornadaP = 1 Then
              Begin
                PunteroOff;
                Boton(200, 55, 280, 85, ' ');
                DibujaIcono(220, 54, Icono2);
                PunteroOn;
                Goto 2;
              End;
            If JornadaP > 1 Then
              Begin
                Dec(JornadaP);
                PunteroOff;
                Boton(200, 55, 280, 85, ' ');
                DibujaIcono(220, 54, Icono2);
                PunteroOn;
              End;
            PunteroOff; SetFillStyle(1, 2); Bar(295, 60, 342, 80);
            Goto 1;
          End;
      3 : Begin
            If JornadaP = ActHasta Then
              Begin
                PunteroOff;
                Boton(360, 55, 440, 85, ' ');
                DibujaIcono(380, 54, Icono1);
                PunteroOn;
                Goto 2;
              End;
            If JornadaP < ActHasta Then
              Begin
                PunteroOff;
                Boton(360, 55, 440, 85, ' ');
                DibujaIcono(380, 54, Icono1);
                Inc(JornadaP);
                PunteroOn;
              End;
            PunteroOff; SetFillStyle(1, 2); Bar(295, 60, 342, 80);
            Goto 1;
          End;
  4..25 : Begin
            If (Opt>=4) And (Opt<=14) Then
              Begin
                Partido := Opt-3;
                Parte := 2;
                RangoColumna(460, 515);
                RangoFila(120, 380);
                PunteroOff;
                For Y:=0 To 9 Do
                  Boton(470, 110+(Y+1)*25-2, 510, 110+(Y+1)*25+20-2, Numero(Y));
                PunteroOn;
                Opt := 0;
                Repeat
                  For Y:=0 To 9 Do
                    Begin
                      Marco(470, 110+(Y+1)*25-2, 510, 110+(Y+1)*25+20-2);
                      If Ok <> 0 Then Opt:=Y+1;
                    End;
                Until Opt <> 0;
                RangoColumna(0, 640);
                RangoFila(0, 480);
                PunteroOff;
                SetFillStyle(1, 2); Bar(460, 120, 520, 380);
                Resultados[JornadaP][Partido][Parte]:=Opt-1;
                Boton(410, 100+Partido*25-2, 440, 100+Partido*25+20-2, ' ');
                TextoGrande(420-3, 101+Partido*25-2, Numero(Resultados[JornadaP][Partido][2]), 0, 1);
                PunteroOn;
                Goto 2;
              End;
            If (Opt>=15) And (Opt<=25) Then
              Begin
                Partido := Opt-14;
                Parte := 1;
                RangoColumna(460, 520);
                RangoFila(120, 380);
                PunteroOff;
                For Y:=0 To 9 Do
                  Begin
                    Boton(470, 110+(Y+1)*25-2, 510, 110+(Y+1)*25+20-2, Numero(Y));
                  End;
                PunteroOn;
                Opt := 0;
                Repeat
                  For Y:=0 To 9 Do
                    Begin
                      Marco(470, 110+(Y+1)*25-2, 510, 110+(Y+1)*25+20-2);
                      If Ok <> 0 Then Opt:=Y+1;
                    End;
                Until Opt <> 0;
                PunteroOff;
                RangoColumna(0, 640);
                RangoFila(0, 480);
                SetFillStyle(1, 2); Bar(460, 120, 520, 380);
                Resultados[JornadaP][Partido][Parte]:=Opt-1;
                Boton(360, 100+Partido*25-2, 390, 100+Partido*25+20-2, ' ');
                TextoGrande(370-3, 101+Partido*25-2, Numero(Resultados[JornadaP][Partido][1]), 0, 1);
                PunteroOn;
                Goto 2;
              End;
          End;
     26 : Begin
            Buscar;
            Goto 3;
          End;
     27 : Begin
            CuadroResultados;
            Goto 3;
          End;
    End;
    SalvarDatos;
    CargaDatos;
    YA:=FALSE;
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
    CargaDatos;
    PartidosNo:=JornadaP;
    SalvaConfig;
  End;

Procedure Estadisticas;
  Var
    Y, Eq       : Word;

  Label
    1;

  Procedure Trayectorias(Equipo : Byte);
    Var
      Y, X, Z   : Word;
      Ya        : Boolean;
      YAnt      : Word;
    Begin
      Apaga;
      PunteroOff;
      SetFillStyle(1, 2); Bar(0, 0, 640, 480);
      Boton(460, 430, 620, 460, 'Regresar');
      TextoGrande(0, 20, 'Trayectoria del '+Equipos[Eq], 1, 0);
      SetColor(1);
      Line(30, 410, 618, 410);
      Line(30, 410, 30, 33);
      For Y:=1 To 41 Do Line(30+Y*14, 410, 30+Y*14, 413);
      For Y:=1 To 1 Do TextoEnanas(32+Y*14-14, 408, Numero(Y), 1, 1);
      For Y:=2 To 9 Do TextoEnanas(31+Y*14-14, 408, Numero(Y), 1, 1);
      For Y:=10 To 42 Do TextoEnanas(29+Y*14-14, 408, Numero(Y), 1, 1);
      TextoEnanas(35, 418, 'Jornada', 1, 1);
      TextoEnanas(2, 355, 'Puntos', 1, 2);
      For Y:=1 To 126 Do Line(27, Y*3+30, 30, Y*3+30);
      Y := 409;
      Enciende;
      PunteroOn;

      For X:=1 To Jorn Do
        Begin
          Ya := FALSE;
          YAnt:=Y;
          For Z:=1 To 11 Do
            If Encuentros[X][Z][1]=Eq Then
              Begin
                If Resultados[X][Z][1] > Resultados[X][Z][2] Then Dec(Y, 3*3);
                If Resultados[X][Z][1] = Resultados[X][Z][2] Then Dec(Y, 1*3);
                Ya := TRUE;
              End;
          If NOT Ya Then
            For Z:=1 To 11 Do
              If Encuentros[X][Z][2]=Eq Then
                Begin
                  If Resultados[X][Z][2] > Resultados[X][Z][1] Then Dec(Y, 3*3);
                  If Resultados[X][Z][2] = Resultados[X][Z][1] Then Dec(Y, 1*3);
                End;
          PunteroOff;
          SetColor(3);
          Line(31+X*14, Y, 31+X*14, 409);
          SetColor(12);
          Line(30+(X-1)*14, YAnt, 30+X*14, Y);
          PunteroOn;
          Delay(15);
        End;


      {-
      Y:=205;

      For X:=1 To Jorn Do
        Begin
          Ya := FALSE;
          YAnt:=Y;
          For Z:=1 To 11 Do
            If Encuentros[X][Z][1]=Eq Then
              Begin
                If Resultados[X][Z][1] > Resultados[X][Z][2] Then Dec(Y, 3*3);
                If Resultados[X][Z][1] < Resultados[X][Z][2] Then Inc(Y, 3*3);
                Ya := TRUE;
              End;
          If NOT Ya Then
            For Z:=1 To 11 Do
              If Encuentros[X][Z][2]=Eq Then
                Begin
                  If Resultados[X][Z][2] > Resultados[X][Z][1] Then Dec(Y, 3*3);
                  If Resultados[X][Z][2] < Resultados[X][Z][1] Then Inc(Y, 3*3);
                End;
          PunteroOff;
          SetColor(3);
          Line(31+X*14, Y, 31+X*14, 409);
          SetColor(12);
          Line(30+(X-1)*14, YAnt, 30+X*14, Y);
          PunteroOn;
          Delay(15);
        End;


      -}
      Opt := 0;
      Repeat
        Marco(460, 430, 620, 460); If Ok <> 0 Then Opt:=1;
      Until Opt <> 0;
    End;

  Procedure Goles(Equipo : Byte);
    Var
      Y, X, Z      : Word;
      Ya           : Boolean;
      YAnt, Y1, Y2 : Word;
      Fa, Co       : Word;
    Begin
      Apaga;
      PunteroOff;
      SetFillStyle(1, 2); Bar(0, 0, 640, 480);
      Boton(460, 430, 620, 460, 'Regresar');
      TextoGrande(0, 20, 'Goles del '+Equipos[Eq], 1, 0);
      SetColor(1);
      Line(30, 410, 618-14, 410);
      Line(30, 410, 30, 78);
      For Y:=1 To 41 Do Line(30+Y*14, 410, 30+Y*14, 413);
      For Y:=1 To 9 Do Line(27, Y*37+40, 30, Y*37+40);
      For Y:=1 To 10 Do TextoEnanas(23, Y*37+29, Numero(9-Y+1), 1, 1);
      For Y:=1 To 1 Do TextoEnanas(32+Y*14-14, 408, Numero(Y), 1, 1);
      For Y:=2 To 9 Do TextoEnanas(31+Y*14-14, 408, Numero(Y), 1, 1);
      For Y:=10 To 42 Do TextoEnanas(29+Y*14-14, 408, Numero(Y), 1, 1);
      TextoEnanas(35, 418, 'Jornada', 1, 1);
      TextoEnanas(2, 355, 'Goles', 1, 2);
      SetColor(12);
      Y := 409;
      Yant := 409;
      SetFillSTyle(1, 10); Bar(130, 440, 140, 450);
      SetFillSTyle(1, 12); Bar(130, 460, 140, 470);
      SetColor(0); Rectangle(130, 440, 140, 450);
      SetColor(0); Rectangle(130, 460, 140, 470);
      TextoNormal(160, 435, 'Goles a favor', 1, 1);
      TextoNormal(160, 455, 'Goles en contra', 1, 1);
      Fa := 0; Co := 0;
      For X:=1 To Jorn Do
        Begin
          Y1 := Y;
          Y2 := Yant;
          Ya := FALSE;
          For Z:=1 To 11 Do
            If Encuentros[X][Z][1]=Eq Then
              Begin
                Y := 409-(Resultados[X][Z][1]*37);
                Yant := 409-(Resultados[X][Z][2]*37);
                Inc(Fa, Resultados[X][Z][1]);
                Inc(Co, Resultados[X][Z][2]);
                Ya := TRUE;
              End;
          If NOT Ya Then
            For Z:=1 To 11 Do
              If Encuentros[X][Z][2]=Eq Then
                Begin
                  Y := 409-(Resultados[X][Z][2]*37);
                  Yant := 409-(Resultados[X][Z][1]*37);
                  Inc(Fa, Resultados[X][Z][2]);
                  Inc(Co, Resultados[X][Z][1]);
                End;
          If X > 1 Then
            Begin
              SetFillStyle(1, 10);
              Bar(31+(X-2)*14, 409, 22+(X-1)*14, Y);
              SetFillStyle(1, 12);
              Bar(1+37+(X-2)*14, 409, 1+28+(X-1)*14, Yant);
            End;
        End;
      TextoGrande(90, 435, Numero(Fa), 1, 1);
      TextoGrande(90, 455, Numero(Co), 1, 1);
      PunteroOn;
      Enciende;
      Opt := 0;
      Repeat
        Marco(460, 430, 620, 460); If Ok <> 0 Then Opt:=1;
      Until Opt <> 0;
    End;

  Procedure Puestos(Equipo : Byte);
    Var
      Y, A, B, C, D, X, Z : Word;
      Orden               : Array[1..22] Of Byte;
      Puesto              : Array[1..42] Of Byte;
      Lugar               : Array[1..42] Of Byte;
      Clasif              : Array[1..42] Of Array[1..22] Of Byte;
      Marcados, Encajados : Array[1..22] Of Byte;
    Begin
      Apaga;
      PunteroOff;
      SetFillStyle(1, 2); Bar(0, 0, 640, 480);
      Boton(460, 430, 620, 460, 'Regresar');
      TextoGrande(0, 20, 'Evoluci¢n del '+Equipos[Eq], 1, 0);
      SetColor(3);
      For Y:=1 To 22 Do Line(31, Y+58+Y*15, 45+41*14, Y+58+Y*15);
      SetColor(1);
      Line(30, 410, 618, 410);
      Line(30, 410, 30, 75);
      For Y:=1 To 41 Do Line(31+Y*14, 410, 31+Y*14, 413);
      For Y:=1 To 22 Do Line(27, Y*16+58, 30, Y*16+58);
      For Y:=1 To 1 Do TextoEnanas(32+Y*14-14, 408, Numero(Y), 1, 1);
      For Y:=2 To 9 Do TextoEnanas(31+Y*14-14, 408, Numero(Y), 1, 1);
      For Y:=10 To 42 Do TextoEnanas(29+Y*14-14, 408, Numero(Y), 1, 1);
      For Y:=1 To 9 Do TextoEnanas(23, Y*16+47, Numero(Y), 1, 1);
      For Y:=10 To 22 Do TextoEnanas(19, Y*16+47, Numero(Y), 1, 1);
      TextoEnanas(35, 418, 'Jornada', 1, 1);
      TextoEnanas(-4, 355, 'Puestos', 1, 2);
      For Y:=1 To Jorn-1 Do
        Begin
          PunteroOff;
          SetColor(3);
          For Z:=1 To 22 Do
            If Clasificaciones[Y][Z]=Equipo Then X:=Z;
          For Z:=1 To 22 Do
            If Clasificaciones[Y+1][Z]=Equipo Then D:=Z;
          Line(31+Y*14, D*16+57, 31+Y*14, 409);
          SetColor(12);
          Line(Y*14+31-14, X*16+57, Y*14+31, D*16+57);
          PunteroOn;
          Delay(15);
        End;
      PunteroOn; Enciende;
      Opt := 0;
      Repeat
        Marco(460, 430, 620, 460); If Ok <> 0 Then Opt:=1;
      Until Opt <> 0;
    End;

  Begin

    1:

    Apaga;
    PunteroOff;
    SetFillStyle(1, 2); Bar(0, 0, 639, 479);
    TextoGrande(0, 20, 'Estad¡sticas', 1, 0);

    For Y:=1 To 11 Do Boton(30, 40+Y*30, 200, 40+Y*30+25, Equipos[Y]);
    For Y:=1 To 11 Do Boton(230, 40+Y*30, 400, 40+Y*30+25, Equipos[Y+11]);
    SetColor(0); Line(430, 50, 430, 470);

    Boton(460, 150, 620, 180, 'Trayectoria');
    Boton(460, 200, 620, 230, 'Goles');
    Boton(460, 250, 620, 280, 'Puestos');
    Boton(230, 430, 400, 460, 'Regresar');
    Opt := 0;
    PunteroOn;
    RangoColumna(0, 430);
    Enciende;
    Repeat
      Marco(230, 430, 400, 460); If Ok <> 0 Then Opt := 27;
      For Y:=1 To 11 Do
        Begin
          Marco(30, 40+Y*30, 200, 40+Y*30+25);
          If Ok <> 0 Then
            Begin
              Opt := Y+4;
              Eq:=Y;
            End;
          Marco(230, 40+Y*30, 400, 40+Y*30+25);
          If Ok <> 0 Then
            Begin
              Opt := Y+15;
              Eq:=Y+11;
            End;
        End;
    Until Opt <> 0;
    RangoColumna(0, 640);
    RangoFila(0, 480);
    Case Opt Of
      27 : Exit;
    End;
    RangoColumna(430, 640);
    PunteroOff;
    SetFillStyle(1, 2); Bar(229, 429, 401, 461);
    Boton(460, 430, 620, 460, 'Regresar');
    PunteroOn;
    Opt := 0;
    Repeat
      Marco(460, 430, 620, 460); If Ok <> 0 Then Opt := 1;
      Marco(460, 150, 620, 180); If Ok <> 0 Then Opt := 2;
      Marco(460, 200, 620, 230); If Ok <> 0 Then Opt := 3;
      Marco(460, 250, 620, 280); If Ok <> 0 Then Opt := 4;
    Until Opt <> 0;
    RangoColumna(0, 640);
    Case Opt Of
      1 : Begin
          End;
     27 : Begin
          End;
      2 : Begin
            Trayectorias(Eq);
            Goto 1;
          End;
      3 : Begin
            Goles(Eq);
            Goto 1;
          End;
      4 : Begin
            Puestos(Eq);
            Goto 1;
          End;
      End;
  End;

Procedure Comparar;
  Var
    Y, Yant, X, Z, A, B, D, C : Word;
    Y1, Y2, Ga, Em, Pe        : Word;
    Cm1, Cm2, Fa, Co, Tr      : Byte;
    Orden                     : Array[1..22] Of Byte;
    Clasif                    : Array[0..42] Of Array[1..22] Of Byte;
    Lugar                     : Array[1..42] Of Byte;
    Marcados, Encajados       : Array[1..22] Of Byte;

  Label
    1;

  Begin
    Apaga;
    PunteroOff;
    SetFillStyle(1, 2); Bar(0, 0, 639, 479);
    TextoGrande(10, 15, 'Comparar', 1, 0);
    Boton(460, 430, 620, 460, 'Regresar');
    For Y:=1 To 22 Do
      Boton(Y*15+7, 390, Y*15+17, 467, ' ');
    For Y:=1 To 22 Do
      If Y=Preferente Then
        TextoEnanas(Y*15, 390, Equipos[Y], 4, 2)
      Else
        TextoEnanas(Y*15, 390, Equipos[Y], 0, 2);
    SetColor(0);
    Cm1:=Compara1; Cm2:=Compara2; Tr:=Turno;
    SetFillStyle(1, 0); Bar(163, 225, 183, 385);
    SetFillStyle(1, 0); Bar(193, 225, 213, 385);
    SetFillStyle(1, 0); Bar(243, 225, 263, 385);
    SetFillStyle(1, 0); Bar(273, 225, 293, 385);
    SetFillStyle(1, 0); Bar(303, 225, 323, 385);
    SetFillStyle(1, 0); Bar(273, 225, 293, 385);
    SetFillStyle(1, 0); Bar(361, 225, 372, 385);
    SetFillStyle(1, 0); Bar(391, 225, 402, 385);
    SetFillStyle(1, 0); Bar(441, 225, 452, 385);
    SetFillStyle(1, 0); Bar(471, 225, 482, 385);
    SetFillStyle(1, 0); Bar(521, 225, 532, 385);
    SetFillStyle(1, 0); Bar(571, 225, 582, 385);
    TextoTitulo(165, 250, 'Marcados', 1, 2);
    TextoTitulo(195, 250, 'Encajados', 1, 2);
    TextoTitulo(245, 250, 'Ganados', 1, 2);
    TextoTitulo(275, 250, 'Empatados', 1, 2);
    TextoTitulo(305, 250, 'Perdidos', 1, 2);
    TextoEnanas(355, 250, 'Marcados / partido', 1, 2);
    TextoEnanas(385, 250, 'Encajados / partido', 1, 2);
    TextoEnanas(435, 250, 'Goleada a favor', 1, 2);
    TextoEnanas(465, 250, 'Goleada en contra', 1, 2);
    TextoEnanas(515, 250, '% Ganados en casa', 1, 2);
    TextoEnanas(565, 250, 'Puesto', 1, 2);
    SetFillStyle(1, 4); Bar(20, 334, 600, 354);
    SetFillStyle(1, 3); Bar(20, 360, 600, 379);
    Pulsado(Cm1*15+7, 390, Cm1*15+17, 467);
    Pulsado(Cm2*15+7, 390, Cm2*15+17, 467);
    Line(25, 80, 25, 210); Line(25, 210, 25+42*6-6, 210);
    Line(340, 80, 340, 210); Line(340, 210, 340+42*6-6, 210);
    For Y:=1 To 22 Do Line(338, 78+y*6, 340, 78+y*6);
    For Y:=1 To 41 Do Line(25+y*6, 210, 25+y*6, 212);
    For Y:=1 To 41 Do Line(340+y*6, 210, 340+y*6, 212);
    TextoGrande(30, 60, 'Trayectorias', 1, 1);
    TextoGrande(350, 60, 'Puestos', 1, 1);
    TextoTitulo(25, 361, Equipos[Cm2], 1, 1);
    TextoTitulo(25, 335, Equipos[Cm1], 1, 1);
    FillChar(Ganados, SizeOf(Ganados), 0);
    FillChar(Empatados, SizeOf(Empatados), 0);
    FillChar(Perdidos, SizeOf(Perdidos), 0);
    For Y:=1 To 22 Do
      For X:=1 To Jorn Do
        Begin
          Ya := FALSE;
          For Z:=1 To 11 Do
            If Encuentros[X][Z][1]=Y Then
              Begin
                If Resultados[X][Z][1] > Resultados[X][Z][2] Then Inc(Ganados[Y]);
                If Resultados[X][Z][1] = Resultados[X][Z][2] Then Inc(Empatados[Y]);
                If Resultados[X][Z][1] < Resultados[X][Z][2] Then Inc(Perdidos[Y]);
                Ya := TRUE;
              End;
          If NOT Ya Then
            For Z:=1 To 11 Do
              If Encuentros[X][Z][2]=Y Then
                Begin
                  If Resultados[X][Z][2] > Resultados[X][Z][1] Then Inc(Ganados[Y]);
                  If Resultados[X][Z][2] = Resultados[X][Z][1] Then Inc(Empatados[Y]);
                  If Resultados[X][Z][2] < Resultados[X][Z][1] Then Inc(Perdidos[Y]);
                End;
        End;
    For Y:=1 To 22 Do
      Begin
        If Clasificaciones[Jorn][Y]=Cm1 Then TextoTitulo(573, 336, Numero(Y), 15, 1);
        If Clasificaciones[Jorn][Y]=Cm2 Then TextoTitulo(573, 362, Numero(Y), 15, 1);
      End;
    Ga := 0; Co := 0; Em:=0; Pe:=0;
    For X:=1 To Jorn Do
      For Z:=1 To 11 Do
        Begin
          If Encuentros[X][Z][1]=Cm1 Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Inc(Ga);
              Inc(Em);
            End;
          If Encuentros[X][Z][1]=Cm2 Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Inc(Co);
              Inc(Pe);
            End;
        End;
    TextoTitulo(521, 336, CadenaPor(((Ga*100) / Em)), 15, 1);
    TextoTitulo(521, 362, CadenaPor(((Co*100) / Pe)), 15, 1);
    Fa := 0; Co := 0;
    For X:=1 To Jorn Do
      Begin
        Y1 := Y;
        Y2 := Yant;
        Ya := FALSE;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Cm1 Then
            Begin
              Inc(Fa, Resultados[X][Z][1]);
              Inc(Co, Resultados[X][Z][2]);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Cm1 Then
              Begin
                Inc(Fa, Resultados[X][Z][2]);
                Inc(Co, Resultados[X][Z][1]);
              End;
      End;
    TextoTitulo(163, 336, Numero(Fa), 15, 1);
    TextoTitulo(193, 336, Numero(Co), 15, 1);
    TextoTitulo(346, 336, CadenaDec(Fa / Jorn), 15, 1);
    TextoTitulo(376, 336, CadenaDec(Co / Jorn), 15, 1);
    Fa := 0; Co := 0;
    For X:=1 To Jorn Do
      Begin
        Ya := FALSE;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Cm2 Then
            Begin
              Inc(Fa, Resultados[X][Z][1]);
              Inc(Co, Resultados[X][Z][2]);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Cm2 Then
              Begin
                Inc(Fa, Resultados[X][Z][2]);
                Inc(Co, Resultados[X][Z][1]);
              End;
      End;
    TextoTitulo(163, 362, Numero(Fa), 15, 1);
    TextoTitulo(193, 362, Numero(Co), 15, 1);
    TextoTitulo(346, 362, CadenaDec(Fa / Jorn), 15, 1);
    TextoTitulo(376, 362, CadenaDec(Co / Jorn), 15, 1);
    Tr:=1;
        Ga := 0; Em := 0; Pe := 0;
        For X:=1 To Jorn Do
          Begin
            Ya := FALSE;
            For Z:=1 To 11 Do
              If Encuentros[X][Z][1]=Cm2 Then
                Begin
                  If Resultados[X][Z][1] > Resultados[X][Z][2] Then Inc(Ga);
                  If Resultados[X][Z][1] = Resultados[X][Z][2] Then Inc(Em);
                  If Resultados[X][Z][1] < Resultados[X][Z][2] Then Inc(Pe);
                  Ya := TRUE;
                End;
              If NOT Ya Then
            For Z:=1 To 11 Do
              If Encuentros[X][Z][2]=Cm2 Then
                Begin
                  If Resultados[X][Z][2] > Resultados[X][Z][1] Then Inc(Ga);
                  If Resultados[X][Z][2] = Resultados[X][Z][1] Then Inc(Em);
                  If Resultados[X][Z][2] < Resultados[X][Z][1] Then Inc(Pe);
                End;
          End;
        TextoTitulo(243, 362, Numero(Ga), 15, 1);
        TextoTitulo(273, 362, Numero(Em), 15, 1);
        TextoTitulo(303, 362, Numero(Pe), 15, 1);
        Ga := 0; Co := 0;
        For X:=1 To Jorn Do
          Begin
            Ya := FALSE;
            For Z:=1 To 11 Do
              If Encuentros[X][Z][1]=Cm2 Then
                Begin
                  If Resultados[X][Z][1] > Ga Then Ga:=Resultados[X][Z][1];
                  If Resultados[X][Z][2] > Co Then Co:=Resultados[X][Z][2];
                  Ya := TRUE;
                End;
            If NOT Ya Then
              For Z:=1 To 11 Do
                If Encuentros[X][Z][2]=Cm2 Then
                  Begin
                    If Resultados[X][Z][2] > Ga Then Ga:=Resultados[X][Z][2];
                    If Resultados[X][Z][1] > Co Then Co:=Resultados[X][Z][1];
                  End;
          End;
        TextoTitulo(441, 363, Numero(Ga), 15, 1);
        TextoTitulo(471, 363, Numero(Co), 15, 1);
    Y := 209;
    For X:=1 To Jorn Do
      Begin
        Ya := FALSE;
        YAnt:=Y;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Cm1 Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Dec(Y, 3);
              If Resultados[X][Z][1] = Resultados[X][Z][2] Then Dec(Y, 1);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Cm1 Then
              Begin
                If Resultados[X][Z][2] > Resultados[X][Z][1] Then Dec(Y, 3);
                If Resultados[X][Z][2] = Resultados[X][Z][1] Then Dec(Y, 1);
              End;
        SetColor(12);
        Line(26+(X-1)*6, YAnt, 26+X*6, Y);
      End;
    Y := 209;
    For X:=1 To Jorn Do
      Begin
        Ya := FALSE;
        YAnt:=Y;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Cm2 Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Dec(Y, 3);
              If Resultados[X][Z][1] = Resultados[X][Z][2] Then Dec(Y, 1);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Cm2 Then
              Begin
                If Resultados[X][Z][2] > Resultados[X][Z][1] Then Dec(Y, 3);
                If Resultados[X][Z][2] = Resultados[X][Z][1] Then Dec(Y, 1);
              End;
        SetColor(3);
        Line(26+(X-1)*6, YAnt, 26+X*6, Y);
      End;
    For Y:=0 To Jorn-1 Do
      Begin
        SetColor(12);
        For A:=1 To 22 Do
          Begin
            If Clasificaciones[Y+1][A]=Cm1 Then B:=A;
            If Clasificaciones[Y+2][A]=Cm1 Then C:=A;
          End;
        Line(Y*6+341, B*6+209-22*6, Y*6+341+6, C*6+209-22*6);
      End;
    For Y:=0 To Jorn-1 Do
      Begin
        SetColor(3);
        For A:=1 To 22 Do
          Begin
            If Clasificaciones[Y+1][A]=Cm2 Then B:=A;
            If Clasificaciones[Y+2][A]=Cm2 Then C:=A;
          End;
        Line(Y*6+341, B*6+209-22*6, Y*6+341+6, C*6+209-22*6);
      End;
    Tr:=2;
        Ga := 0; Em := 0; Pe := 0;
        For X:=1 To Jorn Do
          Begin
            Ya := FALSE;
            For Z:=1 To 11 Do
              If Encuentros[X][Z][1]=Cm1 Then
                Begin
                  If Resultados[X][Z][1] > Resultados[X][Z][2] Then Inc(Ga);
                  If Resultados[X][Z][1] = Resultados[X][Z][2] Then Inc(Em);
                  If Resultados[X][Z][1] < Resultados[X][Z][2] Then Inc(Pe);
                  Ya := TRUE;
                End;
            If NOT Ya Then
              For Z:=1 To 11 Do
                If Encuentros[X][Z][2]=Cm1 Then
                  Begin
                    If Resultados[X][Z][2] > Resultados[X][Z][1] Then Inc(Ga);
                    If Resultados[X][Z][2] = Resultados[X][Z][1] Then Inc(Em);
                    If Resultados[X][Z][2] < Resultados[X][Z][1] Then Inc(Pe);
                  End;
          End;
        TextoTitulo(243, 336, Numero(Ga), 15, 1);
        TextoTitulo(273, 336, Numero(Em), 15, 1);
        TextoTitulo(303, 336, Numero(Pe), 15, 1);
        Ga := 0; Co := 0;
        For X:=1 To Jorn Do
          Begin
            Ya := FALSE;
            For Z:=1 To 11 Do
              If Encuentros[X][Z][1]=Cm1 Then
                Begin
                  If Resultados[X][Z][1] > Ga Then Ga:=Resultados[X][Z][1];
                  If Resultados[X][Z][2] > Co Then Co:=Resultados[X][Z][2];
                  Ya := TRUE;
                End;
            If NOT Ya Then
              For Z:=1 To 11 Do
                If Encuentros[X][Z][2]=Cm1 Then
                  Begin
                    If Resultados[X][Z][2] > Ga Then Ga:=Resultados[X][Z][2];
                    If Resultados[X][Z][1] > Co Then Co:=Resultados[X][Z][1];
                  End;
          End;
        TextoTitulo(441, 336, Numero(Ga), 15, 1);
        TextoTitulo(471, 336, Numero(Co), 15, 1);
    Y := 209;
    For X:=1 To Jorn Do
      Begin
        Ya := FALSE;
        YAnt:=Y;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Cm1 Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Dec(Y, 3);
              If Resultados[X][Z][1] = Resultados[X][Z][2] Then Dec(Y, 1);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Cm1 Then
              Begin
                If Resultados[X][Z][2] > Resultados[X][Z][1] Then Dec(Y, 3);
                If Resultados[X][Z][2] = Resultados[X][Z][1] Then Dec(Y, 1);
              End;
        SetColor(12);
        Line(26+(X-1)*6, YAnt, 26+X*6, Y);
      End;
    Y := 209;
    For X:=1 To Jorn Do
      Begin
        Ya := FALSE;
        YAnt:=Y;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Cm2 Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Dec(Y, 3);
              If Resultados[X][Z][1] = Resultados[X][Z][2] Then Dec(Y, 1);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Cm2 Then
              Begin
                If Resultados[X][Z][2] > Resultados[X][Z][1] Then Dec(Y, 3);
                If Resultados[X][Z][2] = Resultados[X][Z][1] Then Dec(Y, 1);
              End;
        SetColor(3);
        Line(26+(X-1)*6, YAnt, 26+X*6, Y);
      End;
    For Y:=0 To Jorn-1 Do
      Begin
        SetColor(12);
        For A:=1 To 22 Do
          Begin
            If Clasificaciones[Y+1][A]=Cm1 Then B:=A;
            If Clasificaciones[Y+2][A]=Cm1 Then C:=A;
          End;
        Line(Y*6+341, B*6+209-22*6, Y*6+341+6, C*6+209-22*6);
      End;
    For Y:=0 To Jorn-1 Do
      Begin
        SetColor(3);
        For A:=1 To 22 Do
          Begin
            If Clasificaciones[Y+1][A]=Cm2 Then B:=A;
            If Clasificaciones[Y+2][A]=Cm2 Then C:=A;
          End;
        Line(Y*6+341, B*6+209-22*6, Y*6+341+6, C*6+209-22*6);
      End;
    Enciende;

    1:

    FillChar(Ganados, SizeOf(Ganados), 0);
    FillChar(Empatados, SizeOf(Empatados), 0);
    FillChar(Perdidos, SizeOf(Perdidos), 0);
    For Y:=1 To 22 Do
    For X:=1 To Jorn Do
      Begin
        Ya := FALSE;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Y Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Inc(Ganados[Y]);
              If Resultados[X][Z][1] = Resultados[X][Z][2] Then Inc(Empatados[Y]);
              If Resultados[X][Z][1] < Resultados[X][Z][2] Then Inc(Perdidos[Y]);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Y Then
              Begin
                If Resultados[X][Z][2] > Resultados[X][Z][1] Then Inc(Ganados[Y]);
                If Resultados[X][Z][2] = Resultados[X][Z][1] Then Inc(Empatados[Y]);
                If Resultados[X][Z][2] < Resultados[X][Z][1] Then Inc(Perdidos[Y]);
              End;
      End;
    For Y:=1 To 22 Do
      Begin
        If Clasificaciones[Jorn][Y]=Cm1 Then TextoTitulo(573, 336, Numero(Y), 15, 1);
        If Clasificaciones[Jorn][Y]=Cm2 Then TextoTitulo(573, 362, Numero(Y), 15, 1);
      End;
    Ga := 0; Co := 0; Em:=0; Pe:=0;
    For X:=1 To Jorn Do
      For Z:=1 To 11 Do
        Begin
          If Encuentros[X][Z][1]=Cm1 Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Inc(Ga);
              Inc(Em);
            End;
          If Encuentros[X][Z][1]=Cm2 Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Inc(Co);
              Inc(Pe);
            End;
        End;
    TextoTitulo(521, 336, CadenaPor(((Ga*100) / Em)), 15, 1);
    TextoTitulo(521, 362, CadenaPor(((Co*100) / Pe)), 15, 1);
    Fa := 0; Co := 0;
    For X:=1 To Jorn Do
      Begin
        Y1 := Y;
        Y2 := Yant;
        Ya := FALSE;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Cm1 Then
            Begin
              Inc(Fa, Resultados[X][Z][1]);
              Inc(Co, Resultados[X][Z][2]);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Cm1 Then
              Begin
                Inc(Fa, Resultados[X][Z][2]);
                Inc(Co, Resultados[X][Z][1]);
              End;
      End;
    TextoTitulo(163, 336, Numero(Fa), 15, 1);
    TextoTitulo(193, 336, Numero(Co), 15, 1);
    TextoTitulo(346, 336, CadenaDec(Fa / Jorn), 15, 1);
    TextoTitulo(376, 336, CadenaDec(Co / Jorn), 15, 1);
    Fa := 0; Co := 0;
    For X:=1 To Jorn Do
      Begin
        Ya := FALSE;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Cm2 Then
            Begin
              Inc(Fa, Resultados[X][Z][1]);
              Inc(Co, Resultados[X][Z][2]);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Cm2 Then
              Begin
                Inc(Fa, Resultados[X][Z][2]);
                Inc(Co, Resultados[X][Z][1]);
              End;
      End;
    TextoTitulo(163, 362, Numero(Fa), 15, 1);
    TextoTitulo(193, 362, Numero(Co), 15, 1);
    TextoTitulo(346, 362, CadenaDec(Fa / Jorn), 15, 1);
    TextoTitulo(376, 362, CadenaDec(Co / Jorn), 15, 1);
    If Tr=2 Then
      Begin
        Ga := 0; Em := 0; Pe := 0;
        For X:=1 To Jorn Do
          Begin
            Ya := FALSE;
            For Z:=1 To 11 Do
              If Encuentros[X][Z][1]=Cm1 Then
                Begin
                  If Resultados[X][Z][1] > Resultados[X][Z][2] Then Inc(Ga);
                  If Resultados[X][Z][1] = Resultados[X][Z][2] Then Inc(Em);
                  If Resultados[X][Z][1] < Resultados[X][Z][2] Then Inc(Pe);
                  Ya := TRUE;
                End;
            If NOT Ya Then
              For Z:=1 To 11 Do
                If Encuentros[X][Z][2]=Cm1 Then
                  Begin
                    If Resultados[X][Z][2] > Resultados[X][Z][1] Then Inc(Ga);
                    If Resultados[X][Z][2] = Resultados[X][Z][1] Then Inc(Em);
                    If Resultados[X][Z][2] < Resultados[X][Z][1] Then Inc(Pe);
                  End;
          End;
        TextoTitulo(243, 336, Numero(Ga), 15, 1);
        TextoTitulo(273, 336, Numero(Em), 15, 1);
        TextoTitulo(303, 336, Numero(Pe), 15, 1);
      End;
    If Tr=1 Then
      Begin
        Ga := 0; Em := 0; Pe := 0;
        For X:=1 To Jorn Do
          Begin
            Ya := FALSE;
            For Z:=1 To 11 Do
              If Encuentros[X][Z][1]=Cm2 Then
                Begin
                  If Resultados[X][Z][1] > Resultados[X][Z][2] Then Inc(Ga);
                  If Resultados[X][Z][1] = Resultados[X][Z][2] Then Inc(Em);
                  If Resultados[X][Z][1] < Resultados[X][Z][2] Then Inc(Pe);
                  Ya := TRUE;
                End;
              If NOT Ya Then
            For Z:=1 To 11 Do
              If Encuentros[X][Z][2]=Cm2 Then
                Begin
                  If Resultados[X][Z][2] > Resultados[X][Z][1] Then Inc(Ga);
                  If Resultados[X][Z][2] = Resultados[X][Z][1] Then Inc(Em);
                  If Resultados[X][Z][2] < Resultados[X][Z][1] Then Inc(Pe);
                End;
          End;
        TextoTitulo(243, 362, Numero(Ga), 15, 1);
        TextoTitulo(273, 362, Numero(Em), 15, 1);
        TextoTitulo(303, 362, Numero(Pe), 15, 1);
      End;
    If Tr=2 Then
      Begin
        Ga := 0; Co := 0;
        For X:=1 To Jorn Do
          Begin
            Ya := FALSE;
            For Z:=1 To 11 Do
              If Encuentros[X][Z][1]=Cm1 Then
                Begin
                  If Resultados[X][Z][1] > Ga Then Ga:=Resultados[X][Z][1];
                  If Resultados[X][Z][2] > Co Then Co:=Resultados[X][Z][2];
                  Ya := TRUE;
                End;
            If NOT Ya Then
              For Z:=1 To 11 Do
                If Encuentros[X][Z][2]=Cm1 Then
                  Begin
                    If Resultados[X][Z][2] > Ga Then Ga:=Resultados[X][Z][2];
                    If Resultados[X][Z][1] > Co Then Co:=Resultados[X][Z][1];
                  End;
          End;
        TextoTitulo(441, 336, Numero(Ga), 15, 1);
        TextoTitulo(471, 336, Numero(Co), 15, 1);
      End;
    If Tr=1 Then
      Begin
        Ga := 0; Co := 0;
        For X:=1 To Jorn Do
          Begin
            Ya := FALSE;
            For Z:=1 To 11 Do
              If Encuentros[X][Z][1]=Cm2 Then
                Begin
                  If Resultados[X][Z][1] > Ga Then Ga:=Resultados[X][Z][1];
                  If Resultados[X][Z][2] > Co Then Co:=Resultados[X][Z][2];
                  Ya := TRUE;
                End;
            If NOT Ya Then
              For Z:=1 To 11 Do
                If Encuentros[X][Z][2]=Cm2 Then
                  Begin
                    If Resultados[X][Z][2] > Ga Then Ga:=Resultados[X][Z][2];
                    If Resultados[X][Z][1] > Co Then Co:=Resultados[X][Z][1];
                  End;
          End;
        TextoTitulo(441, 363, Numero(Ga), 15, 1);
        TextoTitulo(471, 363, Numero(Co), 15, 1);
      End;
    Y := 209;
    For X:=1 To Jorn Do
      Begin
        Ya := FALSE;
        YAnt:=Y;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Cm1 Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Dec(Y, 3);
              If Resultados[X][Z][1] = Resultados[X][Z][2] Then Dec(Y, 1);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Cm1 Then
              Begin
                If Resultados[X][Z][2] > Resultados[X][Z][1] Then Dec(Y, 3);
                If Resultados[X][Z][2] = Resultados[X][Z][1] Then Dec(Y, 1);
              End;
        SetColor(12);
        Line(26+(X-1)*6, YAnt, 26+X*6, Y);
      End;
    Y := 209;
    For X:=1 To Jorn Do
      Begin
        Ya := FALSE;
        YAnt:=Y;
        For Z:=1 To 11 Do
          If Encuentros[X][Z][1]=Cm2 Then
            Begin
              If Resultados[X][Z][1] > Resultados[X][Z][2] Then Dec(Y, 3);
              If Resultados[X][Z][1] = Resultados[X][Z][2] Then Dec(Y, 1);
              Ya := TRUE;
            End;
        If NOT Ya Then
          For Z:=1 To 11 Do
            If Encuentros[X][Z][2]=Cm2 Then
              Begin
                If Resultados[X][Z][2] > Resultados[X][Z][1] Then Dec(Y, 3);
                If Resultados[X][Z][2] = Resultados[X][Z][1] Then Dec(Y, 1);
              End;
        SetColor(3);
        Line(26+(X-1)*6, YAnt, 26+X*6, Y);
      End;
    For Y:=0 To Jorn-1 Do
      Begin
        SetColor(12);
        For A:=1 To 22 Do
          Begin
            If Clasificaciones[Y+1][A]=Cm1 Then B:=A;
            If Clasificaciones[Y+2][A]=Cm1 Then C:=A;
          End;
        Line(Y*6+341, B*6+209-22*6, Y*6+341+6, C*6+209-22*6);
      End;
    For Y:=0 To Jorn-1 Do
      Begin
        SetColor(3);
        For A:=1 To 22 Do
          Begin
            If Clasificaciones[Y+1][A]=Cm2 Then B:=A;
            If Clasificaciones[Y+2][A]=Cm2 Then C:=A;
          End;
        Line(Y*6+341, B*6+209-22*6, Y*6+341+6, C*6+209-22*6);
      End;
    PunteroOn;
    Opt :=0;
    Repeat
      Marco(460, 430, 620, 460); If Ok <> 0 Then Opt := 1;
      For Y:=1 To 22 Do
        Begin
          Marco(Y*15+7, 390, Y*15+17, 467); If Ok <> 0 Then Opt:=Y+1;
        End;
    Until Opt <> 0;
    Case Opt Of
      1 : Begin
            Compara1:=Cm1; Compara2:=Cm2; Turno:=Tr;
            Exit;
          End;
  2..23 : Begin
            If Tr = 1 Then
              Begin
                If (Opt-1<>Cm1) And(Opt-1<>Cm2) Then
                  Begin
                    PunteroOff;
                    Boton(Cm1*15+7, 390, Cm1*15+17, 467, ' ');
                    TextoEnanas(Cm1*15, 390, Equipos[Cm1], 0, 2);
                    If Cm1=Preferente Then
                      TextoEnanas(Cm1*15, 390, Equipos[Cm1], 4, 2);
                    SetFillStyle(1, 2); Bar(26, 75, 25+42*6, 209);
                    SetFillStyle(1, 2); Bar(341, 75, 340+42*6, 209);
                    Cm1:=Opt-1;
                    SetFillStyle(1, 4); Bar(20, 334, 600, 354);
                    TextoTitulo(25, 335, Equipos[Cm1], 1, 1);
                    Tr:=2;
                  End;
                Goto 1;
              End;
            If Tr = 2 Then
              Begin
                If (Opt-1<>Cm2) And (Opt-1<>Cm1) Then
                  Begin
                    PunteroOff;
                    Boton(Cm2*15+7, 390, Cm2*15+17, 467, ' ');
                    TextoEnanas(Cm2*15, 390, Equipos[Cm2], 0, 2);
                    If Cm2=Preferente Then
                      TextoEnanas(Cm2*15, 390, Equipos[Cm2], 4, 2);
                    SetFillStyle(1, 2); Bar(26, 75, 25+42*6, 209);
                    SetFillStyle(1, 2); Bar(341, 75, 340+42*6, 209);
                    Cm2:=Opt-1;
                    SetFillStyle(1, 3); Bar(20, 360, 600, 379);
                    TextoTitulo(25, 361, Equipos[Cm2], 1, 1);
                    Tr:=1;
                  End;
                Goto 1;
              End;
          End;
    End;
  End;

Procedure CargaIconos;
  Var
    Origen                      : File;
    Linea                       : Array[0..32] Of Array[0..70] Of Byte;
    X, Y                        : Word;
  Begin
    If XMS_Free < 210000 Then Error(6);
    If NOT XMS_Presente Then Error(7);
    {-}
    GetMem_XMS(Icono1, 70*32);
    FillChar(Linea, SizeOf(Linea), 0);
    Assign(Origen, 'ICONOS.VGA'); Reset(Origen, 1); Seek(Origen, 4);
    For Y:=4 To 32 Do
      Begin
        BlockRead(Origen, Linea[Y], 70);
        BlockRead(Origen, Linea, 640-70);
      End;
    RAM_2_XMS(@Linea, Icono1, 70*32);
    {-}
    GetMem_XMS(Icono2, 70*32);
    FillChar(Linea, SizeOf(Linea), 0);
    Assign(Origen, 'ICONOS.VGA'); Reset(Origen, 1); Seek(Origen, 75);
    For Y:=4 To 32 Do
      Begin
        BlockRead(Origen, Linea[Y], 70);
        BlockRead(Origen, Linea, 640-70);
      End;
    RAM_2_XMS(@Linea, Icono2, 70*32);
    {-}
    GetMem_XMS(Icono3, 70*32);
    FillChar(Linea, SizeOf(Linea), 0);
    Assign(Origen, 'ICONOS.VGA'); Reset(Origen, 1); Seek(Origen, 75+70+72+NumIco*70);
    For Y:=7 To 32 Do
      Begin
        BlockRead(Origen, Linea[Y], 70);
        BlockRead(Origen, Linea, 640-70);
      End;
    RAM_2_XMS(@Linea, Icono3, 70*32);
    {-}
    Close(Origen);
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
    DS := DiskSize(0) Div 1000;
    DF := DiskFree(0) Div 1000;
    Linea := (DS-DF)*50 Div DS;
    For X:=0 To Linea Do Write('²');
    WriteLn; TextColor(7);
    If DF < 2000 Then
      Begin
        Error(8);
      End;
    If DS < 4000 Then
      Begin
        Error(9);
      End;
  End;

Procedure MenuPrincipal;
  Begin
    Apaga;
    PunteroOff;
    SetFillStyle(1, 2); Bar(0, 0, 639, 479);
    TextoGrande(10, 25, 'Gestor del Campeonato Nacional de Liga', 1, 0);
    TextoNormal(10, 45, 'Copyright, (c), 1996, Jaime G¢mez Obreg¢n', 1, 0);
    Boton(250, 110, 600, 140, 'Clasificaci¢n');
    Boton(250, 160, 600, 190, 'Partidos');
    Boton(250, 210, 600, 240, 'Estad¡sticas');
    Boton(250, 260, 600, 290, 'Comparar Equipos');
    Boton(250, 310, 600, 340, 'Configurar');
    Boton(250, 380, 600, 410, 'Salir al DOS');
    SetFillStyle(1, 0); Bar(300, 435, 600, 469);
    SetFillStyle(1, 4); Bar(301, 436, 300+((Jorn*300) Div 42)-1, 468);
    SetColor(0); Line(140, 20, 640, 20); Line(0, 70, 500, 70);
    TextoNormal(325, 435, 'Encuentros hasta la Jornada', 1, 1);
    If Length(Numero(ActHasta)) = 2 Then
      TextoGrande(550, 435, Numero(ActHasta), 1, 1)
    Else
      TextoGrande(550, 435, '0'+Numero(ActHasta), 1, 1);
    TextoNormal(325, 450, 'Resultados hasta la Jornada', 1, 1);
    If Length(Numero(Jorn)) = 2 Then
      TextoGrande(550, 450, Numero(Jorn), 1, 1)
    Else
      TextoGrande(550, 450, '0'+Numero(Jorn), 1, 1);
    TextoEnanas(48, 36, 'Versi¢n '+Numero(Version)+'.'+Numero(SubVersion), 1, 1);

    TextoGrande(5, 108, 'Equipo Preferente', 1, 1);
    For Y:=1 To 22 Do
      Begin
        Boton(25, 130+Y*14, 220, 140+Y*14, ' ');
        TextoEnanas(124-((5*Length(Equipos[Y]) Div 2)), 123+Y*14, Equipos[Y], 0, 1);
      End;
    Pulsado(25, 130+Preferente*14, 220, 140+Preferente*14);
    PunteroOn; Enciende;
  End;

Procedure Aviso;
  Begin
    PunteroOff; Apaga;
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

Procedure Parametros;
  Begin
    WriteLn('Gestor del Campeonato de Liga. Copyright, (c), Jaime G¢mez Obreg¢n.');
    WriteLn('  - El programa no admite ningun tipo de par metro');
    WriteLn;
    Salir;
  End;

Function LeerCadenaGrandes(X, Y : Word; Tam : Word; Cadena2 : String) : String;
  Var
    Cadena                            : String;
    CurX                              : Word;
    I                                 : Byte;
    Tecla                             : Word;
  Begin
    Cadena:=Cadena2;
    SetFillStyle(1, 0); Bar(X-15, Y+1, X+Tam+15, Y+21);
    SetColor(1); Rectangle(X-15, Y+1, X+Tam+15, Y+21);
    TextoGrande(X+2, Y+2, Cadena, 15, 1);
    Repeat
      CurX:=X+4;
      For I:=1 To Length(Cadena) Do Inc(CurX, PitchGrande[Cod(Cadena[I])]);
      SetColor(1); Line(CurX+1, Y+2, CurX+1, Y+19);
      Tecla := ReadKeyEnh;
      CurX:=X+4;
      For I:=1 To Length(Cadena) Do Inc(CurX, PitchGrande[Cod(Cadena[I])]);
      SetColor(0); Line(CurX+1, Y+2, CurX+1, Y+19);
      Case Chr(Tecla) Of
        'A'..'Z': Tecla:=Ord(Tecla)-65+97;
        '¥': Tecla:=164;
        '€': Tecla:=135;
      End;
      Case Chr(Tecla) Of
        'a'..'z', ' ', '-', '_', '.', ':', ';', ',', '0'..'9',
        '>', '<', '+', '/', '*', '!', '"', '$', '%', '&', '(', ')', '=',
        '?', '§', '­', '¨', '¦', '\', '¤', ' '..'£', '‡'
             : Begin
                 Cadena:=Cadena+Chr(Tecla);
                 CurX:=X+4;
                 For I:=1 To Length(Cadena) Do Inc(CurX, PitchGrande[Cod(Cadena[I])]);
                 If CurX > X+Tam Then
                   Begin
                     Delete(Cadena, Length(Cadena), 1);
                     Dec(CurX, PitchGrande[Cod(Chr(Tecla))]);
                   End
                 Else
                   TextoGrande(CurX-PitchGrande[Cod(Chr(Tecla))], Y+2, Chr(Tecla), 15, 1);
               End;
   Chr(3592) : Begin {BORRAR}
                 Dec(CurX, PitchGrande[Cod(Cadena[Length(Cadena)])]+3);
                 SetFillStyle(1, 0);
                 Bar(CurX+2, Y+2, CurX+PitchGrande[Cod(Cadena[Length(Cadena)])]+3, Y+19);
                 Delete(Cadena, Length(Cadena), 1);
               End;
      End;
    Until (Chr(Tecla)=#13);
    LeerCadenaGrandes:=Cadena;
  End;

Procedure Notas;
  Const
    NotasD              = 500;
  Var
    Pos                 : Word;
    X, Y                : Word;
    Tecla               : Word;
    Notas               : Pointer;
    Editor              : Boolean;
    Caracter            : Char;
    Fichero             : File;
    Nombre              : String;
  Procedure Cursor;
    Begin
      SetColor(15);
      SetWriteMode(XORPut);
      Line(X+1, Y+14, X+10, Y+14);
      SetWriteMode(NORMALPut);
    End;
  Label
    1;
  Begin

{  Solo mientras Depuramos  }
    Oceano;
    Resetraton;
{  Solo mientras Depuramos  }

    X:=260; Y:=110;
    SetFillStyle(1, 2); Bar(0, 0, 640, 480);
    TextoGrande(30, 30, 'Editor de textos', 1, 0);
    SetFillStyle(1, 15); Bar(250, 100, 590, 380);
    SetColor(0); Rectangle(251, 101, 589, 379);
    Boton(490, 420, 615, 450, 'Regresar');
    Boton(20, 100, 230, 130, 'Cargar');
    Boton(20, 140, 230, 170, 'Salvar');
    Boton(20, 180, 230, 210, 'Nuevo');
    Boton(20, 220, 230, 250, 'Editar');
    SetFillStyle(1, 0); Bar(20, 300, 230, 450);
    SetColor(1); Rectangle(20, 300, 230, 450);
    If MaxAvail <= NotasD Then Error(14);
    GetMem(Notas, NotasD);
    FillChar(Mem[Seg(Notas^):Ofs(Notas^)], NotasD, 0);
    ResetRaton; PunteroOn;
    Pos:=0;
    TextoGrande(40, 310, 'Bytes Libres', 1, 1);
    Editor:=FALSE;

    1:

    punteroOn;
    If NOT Editor Then
      Begin
        Opt:=0; Ok:=0;
        Repeat
          Marco(490, 420, 615, 450); If Ok<>0 Then Opt:=1;
          Marco(20, 100, 230, 130);  If Ok<>0 Then Opt:=2;
          Marco(20, 140, 230, 170);  If Ok<>0 Then Opt:=3;
          Marco(20, 180, 230, 210);  If Ok<>0 Then Opt:=4;
          Marco(20, 220, 230, 250);  If Ok<>0 Then Opt:=5;
        Until Opt<>0;
        Case Opt Of
          3 : Begin
                For Y:=1 To 255 Do
                  Begin
                    Assign(Fichero, 'FTBNTS.'+Numero(Y));
                    {$I-}
                    Reset(Fichero, 1);
                    {$I+}
                    If IOResult<>0 Then Break
                    Else Close(Fichero);
                  End;
                  Rewrite(Fichero, 1);
                  Caracter:='F'; BlockWrite(Fichero, Caracter, 1);
                  Caracter:='T'; BlockWrite(Fichero, Caracter, 1);
                  Caracter:='B'; BlockWrite(Fichero, Caracter, 1);
                  Caracter:='L'; BlockWrite(Fichero, Caracter, 1);
                  Caracter:='N'; BlockWrite(Fichero, Caracter, 1);
                  Caracter:='T'; BlockWrite(Fichero, Caracter, 1);
                  Caracter:='S'; BlockWrite(Fichero, Caracter, 1);
                  Caracter:=#26; BlockWrite(Fichero, Caracter, 1);
                  TextoTitulo(100, 50, 'Introduzca el nombre del documento', 1, 1);
                  Nombre:=LeerCadenaGrandes(100, 70, 420, 'Notas 1');
                  Caracter:=Chr(Length(Nombre));
                  BlockWrite(Fichero, Caracter, 1);
                  BlockWrite(Fichero, Nombre, Ord(Caracter));
                  For Y:=1 To Pos Do
                    BlockWrite(Fichero, Mem[Seg(Notas^):Ofs(Notas^)+Y], 1);
                  Close(Fichero);
              End;
          5 : Begin
                Editor:=TRUE;
              End;
          Else
              Begin
                sound(1000); delay(10); nosound; salir;
              End;
        End;
      End;
    If Editor Then
    Begin
    while keypressed do if readkey=#0 then ;
    punterooff; habilita; cursor;
    Textotitulo(260, 390, 'Pulse Tab para abandonar la edici¢n.', 1, 1);
    Repeat
      Tecla:=ReadKeyEnh;
      TextoGrande(60, 330, Numero(NotasD-Pos), 0, 1);
      Case Chr(Tecla) Of
        'A'..'Z', 'a'..'z', ' ', '-', '_', '.', ':', ';', ',', '0'..'9',
        '>', '<', '+', '/', '*', '!', '"', '$', '%', '&', '(', ')', '=',
        '?', '§', '­', '¨', '¦', '\', '¤', '¥', ' '..'£', '‡', '€'
         : Begin
             Inc(Pos);
             Mem[Seg(Notas^):Ofs(Notas^)+Pos]:=Ord(Chr(Tecla));
             Cursor;
             TextoTitulo(X, Y, Chr(Tecla), 0, 1);
             Inc(X, PitchTitulo[Cod(Chr(Tecla))]);
             If X > 570 Then
               Begin
                 X:=260; Inc(Y, 15);
                 Inc(Pos);
                 Mem[Seg(Notas^):Ofs(Notas^)+Pos]:=219;
               End;
             Cursor;
           End;
        Chr(7181) : { Enter }
          Begin
             Cursor;
             Inc(Pos);
             Mem[Seg(Notas^):Ofs(Notas^)+Pos]:=219;
             X:=260; Inc(Y, 15);
             Cursor;
          End;
        Chr(3592) : {Borrar}
          Begin
             If Y>110 then
               Begin
             Cursor;
             SetFillStyle(1, 15);
             Bar(X-PitchTitulo[Cod(Chr(Mem[Seg(Notas^):Ofs(Notas^)+Pos]))]+1, Y, X, Y+16);
             Dec(X, PitchTitulo[Cod(Chr(Mem[Seg(Notas^):Ofs(Notas^)+Pos]))]);
             Mem[Seg(Notas^):Ofs(Notas^)+Pos]:=0;
             Dec(Pos);
             If X<260 then Dec(Y, 15);
             Cursor;
               end;
          End;
        Chr(19424) : {Izq}
          Begin
             Cursor;
             Dec(X, PitchTitulo[Cod(Chr(Mem[Seg(Notas^):Ofs(Notas^)+Pos]))]);
             Dec(Pos);
             If X<260 then
               Begin
                 Dec(Y, 15);
               End;
             Cursor;
          End;
        Chr(3849) : {TAB}
          Begin
            setfillstyle(1, 2); bar(250, 390, 600, 410);
            Editor:=FALSE;
            PunteroOff;
            Boton(20, 220, 230, 250, 'Editar');
            Cursor;
            PunteroOn;
            Goto 1;
          End;
        Else
          begin
          {
            closegraph;
            writeln(tecla);
            repeat until keypressed;
            salir;
          }
          end;
      End;
    TextoGrande(60, 330, Numero(NotasD-Pos), 15, 1);
    Until False;
    punteroon; inhabilita; cursor;
    End;
    CloseGraph;
    For Y:=1 To Pos+1 Do
      Write(Chr(Mem[Seg(Notas^):Ofs(Notas^)+Y-1]));
    FreeMem(Notas, NotasD);
    while keypressed do if readkey=#0 then ;
    Repeat until keypressed;
    Salir;
    {
    No mas de 10.000 bytes por nota.
    ¨Como almacenamos las notas?
    Tenemos un fichero llamado FUTBOL.NTS
    Como tenenmos la posibilidad de escribir un documento por partido,
    en total, tendriamos que tener 42 (jornadas) * 11 (Partidos) = 462
    ficheros + 22 (equipos) = 484 ficheros.
    podemos concatenarlos todos en el FUTBOL.NTS.
    Esquema :
    FUTBOL.NTS

    Bytes                          Descripcion

    Repetir
      1..40    Char                  Nombre del documento
      1..4     LongInt               Offset del documento.
    462 veces.         (definir todos los documentos (solo su nombre y
                        su offset) ocuparia 462*44 = 20328 bytes).


    }
  End;

{Procedure VelTest;
  var
   y : Word;
  Begin
    ClearDevice;
    Initemporizacion;

    for y:=1 to 65535 do
      begin
        textoenanas(random(630), random(480), chr(y), 1, 1);
      end;
    fintemporizacion;
    textmode(3);
    writeln(lapsotiempo);
    while keypressed do if readkey=#0 then ;
    repeat until keypressed;
    salir;
  End;
 }

Begin

  Tec:=TRUE;
  If ParamCount<>0 Then Parametros;
  UnMinuto := 1900000; ClasifNo:=1; PartidosNo:=1;
  Preferente:=1; Compara1:=1; Compara2:=22; Turno:=1; FadesDelay:=1;
  Buscar1:=1; Buscar2:=22; Retardo:=1; NoPaleta:=1;
  Jornada:=1;
  MVel:=50;
  NumIco:=0;
  CargaConfig;
  MouseVel(MVel);
  {
    JUEGOS DE LETRAS
    . Todos los tipos de letra estan en un fichero llamado LETRAS.VGA.
    . La primera letra comienza en las coordenadas 30, 29.
    . Cada juego tiene 97 caracteres.
    . Cada letra mide 20 * 20 pixels = 400 bytes.
    . Cada juego de letras ocupa 38800 bytes.
    . Almacenamos los juegos en un puntero.
  }

  If NOT XMS_Presente Then Error(13);
  MemXMSTotal := XMS_Free; If MemXMSTotal=0 Then MemXMSTotal:=1;
  TextMode(3); ClrScr; TextColor(7);
  WriteLn('Gestor del Campeonato Nacional de Liga. Copyright, (c), Jaime G¢mez Obreg¢n.');
  WriteLn('  Memoria convencional    : ', Numero(MaxAvail), ' bytes. '); Recursos; GotoXY(1, 4);
  GotoXY(1, 14); WriteLn('Utilizacion de los recursos del sistema:');
  If MaxAvail < 150000 Then Error(14);
  IniTemporizacion;
  GetMem(FontTitulo, 38800); FillChar(Mem[Seg(FontTitulo^):Ofs(FontTitulo^)], 38800, 0);
  If Debug_LoadGrande Then
    Begin
      GetMem(FontGrande, 38800); FillChar(Mem[Seg(FontGrande^):Ofs(FontGrande^)], 38800, 0);
    End;
  GetMem(FontNormal, 38800); FillChar(Mem[Seg(FontNormal^):Ofs(FontNormal^)], 38800, 0);
  If Debug_LoadEnanas Then
    Begin
      GetMem(FontEnanas, 38800); FillChar(Mem[Seg(FontEnanas^):Ofs(FontEnanas^)], 38800, 0);
    End;
  If MaxAvail < 15000 Then Error(14);
  GotoXY(1, 3);
  WriteLn('  Memoria extendida (XMS) : ', Numero(XMS_Free), ' bytes.  ');
  WriteLn('  CargaFont;              : Cargando juegos de caracteres. ');
  CargarLetrasTitulo; CargarLetrasNormal;
  If Debug_LoadGrande Then CargarLetrasGrande;
  If Debug_LoadEnanas Then CargarLetrasEnanas;
  Recursos;
  GotoXY(1, 2);
  WriteLn('  Memoria convencional    : ', Numero(MaxAvail), ' bytes.  ');
  GotoXY(1, 4);
  WriteLn('  CargaDatos;             : Cargando datos.                ');
  Jorn:=42; CargaDatos;
  GotoXY(1, 4);
  WriteLn('  CargaIconos;            : Cargando iconos.               ');
  CargaIconos;
  Recursos;
  GotoXY(1, 8);
  WriteLn('Pulse cualquier tecla para continuar.');
  FinTemporizacion;
  GotoXY(1, 4); Write('  Tiempo                  : ', LapsoTiempo, ' segundos.   ');
  GotoXY(1, 5); Write('  Velocidad               : ');
  Case Num(Numero(Velocidad)) Of
    00..39 : Begin
               WriteLn('Alta.');
             End;
    40..59 : Begin
               WriteLn('Media.');
             End;
    60..89 : Begin
               WriteLn('Baja.');
             End;
   90..999 : Begin
               WriteLn('Baj¡sima.');
             End;
  End;
  UnMinuto := (Velocidad*1900000) Div 22;
  GotoXY(1, 6); Write('  Procesador              : ', CPUs[GetCPU]);
  If Debug_WaitKey Then
    Begin
      While KeyPressed Do If ReadKey=#0 Then ; Repeat Until KeyPressed;
    End;
  Apaga;
  InicializaGraficos;
{  VelTest;}
  PSize := ImageSize(0, 0, DimX, DimY);
  GetMem(PRaton, PSize);
  RangoColumna(0, 640); RangoFila(0, 480);
  If Debug_LoadIntro Then CargaImagen;
  If Debug_LoadNotas Then Notas;

  If NoPaleta=1 Then Oceano;
  If NoPaleta=2 Then Fuego;
  If NoPaleta=3 Then Estandar;
  If NoPaleta=4 Then Monocromo;
  Inhabilita; ResetRaton;
  Case Num(Numero(Velocidad)) Of
    60..999 : Begin
                PunteroOn;
                Aviso;
                PunteroOff;
              End;
  End;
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
  CargaDatos; MenuPrincipal; Cero; Puntero:=TRUE;

  1:

  Opt := 0;
  Repeat
    Marco(250, 110, 600, 140); If Ok <> 0 Then Opt:=1;
    Marco(250, 160, 600, 190); If Ok <> 0 Then Opt:=2;
    Marco(250, 210, 600, 240); If Ok <> 0 Then Opt:=3;
    Marco(250, 260, 600, 290); If Ok <> 0 Then Opt:=4;
    Marco(250, 310, 600, 340); If Ok <> 0 Then Opt:=5;
    Marco(250, 380, 600, 410); If Ok <> 0 Then Opt:=6;
    For Y:=1 To 22 Do
      Begin
        Marco(25, 130+Y*14, 220, 139+Y*14);
        If Ok <> 0 Then Opt:=6+Y;
      End;
  Until Opt <> 0;
  Case Opt Of
    1 : Begin
          Clasificacion;
          MenuPrincipal;
          Goto 1;
        End;
    2 : Begin
          Partidos;
          MenuPrincipal;
          Goto 1;
        End;
    3 : Begin
          Estadisticas;
          MenuPrincipal;
          Goto 1;
        End;
    4 : Begin
          Comparar;
          MenuPrincipal;
          Goto 1;
        End;
    5 : Begin
          Configurar;
          MenuPrincipal;
          Goto 1;
        End;
    6 : Begin
          SalvaConfig; Apaga; TextMode(3); Salir; Exit;
        End;
7..28 : Begin
          If Opt-6<>Preferente Then
            Begin
              PunteroOff;
              Boton(25, 130+Preferente*14, 220, 140+Preferente*14, ' ');
              TextoEnanas(124-((5*Length(Equipos[Preferente]) Div 2)), 123+Preferente*14, Equipos[Preferente], 0, 1);
              Preferente:=Opt-6;
              Pulsado(25, 130+Preferente*14, 220, 139+Preferente*14);
              PunteroOn;
            End;
          Goto 1;
        End;
  End;
  Apaga; CloseGraph;
  Salir;

End.