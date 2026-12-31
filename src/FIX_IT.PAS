{ Legacy account record maintenance. }
{$I-}

Program FiX_iT;

Uses Dos,GenTypes;

Type OldUserRec=Record
      Handle:Mstr;  { +0x00 Handle in OldUserRec }
      Realname:String[40];  { Account holder's real name }
      Password:Mstr;  { Password in OldUserRec }
      Phonenum:String[15];  { Contact telephone number }
      SysOpNote:String[35];  { Sys op note in OldUserRec }
      PrivateNote:String[50];  { Private note in OldUserRec }
      Prompt:lstr;  { Prompt in OldUserRec }
      Expires,  { Expires in OldUserRec }
      Laston:Longint;  { Most recent login }
      Timbank,  { Timbank in OldUserRec }
      Numon,  { Numon in OldUserRec }
      Timetoday,  { Timetoday in OldUserRec }
      nup,  { Nup in OldUserRec }
      ndn,  { Ndn in OldUserRec }
      nbu,  { Nbu in OldUserRec }
      uploads,  { Uploads in OldUserRec }
      downloads:integer;  { Downloads in OldUserRec }
      totaltime:real;  { Totaltime in OldUserRec }
      Voted:voteset;  { Voted in OldUserRec }
      udlevel,  { Udlevel in OldUserRec }
      udpoints,  { Udpoints in OldUserRec }
      level,  { Level in OldUserRec }
      beepedpwd:integer;  { Beepedpwd in OldUserRec }
      emailannounce:LongInt;  { Emailannounce in OldUserRec }
      infoform:array[1..5] of LongInt;  { Infoform entries in OldUserRec }
      color1,  { Color1 in OldUserRec }
      color2,  { Color2 in OldUserRec }
      color3,  { Color3 in OldUserRec }
      color4,  { Color4 in OldUserRec }
      color5,  { Color5 in OldUserRec }
      color6,  { Color6 in OldUserRec }
      color7,  { Color7 in OldUserRec }
      displaylen,  { Displaylen in OldUserRec }
      graphics:byte;  { Graphics in OldUserRec }
      Config:Set of Configtype;  { Config in OldUserRec }
      kup,  { Kup in OldUserRec }
      kdown:longint;  { Kdown in OldUserRec }
      UDKratio,  { Ud kratio in OldUserRec }
      UDFratio,  { Ud fratio in OldUserRec }
      Pcr,  { Pcr in OldUserRec }
      msglength,  { Msglength in OldUserRec }
      hackattempts,  { Hackattempts in OldUserRec }
      lastrevision:integer;  { Lastrevision in OldUserRec }
      MsgHdr,  { Message header in OldUserRec }
      DefMsgConf,  { Default message conference in OldUserRec }
      DefFileConf:Byte;  { Default file conference in OldUserRec }
      Lastnummsgs,  { Lastnummsgs in OldUserRec }
      Lastnumfiles:integer;  { Lastnumfiles in OldUserRec }
      FileList:Array [1..9] of Boolean;  { File list entries in OldUserRec }
      DefProto:Char;  { Default proto in OldUserRec }
      Flags:String[26]; { A-Z Flags }
      KDownToday:Longint;  { K down today in OldUserRec }
      MaxQwk,  { Maximum QWK in OldUserRec }
      DailyKBLimit:Integer;  { Daily KB limit in OldUserRec }
      PlayLottery:Boolean  { Play lottery flag in OldUserRec }
     End;

Var U : File Of UserRec;  { File of UserRec records }
    Trunc : Integer;  { Trunc in FIX_IT }
Begin
  Assign(U,'USERS');
  Reset(U);
  If IoResult<>0 Then Begin
    Writeln('File ''USERS'' not found..');
    Close(U);
    Exit;
  End;
  Writeln;
  Writeln;
  Writeln('This program truncates the user list...');
  Write('Enter Record # to truncate From : ');
  Readln(Trunc);
  Seek(U,Trunc);
  Truncate(U);
  Close(U);
  Writeln('User List has been truncated..');
End.
