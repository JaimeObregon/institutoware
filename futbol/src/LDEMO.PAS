Program LetrasDemo;

Uses
  Dos, Crt, Graph;

Procedure InicializaGraficos;
  var
    Driver, Mode                 : Integer;
  begin
    Driver := Detect;
    Mode := Detect;
    InitGraph(Driver, Mode, '');
  End;

Begin

  InicializaGraficos;
  Size := ImageSize(0, 0, 50, 50);
  GetMem(P, Size);
  GetImage(0, 0, 50, 50, P^);
  PutImage(100, 100, P^, NormalPut);

End.