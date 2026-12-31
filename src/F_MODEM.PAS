{ Modem port control. }
Unit F_Modem;

Interface

Uses Fossil, Configrt;

Procedure SetParam (ComPort:Byte; BaudRate:LongInt; Parity:Boolean);
Procedure ClosePort;
Function  NumChars:Word;
Procedure DontAnswer;
Procedure DoAnswer;
Procedure NukeInput;
Procedure NukeOutput;

Var SendChar   : Procedure (K:Char);  { Send character in F_MODEM }
    GetChar    : Function : Char;  { Get character in F_MODEM }
    Ring       : Function : Boolean;  { Ring in F_MODEM }
    Carrier    : Function : Boolean;  { Carrier in F_MODEM }
    Hangup     : Procedure;  { Hangup in F_MODEM }

Implementation

{ Set param using Set_FOSSIL. }
Procedure SetParam (ComPort:Byte; BaudRate:LongInt; Parity:Boolean);
Var K : Char;
    Com : Integer;  { Serial for SetParam }
Begin
  Case Parity of
   True : K := 'E';
   False: K := 'N';
  End;
  Com := ComPort;
  Set_FOSSIL (Com,BaudRate,8,K,1);
End;

{ Close port using Close_FOSSIL. }
Procedure ClosePort;
Begin
  Close_FOSSIL (cfg.UseCom);
End;

{ Count waiting input characters. }
Function NumChars:Word;
Begin
  NumChars := Ord(FOSSIL_Chars);
End;

{ Disable automatic call answering. }
Procedure DontAnswer;
Begin
  FOSSIL_Dtr (Cfg.UseCom,False);
End;

{ Enable automatic call answering. }
Procedure DoAnswer;
Begin
  FOSSIL_Dtr (Cfg.UseCom,True);
End;

{ Discard pending serial input. }
Procedure NukeInput;
Begin
  Fossil_Nuke_Input(Cfg.UseCom);
End;

{ Clear the transmit buffer. }
Procedure NukeOutPut;
Begin
  Fossil_Nuke_Output(Cfg.UseCom);
End;

Begin
  SendChar:=FOSSIL.SendChar;
  GetChar:=FOSSIL.GetChar;
  Ring:=FOSSIL.Ring;
  Carrier:=FOSSIL.FOSSIL_Carrier;
  Hangup:=FOSSIL.Hangup;
End.