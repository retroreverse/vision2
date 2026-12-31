{ Modem callbacks and port operations. }
Unit Modem;

Interface

Uses ConfigRt, F_Modem;

Var SendChar   : Procedure (K:Char);  { Send character in MODEM }
    GetChar    : Function : Char;  { Get character in MODEM }
    Carrier    : Function : Boolean;  { Carrier in MODEM }
    NumChars   : Function : Word;  { Number chars in MODEM }
    ClosePort  : Procedure;  { Close port in MODEM }
    Ring       : Function : Boolean;  { Ring in MODEM }
    HangUp     : Procedure;  { Hang up in MODEM }
    DoAnswer   : Procedure;  { Do answer in MODEM }
    DontAnswer : Procedure;  { Dont answer in MODEM }
    NukeInput  : Procedure;  { Nuke input in MODEM }
    NukeOutput : Procedure;  { Nuke output in MODEM }
    SetParam   : Procedure (ComPort:Byte; BaudRate:Longint; Parity:Boolean);  { Set param in MODEM }
    OpenComPort: Procedure;  { Open serial port in MODEM }

Procedure Null_Modem;

Implementation

{ Provide a placeholder entry point for MODEM. }
Procedure Null_Proc;
Begin
End;

{ Evaluate Null_NumChars for MODEM. }
Function Null_NumChars : Word;
Begin
  Null_NumChars := 0;
End;

{ Evaluate Null_Boolean_Func for MODEM. }
Function Null_Boolean_Func : Boolean;
Begin
  Null_Boolean_Func := False;
End;

{ Leave the caller state unchanged in this empty hook. }
Function Null_Char_Func : Char;
Begin
End;

{ Leave the caller state unchanged in this empty hook. }
Procedure Null_SendChar (K : Char);
Begin
End;

{ Leave the caller state unchanged in this empty hook. }
Procedure Null_SetParam (ComPort:Byte; BaudRate:Longint; Parity:Boolean);
Begin
End;

{ Update GetChar and SendChar during Null_Modem. }
Procedure Null_Modem;
Begin
  GetChar    := Null_Char_Func;
  SendChar   := Null_SendChar;
  Carrier    := Null_Boolean_Func;
  NumChars   := Null_NumChars;
  ClosePort  := Null_Proc;
  Ring       := Null_Boolean_Func;
  HangUp     := Null_Proc;
  DoAnswer   := Null_Proc;
  DontAnswer := Null_Proc;
  NukeInput  := Null_Proc;
  NukeOutput := Null_Proc;
  SetParam   := Null_SetParam;
  OpenComPort := Null_Proc;
End;

Begin
{  If Cfg.Use_Fos Then Begin }
    GetChar    := F_Modem.GetChar;
    SendChar   := F_Modem.SendChar;
    Carrier    := F_Modem.Carrier;
    NumChars   := F_Modem.NumChars;
    ClosePort  := F_Modem.ClosePort;
    Ring       := F_Modem.Ring;
    HangUp     := F_Modem.HangUp;
    DoAnswer   := F_Modem.DoAnswer;
    DontAnswer := F_Modem.DontAnswer;
    NukeInput  := F_Modem.NukeInput;
    NukeOutput := F_Modem.NukeOutPut;
    SetParam   := F_Modem.SetParam;
    OpenComPort := Null_Proc;
{  End Else Begin
  End; }
  (*
    GetChar    := AP_Modem.GetChar;
    SendChar   := AP_Modem.SendChar;
    Carrier    := AP_Modem.Carrier;
    NumChars   := AP_Modem.NumChars;
    ClosePort  := AP_Modem.ClosePort;
    Ring       := AP_Modem.Ring;
    HangUp     := AP_Modem.HangUp;
    DoAnswer   := AP_Modem.DoAnswer;
    DontAnswer := Ap_Modem.DontAnswer;
    NukeInput  := AP_Modem.NukeInput;
    NukeOutput := AP_Modem.NukeOutPut;
    SetParam   := AP_Modem.SetParam;
    OpenComPort := AP_Modem.OpenComPort;
  *)
End.
