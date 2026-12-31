{ Shared screen and text helpers. }
{$R-,S-,I-,D-,F-,V-,B-,N-,L+}

UNIT Subs1;

INTERFACE

Uses SwapUnit, Crt, Dos, PAVT150, BufIO, GenSubs, GenTypes,
     StatRet, ConfigRt, Modem;

CONST BAD1 = '´——Žü˜•‰÷™“ô…›‚™€€âþëƒšè„“—–†Œ•Œæžèòéÿþñäâðæöö';
      BAD2 = '¶–”“•õëø”—›ô‘—ñ‚Š‰„ŸŸ›ƒæ‡ãŽŽëÿþèòôþ˜ôäüùàýÿ';
      BAD3 = '¢“Ÿ™™ûšùíçãøâáàüæ÷þùâëž‰‰åŒ—à';

      MultiTasking : Boolean = TRUE;

Type StrRec = Record
       C : Array[1..15] of String[2];  { +0x00 C entries in StrRec }
       S : Array[1..15] of Lstr;  { S entries in StrRec }
       T : Array[1..15] of Byte;  { T entries in StrRec }
     End;

Var FirstVariable,  { First variable for SUBS1 }

    Usebottom : Byte;  { Usebottom in SUBS1 }

    Local,  { Local for SUBS1 }
    Online,  { Online for SUBS1 }
    ChatMode,  { Chat mode for SUBS1 }
    Disconnected : Boolean;  { Disconnected flag }

    Unum,  { Unum for SUBS1 }
    Ulvl : Integer;  { Ulvl in SUBS1 }

    Baudrate : Longint;  { Baudrate in SUBS1 }
    Unam : Mstr;  { Unam in SUBS1 }
    BaudStr : Mstr;  { Baud string in SUBS1 }
    Parity : Boolean;  { Parity flag }
    Urec : UserRec;  { Working UserRec record }

    LogonTime,  { Logon time for SUBS1 }
    LogoffTime,  { Logoff time for SUBS1 }
    LogonUnum : Integer;  { Logon unum in SUBS1 }
    Laston : Longint;  { Most recent login }

    Dots,  { Dots for SUBS1 }
    Nochain,  { Nochain for SUBS1 }
    Break,  { Break for SUBS1 }
    XPressed,  { X pressed for SUBS1 }
    Requestchat,  { Requestchat for SUBS1 }
    RequestCom,  { Request serial for SUBS1 }
    RequestBreak,  { Request break for SUBS1 }
    ReqSpecial,  { Req special for SUBS1 }
    ForceHangup,  { Force hangup for SUBS1 }
    Modeminlock,  { Modeminlock for SUBS1 }
    Modemoutlock,  { Modemoutlock for SUBS1 }
    Timelock,  { Timelock for SUBS1 }
    TempSysop,  { Temporary sysop for SUBS1 }
    SplitMode,  { Split mode for SUBS1 }
    Fromdoor,  { Fromdoor for SUBS1 }
    Texttrap,  { Texttrap for SUBS1 }
    PrinterEcho,  { Printer echo for SUBS1 }
    UseLineFeeds,  { Use line feeds for SUBS1 }
    UseCapsonly,  { Use capsonly for SUBS1 }
    DontStop,  { Dont stop for SUBS1 }
    NoBreak,  { No break for SUBS1 }
    WordWrap,  { Word wrap for SUBS1 }
    BeginWithSpacesOK,  { Begin with spaces ok for SUBS1 }
    SysNext,  { Sys next for SUBS1 }
    InGetStr,  { In get string for SUBS1 }
    No_Local_Output : Boolean;  { No local output flag }

    RegularLevel,  { Regular level for SUBS1 }
    NumUsers,  { Number users for SUBS1 }
    CurBoardnum,  { Current boardnum for SUBS1 }
    Lasty,  { Lasty for SUBS1 }
    LineCount,  { Line count for SUBS1 }
    Curattrib,  { Curattrib for SUBS1 }
    Firstfree,  { Firstfree for SUBS1 }
    LockedTime,  { Locked time for SUBS1 }
    IoCode,  { I/O code for SUBS1 }
    Buflen : integer;  { Buflen in SUBS1 }

    ScreenSeg : Word;  { Screen seg in SUBS1 }

    CurSection : Configtype;  { Current section in SUBS1 }
    CurboardName : Sstr;  { Name of the selected message board }

    Inpt,  { Inpt for SUBS1 }
    Chainstr : Anystr;  { Chainstr in SUBS1 }

    Chatreason,  { Chatreason for SUBS1 }
    Lastprompt,  { Lastprompt for SUBS1 }
    Errorparam,  { Errorparam for SUBS1 }
    ErrorProc : Lstr;  { Error proc in SUBS1 }

    Curboard : Boardrec;  { Working Boardrec record }

    Mes : Message;  { Mes in SUBS1 }

    Syslogdat : Array [0..maxsyslogdat] of syslogdatrec;  { Working Array [0..maxsyslogdat] of syslogdatrec record }

    NumSysLogDat : Integer;  { Number sys log dat in SUBS1 }
    ReturnTo     : Char;  { Return to in SUBS1 }
    ConnectBaud  : Longint;  { Speed reported on connection }
    OkForTitle   : Boolean;  { Ok for title flag }
    UnReadNewMsgs,  { Un read new messages for SUBS1 }
    CharsUsed,  { Chars used for SUBS1 }
    ReplyNum     : Integer;  { Reply number in SUBS1 }
    MCStrLength  : Byte;  { Mc string length in SUBS1 }
    LastMsgConf,  { Last message conference for SUBS1 }
    LastFileConf,  { Last file conference for SUBS1 }
    MsgConf,  { Message conference for SUBS1 }
    FileConf     : ShortInt;  { File conference in SUBS1 }
    TotalSent,  { Total sent for SUBS1 }
    TotalReceived: Longint;  { Total received in SUBS1 }
    LastMenu     : SStr;  { Previous menu selection }
    IOErrors     : Array[1..48] of Mstr;  { I/O errors table }
    LastVariable : Byte;  { Last variable in SUBS1 }

    Sr           : StrRec;  { Working StrRec record }

    NameValue    : Longint;  { Name value in SUBS1 }
    BBSValue     : Longint;  { BBS value in SUBS1 }

    Non_Stop,  { Non stop for SUBS1 }
    CheckPageLength : Boolean;  { Check page length flag }
    Emul            : EmulationRec;  { Working EmulationRec record }
    USR, Direct, DirectIN, Display : Text;  { Text stream }

{ (R) 82 Xor 255 = 173 }
{ (E) 69 Xor 234 = 175 }
{ (G) 71 Xor 243 = 180 }
{ (D) 68 Xor 237 = 169 }
{ (A) 65 Xor 222 = 159 }
{ (T) 84 Xor 234 = 190 }
{ (A) 65 Xor 250 = 187 }

Const Numsysfiles = 28;
      RegKey = 8682025;
      Tasker : (TaskView_,             {taskview/omniview/topview/desqview}
                DoubleDos_,            {doubledos}
                NoTasker,              {single task}
                Unknown) = Unknown;    {before first call}

Var TextFile : File of Lstr;  { File of Lstr records }
    MailFile : File of MailPtrRec;  { File of MailPtrRec records }
    UFile    : File of UserRec;  { File of UserRec records }
    UHFile   : File of Mstr;  { File of Mstr records }
    MFile    : File of MailRec;  { File of MailRec records }
    UDFile   : File of UDRec;  { File of UDRec records }
    UDIndex  : File of UDIndexREC;  { File of UDIndexREC records }
    AFile    : File of Arearec;  { File of Arearec records }
    BFile    : File of Bulrec;  { File of Bulrec records }
    BDFile   : File of Boardrec;  { File of Boardrec records }
    BiFile   : File of Sstr;  { File of Sstr records }
    ScanFile : File of NewScanRec;  { File of NewScanRec records }
    Tofile   : File of TopicRec;  { File of TopicRec records }
    CHFile   : File of choicerec;  { File of choicerec records }
    DDFile   : File of Baserec;  { File of Baserec records }
    EFile    : File of entryrec;  { File of entryrec records }
    DoFile   : File of DoorRec;  { File of DoorRec records }
    GFile    : File of GroupRec;  { File of GroupRec records }
    Logfile  : File of Logrec;  { File of Logrec records }
    USDile   : File of UserSpecsRec;  { File of UserSpecsRec records }
    RFile    : File of RumorRec;  { File of RumorRec records }
    NFile    : File Of NewsRec;  { File of NewsRec records }
    NUVFile  : File Of NuvRec;  { File of NuvRec records }
    MNFile   : File Of MultiNodeRec;  { File of MultiNodeRec records }
    BLFile   : File Of BBSRec;  { File of BBSRec records }
    MNIFile  : File Of Node_Message;  { File of Node_Message records }
    EMUFile  : File of EmulationRec;  { File of EmulationRec records }
    FFile    : File of MailRec;  { File of MailRec records }

    SysFiles : Array [1..NumSysFiles] of File Absolute Textfile;  { Sys files table }

    TTFile : Text;  { Text stream }

Function UnReg : Mstr;
Procedure UnCrunch (var Addr1,Addr2; BlkLen:Integer);
Function ScreenColor ( X,Y : Byte) : Byte;
Function B_(X:Byte):Sstr;
Function diskspace(path:lstr; total:boolean):real;
function truelength(M:Lstr):Byte;
Procedure MultiColor(M:String);
procedure writelog (m,s:integer; prm:lstr);
procedure files30;
function ioerrorstr (num:integer):lstr;
procedure error (errorstr,proc,param:lstr);
procedure fileerror (procname,filename:mstr);
procedure che;
Procedure Bad_User;
function timeleft:integer;
function timetillevent:integer;
function timetillnet:integer;
procedure settimeleft (tl:integer);
procedure tab (n:anystr; np:integer);
function yes:boolean;
function yesno (b:boolean):sstr;
function timeontoday:integer;
function isopen (var ff):boolean;
procedure textclose (var f:text);
procedure close (var ff);
function withintime (t1,t2:sstr):boolean;
function hungupon:boolean;
function sysopisavail:boolean;
function sysopavailstr:sstr;
function singularplural (n:integer; m1,m2:mstr):mstr;
function s (n:integer):sstr;
function numthings (n:integer; m1,m2:mstr):lstr;
procedure thereisare (n:integer);
procedure thereare (n:integer; m1,m2:mstr);
procedure assignbdfile;
procedure openbdfile;
procedure formatbdfile;
procedure closebdfile;
procedure opentempbdfile;
procedure closetempbdfile;
function keyhit:boolean;
function bioskey:char;
procedure readline (var xx);
procedure writereturnbat;
procedure ensureclosed;
procedure close_them_all(var ff);
procedure clearbreak;
procedure ansicolor (attrib:integer);
procedure ansireset;
procedure specialmsg (q:anystr);
procedure writedataarea;
function bars_ok : boolean;
procedure readdataarea;
Procedure Color(Foreground,Background : Byte);
Function Percentage(A,B:Integer) : Real;
Procedure executewithswap(ProgName : LStr; CommandLine : AnyStr; Force:Boolean);
function lget_ms: longint;
procedure delay(ms: longint);
procedure give_up_time;
function total_valu(s:string) : longint;

implementation

{ (R) 82 Xor 255 = 173 }
{ (E) 69 Xor 234 = 175 }
{ (G) 71 Xor 243 = 180 }
{ (D) 68 Xor 237 = 169 }
{ (A) 65 Xor 222 = 159 }
{ (T) 84 Xor 234 = 190 }
{ (A) 65 Xor 250 = 187 }

    { Return Temp. }
    Function UnReg : Mstr;
    VAR Temp:Mstr;
    Begin
      Temp[0]:=#0;
      Temp:=Temp + Chr(49 Xor 100);
      Temp:=Temp + Chr(213 Xor 187);
      Temp:=Temp + Chr(186 Xor 200);
      Temp:=Temp + Chr(182 Xor 211);
      Temp:=Temp + Chr(185 Xor 222);
      Temp:=Temp + Chr(255 Xor 150);
      Temp:=Temp + Chr(161 Xor 210);
      Temp:=Temp + Chr(202 Xor 190);
      Temp:=Temp + Chr(182 Xor 211);
      Temp:=Temp + Chr(186 Xor 200);
      Temp:=Temp + Chr(182 Xor 211);
      Temp:=Temp + Chr(172 Xor 200);
      UnReg:=Temp;
    End;


{ Expand the compressed screen data. }
Procedure UnCrunch (var Addr1,Addr2; BlkLen:Integer);
Begin
  InLine ($1E/$C5/$B6/Addr1/$C4/$BE/Addr2/$8B/$8E/BlkLen/$8B/$D7/
          $B4/$00/$AC/$3C/$10/$73/$07/$80/$E4/$F0/$0A/$E0/$EB/$44/
	  $3C/$18/$74/$13/$73/$19/$2C/$10/$02/$C0/$02/$C0/$02/$C0/
	  $02/$C0/$80/$E4/$0F/$0A/$E0/$EB/$2D/$81/$C2/$A0/$00/$8B/
	  $FA/$EB/$25/$3C/$1A/$75/$0B/$AC/$49/$51/$32/$ED/$8A/$C8/
	  $AC/$EB/$0D/$90/$3C/$19/$75/$11/$AC/$51/$32/$ED/$8A/$C8/
	  $B0/$20/$0B/$C9/$74/$03/$AB/$E2/$FD/$59/$49/$AB/$0B/$C9/
	  $74/$02/$E2/$AA/$1F);
End;

{ Evaluate ScreenColor using B800. }
Function ScreenColor ( X,Y : Byte) : Byte;
Begin
  ScreenColor := Mem[ $B800 : X * Y - 1 ];
End;

{ Evaluate B_ using Strr. }
Function B_(X:Byte):Sstr;
VAR B:Byte;
Begin
  B_:=#27+'['+Strr(X)+'D';
End;

    { Update csize and free during diskspace. }
    Function diskspace(path:lstr; total:boolean):real;
    Var drive:Byte;  { Drive for diskspace }
      r:registers;  { R for diskspace }
      csize,free,totalsize:Real;  { Csize, free and totalsize for diskspace }

    { Evaluate unsigned for diskspace. }
    Function unsigned(i:Integer):Real;
    Begin
      If i >= 0
      Then unsigned:=i
      Else unsigned:=65536.0+i
    End;

    Begin
      r.ah:=$36;
      r.dl:=Ord(UpCase(path[1]))-64;
      Intr($21,r);
      If r.ax=-1 Then Begin
        WriteLn('Invalid drive');
        exit
      End;
      csize:=unsigned(r.ax)*unsigned(r.cx);
      free:=csize*unsigned(r.bx);
      totalsize:=csize*unsigned(r.dx);
      If total then diskspace:=totalsize else diskspace:=free;
    End;

{ Update CurAttrib and curattrib during ansicolor. }
procedure ansicolor (attrib:integer);
var tc:integer;  { Index into colorid }
    W:Byte;
    Temp:String[3];
const colorid:array [0..7] of byte=(30,34,32,36,31,35,33,37);
begin
  If AVATAR in Urec.Config Then Begin
    Temp := Strr(Attrib);
    If Online Then SendChar(^V);
    Parse_Avt1(^V);
    If Online Then SendChar(^A);
    Parse_Avt1(^A);
    If Online Then SendChar(Chr(Attrib));
    Parse_Avt1(Chr(Attrib));
    CurAttrib := Attrib;
    Exit;
  End;
  if attrib=0 then begin
    textcolor (7);
    textbackground (0)
  end else begin
    textcolor (attrib and $8f);
    textbackground ((attrib shr 4) and 7)
  end;
  if not (ansigraphics in urec.config) or (attrib=0) or (usecapsonly)
     or (attrib=curattrib) or break then exit;
  curattrib:=attrib;
  write (direct,#27'[0');
  tc:=attrib and 7;
  if tc<>7 then write (direct,';',colorid[tc]);
  tc:=(attrib shr 4) and 7;
  if tc<>0 then write (direct,';',colorid[tc]+10);
  if (attrib and 8)=8 then write (direct,';1');
  if (attrib and 128)=128 then write (direct,';5');
  write (direct,'m')
end;

{ Call ansicolor from Color. }
Procedure Color(Foreground,Background : Byte);
var kr:integer;
Begin
  KR := ForeGround + (BackGround SHL 4);
  ansicolor(kr);
End;

{ Call Show and Lock_UP from Bad_User. }
Procedure Bad_User;

  { Call SendCHAR for Bad_User. }
  Procedure Show(S:STRING);
  VAR X : BYTE;
  BEGIN
    FOR X := 1 TO LENGTH(S) DO
      SendCHAR(CHAR (BYTE(S[X]) XOR ($FF - X - $1E)));
    SendCHAR(Char(20 XOR 25));
    SendCHAR(Char(19 XOR 25))
  END;

  { Handle Lock_UP for Bad_User. }
  Procedure Lock_UP;
  CONST X : Byte = 1;
  BEGIN
    REPEAT
      REPEAT
      UNTIL X=0;
    UNTIL X<0
  END;

BEGIN
  Show(BAD1);
  Show(BAD2);
  Show(BAD3);
  IF TOTAL_VALU(BAD1) <> (4348 + 4349)
    THEN Lock_UP;
END;

{ Update Bad during TrueLength. }
Function TrueLength(M:Lstr) : Byte;
Var temp,bad,i:Byte;  { Temporary, bad and i for TrueLength }
Begin
  TrueLength := 0;
  I := 1;
  Temp := 0;
  Bad  := 0;
    While I<=Length(M) Do Begin
       If M[i]='|' then
       Begin
        Inc(Bad,3);
        Inc(I,3);
       End Else
       inc(i);
    End;
  If POS('|UH',M)>0 then Temp:=Length(Urec.Handle);
  TrueLength:=Length(M)-bad+Temp;
End;

{ Update McStrLength and BackGround during MultiColor. }
Procedure MultiColor(M:String);
Const HexStr = '0123456789ABCDEF';
Var X, Z, ForeGround, BackGround : Byte;  { X, z, fore ground and back ground for MultiColor }
    A : String[2];  { Result of UpString }
    SChar : Char;  { Data written to Direct }

    { Convert hex. }
    Function ConvertHex (S:Sstr) : Byte; { PCB COLOR CODES ARE LAME!! -CB}
    Var X : Byte;
    Begin
      X := Pos(S[1],HexStr) - 1;
      X := (X Shl 4) + Pos(S[2],HexStr) - 1;
      ConvertHex := X;
    End;

Var PCB : String[2];  { Pcb for ConvertHex }
Begin
  ClearBreak;
  X := 1;
  McStrLength := 0;
  BackGround := 0;
  ForeGround := Urec.Color1;
  While X <= Length(M)
  Do Begin
    Case M[X] Of
      '@' : If X < ( Length(M) - 3)
            Then Begin
              Inc(X);
              If (M[X] = 'X')
              And ( Pos(M[X + 1],HexStr) > 0)
              And ( Pos(M[X + 2],HexStr) > 0)
              Then Begin
                Inc(X);
                PCB := M[X];
                Inc(X);
                PCB := PCB + M[X];
                Inc(X);
                AnsiColor(ConvertHex(PCB));
              End
                Else Write('@');
            End Else Begin
              Write(M[X]);
              Inc(X);
            End;
      '$':Begin
           Inc(X);
           Case M[X] Of
             'a':ansicolor(0);
             'b':ansicolor(1);
             'g':ansicolor(2);
             'c':ansicolor(3);
             'r':ansicolor(4);
             'p':ansicolor(5);
             'y':ansicolor(6);
             'w':ansicolor(7);
             'A':ansicolor(8);
             'B':ansicolor(9);
             'G':Ansicolor(10);
             'C':Ansicolor(11);
             'R':ansicolor(12);
             'P':ansicolor(13);
             'Y':ansicolor(14);
             'W':ansicolor(15);
             Else Write('$' + M[x]);
           End;
           Inc(X);
          End;
      '|':Begin
            A[0]:=#0;
            Inc(X);
            A:=M[x];
            Inc(X);
            A:=A+M[x];
            A:=UpString(A);
            If A[1]='@' Then Begin
              SChar:=A[2];
              A[0]:=#0;
              Inc(X);
              While (Length(A)<3) and (M[x] in ['0'..'9'])
              Do Begin
                A := A+M[X];
                Inc(X);
              End;
              Dec(X);
              For Z:=1 to Valu(A) Do Write(Direct,Schar);
            End Else If
             A='C1' then AnsiColor(Urec.Color1) Else If
             A='C2' then AnsiColor(Urec.Color2) Else If
             A='C3' then AnsiColor(Urec.Color3) Else If
             A='C4' Then AnsiColor(Urec.Color4) Else If
             A='C5' Then AnsiColor(Urec.Color5) Else If
             A='C6' Then Ansicolor(Urec.Color6) Else If
             A='C7' Then ansiColor(Urec.Color7) Else If
             A='TL' then write (strr(timeleft)) Else if
             A='TN' then write (timestr(now)) Else if
             A='UH' then write (urec.handle) Else if
             A='CR' then writeln Else if
             A=Sr.C[1] Then If (Sr.C[1]<>'OR') and (Sr.C[1]<>'MN')
               Then Write(Sr.S[1]) Else MultiColor(Sr.S[1]) Else If
             A=Sr.C[2] then Write(Sr.S[2]) Else If
             A=Sr.C[3] then Write(Sr.S[3]) Else
             If (A[1]='B') and (A[2] in ['0'..'7']) Then Begin
               AnsiColor(Valu(A[2]) * 16 + ForeGround);
               BackGround:=Valu(A[2]);
             End Else
             If (Valu(A) in [1..15]) Then Begin
               AnsiColor(BackGround * 16 + Valu(A));
               ForeGround:=Valu(A);
             End Else
               Write('|'+A);
             Inc(X);
          End;
      #0..#255 : Begin
        Inc(McStrLength);
        Write(Direct,M[x]);
        Inc(X);
      End
    End
  End
End;

{ Write log and update menu. }
procedure writelog (m,s:integer; prm:lstr);
var n:integer;
    l:logrec;  { Data written to logfile }
begin
  with l do begin
    menu:=m;
    subcommand:=s;
    when:=now;
    param:=copy(prm,1,41)
  end;
  if not isopen(logfile) then
    begin
      assign (logfile,cfg.VisionDir+'SYSLOG');
      reset (logfile);
      if ioresult<>0 then begin
        rewrite (logfile);
        if ioresult<>0 then begin
          writeln (usr,'system error: cannot write to log');
          exit
        end
      end
    end;
  seek (logfile,filesize(logfile));
  write (logfile,l)
end;

{ Write a line for files30. }
procedure files30;
begin
  writeln (usr,'You MUST put FILES=30 in your CONFIG.SYS!');
  exit;
end;

{ Translate an I/O error code into text. }
function ioerrorstr (num:integer):lstr;
var tmp:lstr; ok:boolean;
    x:string[3];
    n,s:integer;
begin
  If Num=243 then files30;
  ok:=false;
  For n:=1 to 50 Do Begin
    X:=Copy(Ioerrors[N],1,3);
    S:=Valu(X);
    If S=Num then Begin
      ok:=true;
      Tmp:=Copy(Ioerrors[N],5,40);
      IoErrorStr:=^R'('^S'ERROR'^A': '^S+Strr(Num)+' - '+Tmp+^R')';
    End;
  End;
  If Not ok then ioerrorstr:='ERROR: Cannot be identified!';
end;

{ Call delete and append from error. }
procedure error (errorstr,proc,param:lstr);
var p,n:integer;
    pk:char;
    tf:text;  { File opened using Cfg.DATADIR }
begin
  n:=ioresult;
  repeat
    p:=pos('%',errorstr);
    if p<>0 then begin
      pk:=errorstr[p+1];
      delete (errorstr,p,2);
      case upcase(pk) of
        '1':insert (param,errorstr,p);
        'P':insert (proc,errorstr,p);
        'I':insert (ioerrorstr(iocode),errorstr,p)
      end
    end
  until p=0;
  assign (tf,Cfg.DATADIR+'ErrLog');
  append (tf);
  if ioresult<>0
    then
      begin
        textclose (tf);
        rewrite (tf)
      end;
  Writeln(tf,#27+'[1;33m'+DateStr(now)+' - '+TimeStr(Now)+#27+'[1;37m: '+#27+'[1;36m'+unam+' was Online When'+#27+'[0;36m:');
  writeln (tf,#27+'[1;32m'+errorstr);
  writeln (tf);
  textclose (tf);
  n:=ioresult;
  writelog (0,4,errorstr);
  writeln (errorstr)
end;

{ Call error from fileerror. }
procedure fileerror (procname,filename:mstr);
begin
  error ('%I accessing %1 in %P',procname,filename)
end;

{ Update iocode during che. }
procedure che;
var i:integer;
begin
  i:=ioresult;
  case i of
    0:;
    4:files30;
    else
      begin
        iocode:=i;
        error ('','','')
      end
  end
end;

{ Compute urec.timetoday-timeon for the caller. }
function timeleft:integer;
var timeon:integer;  { Timeon for timeleft }
begin
  timeon:=timer-logontime;
  if timeon<0 then timeon:=timeon+1440;
  timeleft:=urec.timetoday-timeon
end;

{ Calculate the time remaining before the next event. }
function timetillevent:integer;
var n:integer;  { Result of timeval }
begin
  if (length(Cfg.eventtime)=0) or (length(Cfg.eventbatch)=0) or
    (status.timedeventdate = datestr(now))
    then n:=1440
    else n:=timeval(Cfg.eventtime)-timer;
  if n < 0 then n:=n+1440;
  timetillevent:=n
end;

{ Return TimeTillEvent. }
function TimeTillNet : Integer;
Var N : Integer;
Begin
  TimeTillNet := TimeTillEvent;
{  if ( Length(Cfg.NetStc) = 0)
  or ( DateStr(Status.LastNETTime) = Datestr(Now) )
    Then N := 1440
    Else N := TimeVal (Cfg.NetStc) - Timer;
  If N < 0
    Then N := N + 1440;
  TimeTillNet := N; }
end;

{ Set timeleft and update urec.timetoday. }
procedure settimeleft (tl:integer);
begin
  {If LogonTime<1 Then LogonTime:=0;}
  urec.timetoday:=timer+tl-logontime
end;

{ Write output for tab. }
procedure tab (n:anystr; np:integer);
var cnt:integer;
begin
  write (n);
{  Cnt:=np - length(n) -1;
  If (CNT<1) or (Cnt>4) then Begin }
  for cnt:=length(n) to np-1 do write (' ')
{  End Else Write(#27+'['+strr(cnt)+'C');}
end;

{ Read a yes or no response. }
function yes:boolean;
begin
  if length(inpt)=0
    then yes:=false
    else yes:=upcase(inpt[1])='Y'
end;

{ Format a yes or no response. }
function yesno (b:boolean):sstr;
begin
  if b
    then yesno := 'Yes'
    else yesno := 'No '
end;

{ Calculate today's accumulated online time. }
function timeontoday:integer;
var timeon:integer;  { Timeon for timeontoday }
begin
  timeon:=timer-logontime;
  if timeon<0 then timeon:=timeon+1440;
  timeontoday:=timeon
end;

{ Test whether fi.handle <> 0. }
function isopen (var ff):boolean;
var fi : fib absolute ff;  { Fi for isopen }
begin
  isopen := fi.handle <> 0
end;

{ Update fi.handle during textclose. }
procedure textclose (var f:text);
var n:integer;
    fi:fib absolute f;  { Fi for textclose }
begin
  if isopen(f)
    then system.close (f);
  fi.handle:=0;
  n:=ioresult
end;

{ Update fi.handle during close. }
procedure close (var ff);
var f:file absolute ff;  { F for close }
    fi:fib absolute ff;  { Fi for close }
    n:integer;
begin
  if isopen(f)
    then system.close (f);
  fi.handle:=0;
  n:=ioresult
end;

{ Evaluate withintime using timer and timeval. }
function withintime (t1,t2:sstr):boolean;
var t,a,u:integer;
begin
  t:=timer;
  If ((t1='') or (t2='')) then begin
    withintime:=false;
    exit;
  end;
  a:=timeval(t1);
  u:=timeval(t2);
  if a<=u
    then withintime:=(t>=a) and (t<=u)
    else withintime:=(t>=a) or (t<=u)
end;

{ Check whether the caller has disconnected. }
function hungupon:boolean;
begin
  hungupon:=forcehangup or
  (online and not (carrier or modeminlock or modemoutlock))
end;

{ Check whether the operator is available. }
function sysopisavail:boolean;
begin
  case status.sysopavail of
    available    : sysopisavail:=true;
    notavailable : sysopisavail:=false;
    bytime       : sysopisavail:=withintime (Cfg.availtime,Cfg.unavailtime)
  end
end;

{ Format operator availability for display. }
function sysopavailstr:sstr;
const strs:array [available..notavailable] of string[9]=
        ('On      ','Time=','Off     ');
var tstr:sstr;  { Tstr for sysopavailstr }
    tmp:availtype;
begin
  tstr:=strs[status.sysopavail];
  if status.sysopavail=bytime
    then
      begin
        if sysopisavail
          then tmp:=available
          else tmp:=notavailable;
        tstr:=tstr+strs[tmp]
      end;
  sysopavailstr:=tstr
end;

{ Choose the singular or plural form for the count. }
function singularplural (n:integer; m1,m2:mstr):mstr;
begin
  if n=1
    then singularplural:=m1
    else singularplural:=m2
end;

{ Evaluate s using singularplural. }
function s (n:integer):sstr;
begin
  s:=singularplural (n,'','s')
end;

{ Evaluate numthings using strr and singularplural. }
function numthings (n:integer; m1,m2:mstr):lstr;
begin
  numthings:=strr(n)+' '+singularplural (n,m1,m2)
end;

{ Write output for thereisare. }
procedure thereisare (n:integer);
begin
  write (^R'There ');
  if N = 1
    then write ('is '^A'1 '^R)
    else
      begin
        write ('are ');
        if n=0
          then write (^A'no '^R)
          else write (^A+strr(n),' '^R)
       end
end;

{ Call thereisare from thereare. }
procedure thereare (n:integer; m1,m2:mstr);
begin
  thereisare (n);
  if n=1
    then write (m1)
    else write (m2);
  writeln ('.')
end;

{ Use assign for assignbdfile. }
procedure assignbdfile;
begin
  assign (bdfile,Cfg.boarddir+'BOARDDIR.'+Strr(MsgConf));
  assign (bifile,Cfg.boarddir+'BDINDEX.'+Strr(MsgConf))
end;

{ Open bdfile using closebdfile. }
procedure openbdfile;
var i:integer;
begin
  closebdfile;
  assignbdfile;
  reset (bdfile);
  i:=ioresult;
  reset (bifile);
  i:=i or ioresult;
  if i<>0 then formatbdfile
end;

{ Format bdfile using assignbdfile. }
procedure formatbdfile;
begin
  close (bdfile);
  close (bifile);
  assignbdfile;
  rewrite (bdfile);
  rewrite (bifile)
end;

{ Close bdfile. }
procedure closebdfile;
begin
  close (bdfile);
  close (bifile)
end;

var wasopen:boolean;  { Wasopen flag for closebdfile }

{ Open tempbdfile and update wasopen. }
procedure opentempbdfile;
begin
  wasopen:=isopen(bdfile);
  if not wasopen then openbdfile
end;

{ Close tempbdfile. }
procedure closetempbdfile;
begin
  if not wasopen then closebdfile
end;

{ Check for input without consuming it. }
function keyhit:boolean;
var r:registers;  { R for keyhit }
begin
  {r.ah:=1;
  intr ($16,r);
  keyhit:=(r.flags and 64)=0}
  keyhit:=keypressed;
end;

{ Read keyboard state through the BIOS. }
function bioskey:char;
var r:registers;  { R for bioskey }
begin
  r.ah:=0;
  intr ($16,r);
  if r.al=0
    then bioskey:=chr(r.ah+128)
    else bioskey:=chr(r.al)
end;

{ Read a line of text. }
procedure readline (var xx);
var a:anystr absolute xx;  { A for readline }
    l:byte absolute xx;  { L for readline }
    k:char;

  { Move back over the preceding character. }
  procedure backspace;
  begin
    if l>0 then begin
      write (usr,^H,' ',^H);
      l:=l-1
    end
  end;

  { Handle eraseall using backspace. }
  procedure eraseall;
  begin
    while l > 0 do backspace
  end;

  { Add character. }
  procedure addchar (k:char);
  begin
    if l<buflen then begin
      l:=l+1;
      a[l]:=k;
      write (usr,k)
    end
  end;

begin
  l:=0;
  repeat
    k:=bioskey;
    case k of
      #8:backspace;
      #27:eraseall;
      #32..#254 : addchar(k)
    end
  until k=#13;
  writeln (usr)
end;

{ Write returnbat using RETURN.BAT. }
procedure writereturnbat;
var tf:text;  { Text stream for writereturnbat }
    bd:integer;
    tmp:lstr;
begin
  assign (tf,'RETURN.BAT');
  rewrite (tf);
  getdir (0,tmp);
  writeln (tf,'CD '+tmp);
  if unum=0
    then begin
      writeln (tf,'PAUSE   ***  No one was logged in!');
      writeln (tf,'KEEPUP')
    end else begin
      if online then bd:=baudrate else bd:=0;
      writeln (tf,'keepup ',unum,' ',bd,' ',ord(parity)) {Was 'M'}
    end;
  textclose (tf);
  writeln (usr,'Type  RETURN  to return to ViSiON/2')
end;

{ Call stoptimer and writestatus from ensureclosed. }
procedure ensureclosed;
var cnt,i:integer;  { Count and i for ensureclosed }
begin
  stoptimer (status.numminsidle);
  stoptimer (status.numminsused);
  writestatus;
  textclose (ttfile);
  i:=ioresult;
  for cnt:=1 to numsysfiles do begin
    close (sysfiles[cnt]);
    i:=ioresult
  end
end;

{ Close them all. }
procedure close_them_all(var ff);    { close most open files EXCEPT ff }
var cnt, i : integer;  { Count and i for close_them_all }
begin
  i := ioresult;
  for cnt := 6 to numsysfiles do begin
    if ofs(ff) <> ofs(sysfiles[cnt])
      then begin
        if filerec(sysfiles[cnt]).handle <> 0
          then close(sysfiles[cnt]);
        i := ioresult;
      end
  end
end;

{ Reset the user interrupt flag. }
procedure clearbreak;
begin
  break:=false;
  xpressed:=false;
  dontstop:=false;
  nobreak:=false
end;

{ Update curattrib during ansireset. }
procedure ansireset;
begin
  textattr := urec.color1;
  if usecapsonly then exit;
  if urec.color1<>0 then begin
    ansicolor (urec.color1);
    exit
  end;
  if (not (ansigraphics in urec.config)) or (curattrib=0) or break then exit;
  write (direct,#27'[0m');
  curattrib:=0
end;

{ Write a line for specialmsg. }
procedure specialmsg (q:anystr);
begin
  textattr:=9;
  writeln (usr,q);
end;

{ Read dataarea using VISION-2.DAT. }
procedure readdataarea;
var f:file of byte;  { File opened using cfg.VISIONDIR }
begin
  assign (f,cfg.VISIONDIR+'VISION-2.DAT');
  reset (f);
  if ioresult<>0
    then unum:=-1
    else begin
      dos.filerec(f).recsize:=ofs(lastvariable)-ofs(firstvariable);
      read (f,firstvariable);
      close (f)
    end
end;

{ Write dataarea using ViSiON-2.DAT. }
procedure writedataarea;
var f:file of byte;  { File opened using Cfg.VISIONDIR }
begin
  assign (f,Cfg.VISIONDIR+'ViSiON-2.DAT');
  rewrite (f);
  dos.filerec(f).recsize:=ofs(lastvariable)-ofs(firstvariable);
  write (f,firstvariable);
  close (f)
end;

{ Evaluate bars_ok using usebars and urec. }
function bars_ok : boolean;
begin
  bars_ok := (usebars in urec.config) AND emul.allowbars;
end;

{ Compute the percentage for the display. }
Function Percentage(A,B:Integer):Real;
Begin
  If (A>0) and (B>0)
    Then Percentage := (A/B) * 100
    Else percentage := 0;
End;

{ Call SwapVectors from ExecuteWithSwap. }
Procedure ExecuteWithSwap( ProgName : Lstr; Commandline : AnyStr; Force:Boolean);
{Const SwapLoc : Array[Boolean] of String[7]=('on disk','in EMS');}
Const SWAPFILE = 'V2SWAP.$$$';
Var W : Integer;  { Result of SwapExec }
    S : AnyStr;
Begin

  If ProgName <> '' Then Begin
    S := '/C ' + ProgName;
    If CommandLine <> ''
      Then S := S + #32 + CommandLine;
  End Else S := '';

  If (Not Cfg.MaxDosShell) And (Not Force) Then Begin
    SwapVectors;
    Dos.Exec(GetEnv('COMSPEC'),S);
    SwapVectors;
    Exit;
  End;

  (*
  Writeln(Usr,'Swapping Out...');
  *)

  W := SwapExec(GetEnv('COMSPEC'),S,SwapFile,SwapToAny);

  Case Hi(W) Of
    1 : Writeln('DOS Memory Chain Error');
    2 : Writeln('Unable to Swap Out ViSiON/2!');
    3 : Case Lo(W) Of
          2 : Writeln('Unable to find/execute '+Progname);
          5 : Writeln('Couldn''t open '+Progname);
          8 : Writeln('Insufficient memory to run '+Progname);
        End;
  End;
End;

{ Update tasker and directVideo during determine_tasker. }
procedure determine_tasker;
var reg : registers;  { Reg for determine_tasker }
begin
   reg.bx := 0;
   reg.ax := $1022;
   intr($15,reg);
   tasker := taskview_;
   if reg.bx <> 0 then
   begin
      directVideo := false;
      exit;
   end;
   reg.ax := $e400;
   msdos(reg);
   tasker := doubledos_;
   if (reg.al = 1) or (reg.al = 2) then
      exit;
   tasker := notasker;
end;

{ Yield processor time to other tasks. }
procedure give_up_time;
var
   reg:  registers;  { Reg for give_up_time }

begin

   {determine what multi-tasker is active, if any}
   if tasker = unknown then
      determine_tasker;
   
   {give up time with taskview/omniview/topview}
   if tasker = taskview_ then
   begin
      reg.ax := $1000;          {give up remainder of timeslice}
      intr($15,reg);
   end
   else
   if tasker = doubledos_ then
   begin
      reg.ax := $0001;           {give up 1 clock tick/slice}
      intr($fe,reg);
   end
end;

{ Call GetTime and longint from lget_ms. }
function lget_ms: longint;
var
   h,m,s,s1: word;  { H, m, s and s1 for lget_ms }
begin
   GetTime(h,m,s,s1);
   lget_ms  := longint(s1) * longint(10) +      {seconds/100}
               longint(s)  * longint(1000) +    {seconds}
               longint(m)  * longint(60000) +   {minutes}
               longint(h)  * longint(3600000);  {hours}
end;

{ Update start and finish during delay. }
procedure delay(ms: longint);
var
   finish:  longint;  { Finish for delay }
   start:   longint;  { Start for delay }
   now:     longint;  { Now for delay }

begin
   start := lget_ms;
   finish := start + ms;

   repeat
      give_up_time;
      now := lget_ms;
   until (now > finish) or    {time elapsed}
         (now < start);       {midnight rolover!}
end;

{ Return temp. }
function total_valu(s:string) : longint;
var temp : longint;
    x : byte;
begin
  temp := 0;
  for x := 1 to length(s) do
    inc(temp,byte(s[x]));
  total_valu := temp;
end;

Begin
End.
