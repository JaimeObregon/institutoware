{$V-}
UNIT Teclado;

INTERFACE
USES Dos;
  FUNCTION EsExtendido : Boolean;
  FUNCTION ReadKeyEnh : Word;
  FUNCTION KeypressedMej : Boolean;
  FUNCTION KeyPressedMasRapida : Boolean;

IMPLEMENTATION

VAR
  CambioEstado : Byte ABSOLUTE $40:$17;

  FUNCTION EsExtendido : Boolean;
  VAR Estadode16 : Byte;
  BEGIN
    EsExtendido := FALSE;
    ASM
      MOV AH, 12h
      INT 16h
      MOV Estadode16, AL
    END;
    IF Estadode16 <> CambioEstado THEN Exit;
    CambioEstado := CambioEstado XOR $20;
    ASM
      MOV AH, 12h
      INT 16h
      MOV Estadode16, AL
    END;
    EsExtendido := Estadode16 = CambioEstado;
    CambioEstado := CambioEstado XOR $20;
  END;

  FUNCTION ReadKeyEnh : Word; Assembler;
  ASM
    MOV AH, 10h
    INT 16h
  END;

  FUNCTION KeypressedMej : Boolean; Assembler;
  ASM
    MOV AH, 11h
    INT 16h
    MOV AX, 0
    JZ @NoKey
    INC AX
    @NoKey:
  END;
  FUNCTION KeyPressedMasRapida : Boolean; Assembler;
  ASM
    PUSH DS
    MOV AX, 40h
    MOV DS, AX
    CLI
    MOV AX, [1Ah]
    CMP AX, [1Ch]
    STI
    MOV AX, 0
    JZ @NoPress
    INC AX
    @NoPress:
    POP DS
  END;

BEGIN
  {$IFOPT O+}
  FALLA AQUI  -- no debe usarse la directiva O+
  {$ENDIF}
  IF NOT EsExtendido THEN
    BEGIN
      MEM[CSeg : Ofs(ReadKeyEnh)+1] := $00;
      MEM[CSeg : Ofs(KeypressedMej)+1] := $01;
    END;
END.