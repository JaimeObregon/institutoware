Unit Memory;
{$G+} {Generate 80286 Code}
{
  ########################################################################**
  ###   La Unit Memory del libro PC Underground de MARCOMBO-Data Becker  ###
  ###   Autor           : Boris Bertelsons                               ###
  ###   Creada          : 26.01.1994                                     ###
  ###   £ltimo cambio   : 18.10.1994                                     ###
  ### ------------------------------------------------------------------ ###
  ###  La Unit pone a disposici¢n rutinas especiales para manejo de me-  ###
  ###  moria. Esto contiene especialemente rutinas para el manejo de     ###
  ###  XMS y EMS!                                                        ###
  ########################################################################**
}

Interface

Uses
  Dos;

TYPE
  XMSHandle = word;
  EMSHandle = word;
  XMS_Copyblock = Record     { Se necesita para las rutinas de copia }
                    Size     : longint;
                    Q_Handle : Word;
                    Q_Offset : pointer;
                    Z_Handle : Word;
                    Z_Offset : pointer;
                  End;
  EMS_Header    = Record     { para reconocer EMS }
                    Dummy         : Array[0..9] Of Byte;
                    Identificador : Array[1..7] Of Char;
                  End;

VAR
  XMS_Presente   : boolean;  { TRUE, si hay XMS }
  XMST            : pointer;  { direcc. entrada controlador}
  XMS_Version     : word;     { versi¢n del controlador XMS }
  XC              : XMS_Copyblock;
  EMS_Presente   : boolean;  { TRUE, si hay EMS }
  EMS_Version     : word;     { n§ de versi¢n EMS. La Vers.MAY est  en
                                el Hi-Byte y la Vers.MEN en el
                                Lo-Byte ! }
  EMS_Pag_Libres : word;     { el n§ de p ginas EMS libres }
  EMS_Pag_Insg : word;     { el n§ de p ginas EMS disponibles en
                                en total}

Function  base_free : longint;
{
  La funci¢n devuelve el tama¤o total de la memoria disponible
  en bytes
}

Function  XMS_free  : longint;
{
  La funci¢n devuelve el tama¤o total de la memoria XMS disponible
  en bytes
}

Function Getmem_XMS(VAR H : XMSHandle; Size : longint) : byte;
{
 La funci¢n aloja un block de Size Bytes en XMS. Size se redondea al
 siguiente l¡mite de KB. El n£mero del Handle, bajo el que se puede
 direccionar el bloque, se devuelve en H, y no se puede perderm ya que
 sino la memoria s¢lo se podr  liberar mediante un Reset. Si se pudo alojar
 la memoria, la funci¢n devuelve el valor 0, sino sirve la tabla de errores
 que se presenta en el libro.
}

Function Freemem_XMS(H : XMSHandle) : byte;
{
 Esta funci¢n libera una zona de memoria ocupada mediante GETMEM_XMS
 El resultado de funci¢n vale en funci¢n de la tabla de errores XMS.
}

Function XMS_2_XMS(h1,h2 : XMSHandle; Size : Word) : byte;
{
 Esta funci¢n copia en el XMS de h1 a h2 los bytes indicados en Size.
 Size ha de tener un valor PAR. Para el resultado de funci¢n sirve lo
 anteriormente dicho.
}

Function RAM_2_XMS(q : pointer; h : XMSHandle; Size : Word) : byte;
{
 Esta funci¢n sirve para copiar datos de la RAM al XMS. q es un puntero
 a los datos fuentes en la RAM. h es el Handle que ha obtenido mediante
 la funci¢n GETMEN_XMS. Size es el tama¤o del bloque a copiar en bytes.
 Tambi‚n aqu¡ se aplica lo dicho para el tama¤o del bloque y el resultado
 de funci¢n.
}

Function XMS_2_Ram(d : pointer; h : XMSHandle; Size : Word) : byte;
{
 Esta funci¢n sirve para copia datos del XMS a la RAM. d es un puntero
 a la zona de destino en la RAM. h es el Handle que ha obtenido mediante
 GETMEM_XMS. Size es el tama¤o del bloque a copiar en bytes. Tambi‚n
 aqu¡ se aplica lo dicho anteriormente para el tama¤o del bloque y el
 resultado de funci¢n.
}

Procedure Check_for_XMS;
{
 El procedimiento comprueba si existe XMS, e inicializa las variables
 necesitadas por la Unit. XMS_Presente se pone a TRUE, cuando existe un
 controlador XMS, y el n£mero de versi¢n del controlador lo puede encontrar
 en XMS_Version.
}
(*
procedure Check_for_EMS;
{
 El procedimiento comprueba si existe EMS, e inicializa las variables
 correspondientes
}

Function EMS_free  : longint;
{
 La funci¢n devuelve el tama¤o de la memoria EMS libre en bytes.
}

Function EMS_Obtener_Seg(VAR Segment : word) : byte;
{
 Esta funci¢n averigua el segmento, a partir del cual se proyecta la
 EMS en la memoria principal.
}

Function EMS_Obtener_NumPag : byte;
{
 Esta funci¢n averigua, cuantas p ginas hay disponibles en total en la EMS,
 y cuantas quedan libres. Los valores se depositan en las variables
 globales "EMS_Pag_Insg" y "EMS_Seiten_frei".
}

Function Getmem_EMS(VAR H : EMSHandle; Size : longint) : byte;
{
 Esta funci¢n aloja la cantidad indicada de memoria en EMS. La memoria
 ser  direccionable mediante el Handle "H". Por favor tenga en cuenta,
 que la funci¢n aloja al menos una p gina, es decir 16 KBytes. De modo
 que s¢lo se deber¡an depositar estructuras de datos mayores en la EMS
}

Function Freemem_EMS(H : EMSHandle) : byte;
{
 Esta funci¢n libera de nuevo la memoria obtenida mediante GetMem_EMS.
}

Function EMS_Asignacion(H : EMSHandle;PaginaPage,PaginaEMS : word) : byte;
{
 Con esta funci¢n puede determinar la asociaci¢n de las p ginas EMS
 con el Handle correspondiente. PaginaPage puede adoptar un valor de 0
 a 3, y est  por la posici¢n de p gina, en la que se proyecta en la RAM.
 PaginaEMS es la p gina en la EMS, que se ha de proyectar. De modo que si
 quiere asignarle al Handle EMSH la p gina 7 en primer lugar (interesente
 para bloques >64KB) deber¡a llamar la funci¢n con los par metros (EMSH,0,7).
}

Function EMS_Bloquea_Asig(H : EMSHandle) : byte;
{
 Esta funci¢n protege de cambios la ordenaci¢n de p ginas EMS obtenida
 mediante EMS_Asignacion para el Handle especificado.
}

Function EMS_Desbloquea_Asig(H : EMSHandle) : byte;
{
 Un Handle asegurado mediante EMS_Bloquea_Asig se ha de liberar 
 primero con esta funci¢n, antes de que se pueda cambiar la ordenaci¢n.
}

Function RAM_2_EMS(q : pointer; H : EMSHandle; Size : longint) : byte;
{
 Con esta funci¢n copia el bloque indicado de la RAM a la EMS. Size de-
 termina el tama¤o en bytes, q est  por un puntero a la zona fuente y H
 es el Handle obtenido mediante Getmem_EMS.
}

Function EMS_2_RAM(q : pointer; H : EMSHandle; Size : longint) : byte;
{
 An logo a RAM_2_EMS esta funci¢n copia una zona de memoria de la RAM
 al EMS.
}

Function EMS_Repartir_Handles(Var Anzahl : word) : byte;
{
 Esta funci¢n le devuelve la cantidad de Handles EMS ya repartidos. Se
 pueden repartir un m ximo de 256 Handles.
}
  *)
function XMS_lock(H : XMSHandle) : longint;
{
 Esta funci¢n bloquea un bloque XMS contra desplazamientos y devuelve
 su direcci¢n absoluta.
}

procedure XMS_unlock(H : XMSHandle);
{
 Este procedimiento libera un bloque XMS protegido contra desplazamiento
}


implementation

function base_free : longint;
begin;
  base_free := MemAvail;
end;

function XMS_free  : longint;
var xms_in_kb : word;
    xms_long: longint;
begin;
  asm
    mov ax,0800h                 { 8 = obtener memoria libre }
    call dword ptr [XMST]
    mov xms_in_kb,dx
  end;
  xms_long := xms_in_kb;
  XMS_free := xms_long * 1024;
end;

Function Getmem_XMS(VAR H : XMSHandle; Size : longint) : byte;
var bsize : word;
    Fresult : byte;
    xmsh : word;
begin;
  bsize := (size DIV 1024) + 1;
  asm
    mov ax,0900h                 { 9 = alojar zona de memoria }
    mov dx,bsize
    call dword ptr [XMST]
    cmp ax,1
    jne @Error_GetmemXms
    mov xmsh,dx
    mov Fresult,0
    jmp @Fin_GetmemXms
@Error_GetmemXms:
    mov Fresult,bl
@Fin_GetmemXms:
  end;
  h := xmsh;
  Getmem_Xms := Fresult;
end;

Function Freemem_XMS(H : XMSHandle) : byte;
var fresult : byte;
begin;
  asm                            { A = liberar zona de memoria }
    mov ax,0a00h
    mov dx,h
    call dword ptr [XMST]
    cmp ax,1
    jne @Error_FreememXms
    mov Fresult,0
    jmp @Fin_FreememXms
@Error_FreememXms:
    mov Fresult,bl
@Fin_FreememXms:
  end;
end;

Function XMS_2_XMS(h1,h2 : XMSHandle; Size : Word) : byte;
VAR fresult : byte;
begin;
  XC.Size     := Size;    { tama¤o del bloque en bytes }
  XC.Q_Handle := h1;      { handle fuente}
  XC.Q_Offset := nil;     { offset-fuente,0 = inicio bloque}
  XC.Z_Handle := h2;      { handle destino }
  XC.Z_Offset := nil;     { offset destino }
  asm
    mov si,offset XC
    mov ax,0B00h
    call dword ptr [XMST]
    cmp ax,1
    jne @Error_RAM2XMS
    mov fresult,0
    jmp @Fin_RAM2XMS
@Error_Ram2XMS:
    mov fresult,bl
@Fin_RAM2XMS:
  end;
end;

Function RAM_2_XMS(q : pointer; h : XMSHandle; Size : Word) : byte;
VAR fresult : byte;
begin;
  XC.Size     := Size;
  XC.Q_Handle := 0;              { 0 = RAM }
  XC.Q_Offset := q;
  XC.Z_Handle := h;
  XC.Z_Offset := nil;
  asm
    mov si,offset XC
    mov ax,0B00h
    call dword ptr [XMST]
    cmp ax,1
    jne @Error_RAM2XMS
    mov fresult,0
    jmp @Fin_RAM2XMS
@Error_RAM2XMS:
    mov fresult,bl
@Fin_RAM2XMS:
  end;
end;

Function XMS_2_Ram(d : pointer; h : XMSHandle; Size : Word) : byte;
VAR fresult : byte;
begin;
  XC.Size     := Size;
  XC.Q_Handle := h;
  XC.Q_Offset := nil;
  XC.Z_Handle := 0;              { 0 = RAM }
  XC.Z_Offset := d;
  asm
    mov si,offset XC
    mov ax,0B00h
    call dword ptr [XMST]
    cmp ax,1
    jne @Error_XMS2RAM
    mov fresult,0
    jmp @Fin_XMS2Ram
@Error_XMS2Ram:
    mov fresult,bl
@Fin_XMS2Ram:
  end;
end;

Procedure Check_for_XMS; assembler;
  asm
    mov ax,4300h              { comprobar si controlador instalado }
    int 2Fh
    cmp al,80h
    jne @Sin_ControladorXms
    mov ax,4310h              { direcc. de entrada del controlador }
    int 2Fh
    mov word ptr XMST + 2,es
    mov word ptr XMST + 0,bx
    xor ax,ax                 { obtener n§ de versi¢n }
    call dword ptr [XMST]
    cmp  ax,0200h
    jb   @Sin_ControladorXms     { si versi¢n < 2.0 interrumpir! }
    mov  XMS_Version,ax
    mov  XMS_Presente,0
@Sin_ControladorXms:
    mov XMS_Presente,1
@Fin_XMS_Check:
end;
    (*
procedure Check_for_EMS;
var emsseg : word;
    emsptr : pointer;
    emshead : EMS_Header;
begin;
  asm
    mov ax,3567h
    int 21h
    mov emsseg,es
  end;
  move(ptr(emsseg,0)^,emshead,17);
  if emshead.Identificador = 'EMMXXXX' then begin;
    EMS_Presente := true;
    asm
      mov ah,40h                 { averiguar estado controlador EMS }
      int 67h
      cmp ah,0
      jne @EMS_Err_Vers
      mov ah,46h                 { obtener versi¢n EMS }
      int 67h
      cmp ah,0
      jne @EMS_Err_Vers
      mov bl,al
      shr al,4
      mov bh,al   { bh = Vers.maj }
      or  bl,0Fh  { bl = Vers.min }
      mov EMS_Version,bx
      jmp @EMS_Fin_Vers
@EMS_Err_Vers:
      mov EMS_Presente,1
@EMS_Fin_Vers:
    end;
  end else begin;
    EMS_Presente := false;
  end;
end;

Function EMS_Obtener_Seg(VAR Segment : word) : byte;
VAR hseg : word;
    FResultado : byte;
begin;
  asm
    mov ah,41h
    int 67h
    cmp ah,0
    jne @EMS_Err_ObtSeg
    mov hseg,bx
    mov FResultado,0
    jmp @EMS_Fin_ObtSeg
@EMS_Err_ObtSeg:
    mov FResultado,ah
@EMS_Fin_ObtSeg:
  end;
  Segment := hseg;
  EMS_Obtener_Seg := FResultado;
end;

Function EMS_Obtener_NumPag : byte;
var FResultado : byte;
begin;
  asm
    mov ah,42h
    int 67h
    cmp ah,0
    jne @EMS_Err_ObtPag
    mov EMS_Pag_Libres,bx
    mov EMS_Pag_Insg,dx
    mov FResultado,0
    jmp @EMS_Fin_ObtPag
@EMS_Err_ObtPag:
    mov FResultado,ah
@EMS_Fin_ObtPag:
  end;
  EMS_Obtener_NumPag := FResultado;
end;

function EMS_free  : longint;
var    ayuda : longint;
begin;
  EMS_Obtener_NumPag;
  ayuda := EMS_Pag_Libres;
  EMS_free := ayuda SHL 14;
end;

Function Getmem_EMS(VAR H : EMSHandle; Size : longint) : byte;
var FResultado : byte;
    EPaginas : word;
    Hhandle : word;
begin;
  EPaginas := (Size DIV 16384) + 1;
  asm
    mov ah,43h
    mov bx,EPaginas
    int 67h
    cmp ah,0
    jne @Getmem_EMS_Error
    mov Hhandle,dx
    mov FResultado,0
    jmp @Getmen_EMS_Fin
@Getmem_EMS_Error:
    mov FResultado,ah
@Getmen_EMS_Fin:
  end;
  H := Hhandle;
  Getmem_EMS := FResultado;
end;

Function Freemem_EMS(H : EMSHandle) : byte;
var FResultado : byte;
begin;
  asm
    mov ah,45h
    mov dx,H
    int 67h
    mov FResultado,ah
  end;
  Freemem_EMS := FResultado;
end;

Function EMS_Asignacion(H : EMSHandle;PaginaPage,PaginaEMS : word) : byte;
VAR FResultado : byte;
begin;
  asm
    mov ah,44h
    mov al,byte ptr PaginaPage
    mov bx,PaginaEMS
    mov dx,H
    int 67h
    mov FResultado,ah
  end;
  EMS_Asignacion := FResultado;
end;

Function EMS_Bloquea_Asig(H : EMSHandle) : byte;
VAR FResultado : byte;
begin;
  asm
    mov ah,47h
    mov dx,H
    int 67h
    mov FResultado,ah
  end;
  EMS_Bloquea_Asig := FResultado;
end;

Function EMS_Desbloquea_Asig(H : EMSHandle) : byte;
VAR FResultado : byte;
begin;
  asm
    mov ah,48h
    mov dx,H
    int 67h
    mov FResultado,ah
  end;
  EMS_Desbloquea_Asig := FResultado;
end;

Function RAM_2_EMS(q : pointer; H : EMSHandle; Size : longint) : byte;
  VAR
    FResultado : byte;
    EMSseg    : word;
    hp        : ^byte;
    li        : word;
  begin
    EMS_Obtener_Seg(EMSseg);
    hp := q;
    if Size > 16384 then begin;
      { m s de una p gina necesaria }
      for li := 0 to (Size SHR 14)-1 do begin;
        EMS_Asignacion(H,0,li);
        move(hp^,ptr(EMSseg,0)^,16384);
        dec(Size,16384);
        inc(hp,16384);
      end;
      EMS_Asignacion(H,0,li+1);
      move(hp^,ptr(EMSseg,0)^,16384);
      dec(Size,16384);
      inc(hp,16384);
    end else begin;
      EMS_Asignacion(H,0,0);
      move(hp^,ptr(EMSseg,0)^,16384);
      dec(Size,16384);
      inc(hp,16384);
    end;
  end;

Function EMS_2_RAM(q : pointer; H : EMSHandle; Size : longint) : byte;
  VAR
    FResultado : byte;
    EMSseg    : word;
    hp        : ^byte;
    li        : word;
  begin
    EMS_Obtener_Seg(EMSseg);
    hp := q;
    if Size > 16384 then begin;
      { m s de una p gina necesaria }
      for li := 0 to (Size SHR 14)-1 do begin;
        EMS_Asignacion(H,0,li);
        move(ptr(EMSseg,0)^,hp^,16384);
        dec(Size,16384);
        inc(hp,16384);
      end;
      EMS_Asignacion(H,0,li+1);
      move(ptr(EMSseg,0)^,hp^,16384);
      dec(Size,16384);
      inc(hp,16384);
      end else begin;
      EMS_Asignacion(H,0,0);
      move(ptr(EMSseg,0)^,hp^,16384);
      dec(Size,16384);
      inc(hp,16384);
    end;
  end;

Function EMS_Paginas_ocupadas(H : EMSHandle;var Seiten : word) : byte;
  var
    FResultado : byte;
    Hs : word;
  begin
    asm
      mov ah,4Ch
      mov dx,H
      int 67h
      mov HS,bx
      mov FResultado,ah
    end;
    Seiten := Hs;
    EMS_Paginas_ocupadas := FResultado;
  end;

Function EMS_Repartir_Handles(Var Anzahl : word) : byte;
  Var
    FResultado : byte;
    Han       : word;
  begin
    asm
      mov ah,4Bh
      int 67h
      mov Han,bx
      mov FResultado,ah
    end;
    Anzahl := Han;
    EMS_Repartir_Handles := FResultado;
  end;
      *)
function XMS_lock(H : XMSHandle) : longint; assembler;
  asm
    mov ax,0c00h
    mov dx,h
    call dword ptr [XMST]
    mov ax,bx
  end;

Procedure XMS_unlock(H : XMSHandle); assembler;
  asm
    mov ax,0d00h
    mov dx,h
    call dword ptr [XMST]
  end;


Begin

  Check_for_XMS;
{  Check_for_EMS;}

End.
