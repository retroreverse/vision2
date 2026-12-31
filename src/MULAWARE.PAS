{$F-}
{ MulAware -- multitasker detection unit as linked into ViSiON/2 v0.84 Beta B
  (1994-04-17).  vis2orig (1994-04-10) shipped only a precompiled MULAWARE.TPU
  ("MulAware 3.12"); 0.84b links a newer revision with a re-ordered MultiType,
  no Win386 detection, and three additional detectors.  Reconstructed from the
  linked code in VISION.EXE; only the routines the smart linker kept are here.
  The identifiers for the three new MultiType members are not recoverable from
  the binary and are named after what they test. }

Unit MulAware;

Interface

Type MultiType = (None, DESQview, TopView, OS2, WinEnh, DoubleDOS,
                  WinStandard, TaskSwitcher, MDOSPlus, Int15Mul, OS2v30);

Var MultiTasker : MultiType;  { Multi tasker in MULAWARE }

Function MulVersion : Word;

Implementation

{ Invoke interrupt 15h. }
Function Check4Int15Mul : Boolean; Assembler;
Asm
  xor ax,ax
  int 15h
  xor ax,ax
  cmp dx,0798h
  jne @1
  inc al
@1:
End;

{ Invoke interrupt 15h. }
Function Int15Mul_Version : Word; Assembler;
Asm
  xor ax,ax
  int 15h
End;

{ Retrieve vec via interrupt 21h. }
Procedure GetVec(IntNo : Byte; Var Vec : Pointer); Assembler;
Asm
  mov ah,35h
  mov al,IntNo
  int 21h
  mov ax,es
  les di,Vec
  cld
  xchg ax,bx
  stosw
  xchg ax,bx
  stosw
End;

{ Implement BackPtr in assembly using di, ax and dx. }
Procedure BackPtr(Var P : Pointer; N : Word); Assembler;
Asm
  les di,P
  mov ax,es:[di]
  mov dx,ax
  mov cx,4
  shr dx,cl
  add dx,es:[di+2]
  and ax,0Fh
  sub dx,0FFFh
  add ax,0FFF0h
  sub ax,N
  mov bx,ax
  shr bx,cl
  add dx,bx
  and ax,0Fh
  mov es:[di+2],dx
  mov es:[di],ax
End;

{ Call GetVec and BackPtr from Check4MDOSPlus. }
Function Check4MDOSPlus : Boolean;
Var S : String[5];
    P : Pointer;  { Pointer to p storage }
Begin
  GetVec($15,P);
  BackPtr(P,5);
  Move(P^,S[1],5);
  S[0] := #5;
  If S = 'MDOS+'
    Then Check4MDOSPlus := True
    Else Check4MDOSPlus := False;
End;

{ Invoke interrupt 21h. }
Function Check4OS2 : Boolean; Assembler;
Asm
  mov ax,3000h
  int 21h
  cmp al,20
  je @1
  xor al,al
  jmp @2
@1:
  mov al,1
@2:
End;

{ Invoke interrupt 21h. }
Function Check4OS2v30 : Boolean; Assembler;
Asm
  mov ax,3000h
  int 21h
  cmp al,30
  je @1
  xor al,al
  jmp @2
@1:
  mov al,1
@2:
End;

{ Invoke interrupt 21h. }
Function OS2_Version : Word; Assembler;
Asm
  mov ah,30h
  int 21h
  xchg al,ah
End;

{ Invoke interrupt 2Fh. }
Function Check4WinStandard : Boolean; Assembler;
Asm
  mov ax,4680h
  int 2Fh
  cmp ax,0
  je @1
  xor al,al
  jmp @2
@1:
  inc al
@2:
End;

{ Invoke interrupt 2Fh. }
Function Check4TaskSwitcher : Boolean; Assembler;
Asm
  mov ax,4B02h
  xor bx,bx
  mov es,bx
  mov di,bx
  int 2Fh
  xor dx,dx
  mov bx,es
  cmp bx,dx
  jne @1
  mov bx,di
  cmp bx,dx
  je @2
@1:
  cmp ax,dx
  jne @2
  inc dl
@2:
  mov al,dl
End;

{ Invoke interrupt 21h. }
Function Check4DDOS : Boolean; Assembler;
Asm
  mov ax,0F400h
  int 21h
  cmp al,1
  jbe @1
  dec al
  cmp al,1
  je @1
  xor al,al
@1:
End;

{ Invoke interrupt 21h. }
Function Check4DV : Boolean; Assembler;
Asm
  mov cx,4445h
  mov dx,5351h
  mov ax,2B01h
  int 21h
  mov cl,al
  xor al,al
  cmp cl,0FFh
  je @1
  cmp bx,021Ah
  jb @1
  inc al
@1:
End;

{ Invoke interrupt 21h. }
Function DV_Version : Word; Assembler;
Asm
  mov cx,4445h
  mov dx,5351h
  mov ax,2B01h
  int 21h
  mov ax,bx
End;

{ Invoke interrupt 15h. }
Function Check4TV : Boolean; Assembler;
Asm
  mov ax,1022h
  xor bx,bx
  int 15h
  xor ax,ax
  cmp bx,ax
  je @1
  inc al
@1:
End;

{ Invoke interrupt 15h. }
Function TV_Version : Word; Assembler;
Asm
  mov ax,1022h
  xor bx,bx
  int 15h
  xor ax,ax
  cmp bx,1
  je @1
  cmp bx,0A01h
  je @1
  xchg bl,bh
  mov ax,bx
@1:
End;

{ Invoke interrupt 2Fh. }
Function Check4WinEnh : Boolean; Assembler;
Asm
  mov ax,1600h
  int 2Fh
  mov bl,al
  xor al,al
  cmp bl,1
  jbe @1
  cmp bl,80h
  je @1
  cmp bl,0FFh
  je @1
  inc al
@1:
End;

{ Invoke interrupt 2Fh. }
Function Win_Version : Word; Assembler;
Asm
  mov ax,1600h
  int 2Fh
  xchg al,ah
End;

{ Evaluate MulVersion using MultiTasker and DESQview. }
Function MulVersion : Word;
Begin
  Case MultiTasker Of
    DESQview : MulVersion := DV_Version;
    WinEnh   : MulVersion := Win_Version;
    OS2      : MulVersion := OS2_Version Div 10;
    TopView  : MulVersion := TV_Version;
    Int15Mul : MulVersion := Int15Mul_Version;
    Else MulVersion := 0
  End
End;

Begin
  If Check4DV Then MultiTasker := DESQview Else
  If Check4TV Then MultiTasker := TopView Else
  If Check4OS2 Then MultiTasker := OS2 Else
  If Check4WinEnh Then MultiTasker := WinEnh Else
  If Check4DDOS Then MultiTasker := DoubleDOS Else
  If Check4WinStandard Then MultiTasker := WinStandard Else
  If Check4TaskSwitcher Then MultiTasker := TaskSwitcher Else
  If Check4MDOSPlus Then MultiTasker := MDOSPlus Else
  If Check4Int15Mul Then MultiTasker := Int15Mul Else
  If Check4OS2v30 Then MultiTasker := OS2v30 Else
  MultiTasker := None
End.
