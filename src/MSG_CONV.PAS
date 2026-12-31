{$R-,S+,I-,D+,F-,V-,B-,N-,L+ }
{$M 20048,0,1024}

Program NewMsgs;          (* Text Conversion Program v1.0á *)
                          (* Written By: Crimson Blade *)

Uses Dos,
     Crt,
     ConfigRt,
     GenTypes,
     StatRet,
     MDosIO,
     General;

Var TextFile : File Of Lstr;  { File of Lstr records }
    MailFile : File Of MailPtrRec;  { File of MailPtrRec records }
    LastMailFile,  { Last mail file for MSG_CONV }
    LastTextFile : Lstr;  { Last text file in MSG_CONV }

  { Set up the file name for subsequent I/O. }
  Procedure AssignName(Txt,MailName : Sstr);
  Var CurTextFile,  { Current text file for AssignName }
      CurMailFile : Lstr;  { Current mail file for AssignName }
  Begin
    CurTextFile := Cfg.TextDir + Txt;
    CurMailFile := Cfg.Textdir + MailName;
    If (CurTextFile <> LastTextFile) Or (CurMailFile <> LastMailFile)
    Then Begin
      Assign(TextFile,CurTextFile);
      If Not Dos_Exists(CurTextFile)
        Then Rewrite(TextFile)
        Else Reset(TextFile);
      Assign(MailFile,CurMailFile);
      If Not Dos_Exists(CurMailFile)
        Then Rewrite(MailFile)
        Else Reset(MailFile);
    End;
    LastTextFile := CurTextFile;
    LastMailFile := CurMailFile;
  End;

  { Return Size after calling AssignName. }
  Function MakeText (Txt,MailName : SStr; OverRide : Lstr) : LongInt;
  Var Size : Longint;  { Record position for TextFile }
      X,Line : Byte;  { X and line for MakeText }
      Temp : Word;
      T : Text;  { File opened using OverRide }
      S : String;
      L : LStr;  { Data written to TextFile }
      TooLong : Boolean;  { Too long flag for MakeText }
      Mail : MailPtrRec;  { Data written to MailFile }
  Begin

    AssignName(Txt,MailName);

    MakeText := -1;

    FillChar(Mail,SizeOf(Mail),0);

    Size := FileSize(TextFile);
    Mail.TextPtr := Size;

    Seek(TextFile,Size);

      TooLong := False;
      Mail.TotalLines := 0;

      If Not Dos_Exists(OverRide)
        Then Exit;

      Assign(T,OverRide);
      Reset(T);

      While Not Eof(T) Do Begin
        Readln(T,S);
        TooLong := Length(S) > 80;
        L := S;
        Write(TextFile,L);
        Inc(Mail.TotalLines);
      End;

      Close(T);

      If TooLong Then
        Writeln(^M'The maximum line length is 80 characters!'^M);

    Size := FileSize(MailFile);
    Seek(MailFile,Size);
    Write(MailFile,Mail);

    MakeText := Size;
  End;

  { Extract the filename from the supplied path. }
  Function FName(Sector : LongInt) : Sstr;
  Var N : Sstr;
  Begin
    Str(Sector,N);
    FName := N + '.MSG';
  End;

  { Change base and update Bul.Line. }
  Procedure Change_Base( Name : Mstr; CurFileName : Sstr; Conf : Byte );
  Var BulFile : File Of BulRec;  { File opened using Cfg.BoardDir }
      Bul : BulRec;  { Data read from BulFile }
      X,Y : Word;
      S1,S2 : Lstr;  { S1 and s2 for Change_Base }
  Begin
    If Not Dos_Exists(Cfg.BoardDir + CurFileName + '.' + Strr(Conf))
      Then Exit;

    Assign(BulFile,Cfg.BoardDir + CurFileName + '.' + Strr(Conf));
    Reset(BulFile);

    If FileSize(BulFile) <= 0
      Then Begin
        Close(BulFile);
        Exit;
      End;

    Writeln('þ Converting Base: ',Name);

    S1 := CurFileName + '.T' + Strr(Conf);
    S2 := CurFileName + '.M' + Strr(Conf);

    For X := 0 To ( FileSize(BulFile) - 1 )
    Do Begin
      Seek(BulFile,X);
      Read(BulFile,Bul);
      Bul.Line := MakeText(S1,S2,Cfg.TextDir + FName(Bul.Line));
      Seek(BulFile,X);
      Write(BulFile,Bul);
    End;
    Close(BulFile);
    Close(TextFile);
    Close(MailFile);
  End;

  { Change message bases using Change_Base. }
  Procedure Change_Message_Bases( Conf : Byte );
  Var BDFile : File Of BoardRec;  { File opened using Cfg.BoardDir }
      Board : BoardRec;  { Data read from BDFile }
      X : Word;
  Begin
    If Not Dos_Exists(Cfg.BoardDir + 'BOARDDIR.' + Strr(Conf))
      Then Exit;
    Assign(BDFile,Cfg.BoardDir + 'BOARDDIR.' + Strr(Conf));
    Reset(BDFile);
    For X := 1 to FileSize(BDFile)
    Do Begin
      Seek(BDFile,X - 1);
      Read(BDFile,Board);
      Change_Base(Board.BoardName,Board.ShortName,Conf);
    End;
    Close(BDFile);
  End;

  { Change all conferences using Change_Message_Bases. }
  Procedure Change_All_Conferences;
  Var X : Byte;
  Begin
    Writeln('Packing Message Bases, Conference #1');
    If Cfg.MaxMsgConf < 1
      Then Change_Message_Bases(1)
      Else For X := 1 to Cfg.MaxMsgConf
      Do Begin
        If X > 1
          Then Writeln('Packing Message Bases, Conference #'+Strr(X));
        Change_Message_Bases(X);
      End
  End;

  { Change e mail using EMAIL.TXT and EMAIL.MAP. }
  Procedure Change_EMail;
  Var EMailFile : File Of MailRec;  { File opened using Cfg.DataDir }
      EMail : MailRec;  { Data read from EMailFile }
      X,Y : Word;
  Begin
    If Not Dos_Exists(Cfg.DataDir + 'MAIL.')
      Then Exit;
    Assign(EMailFile,Cfg.DataDir + 'MAIL.');
    Reset(EMailFile);
    If FileSize(EMailFile) <= 0 Then Begin
      Close(EMailFile);
      Exit;
    End;
    Writeln('þ Converting E-Mail...');
    For X := 1 To ( FileSize(EMailFile) - 1 )
    Do Begin
      Seek(EMailFile,X);
      Read(EMailFile,EMail);
      Email.Line := MakeText('EMAIL.TXT','EMAIL.MAP',Cfg.TextDir + FName(EMail.Line));
      Seek(EMailFile,X);
      Write(EMailFile,EMail);
    End;
    Close(EMailFile);
    Close(TextFile);
    Close(MailFile);
  End;

  { Change feed back using FEEDBACK.TXT and FEEDBACK.MAP. }
  Procedure Change_FeedBack;
  Var EMailFile : File Of MailRec;  { File opened using Cfg.DataDir }
      EMail : MailRec;  { Data read from EMailFile }
      X,Y : Word;
  Begin
    If Not Dos_Exists(Cfg.DataDir + 'FEEDBACK.')
      Then Exit;
    Assign(EMailFile,Cfg.DataDir + 'FEEDBACK.');
    Reset(EMailFile);
    If FileSize(EMailFile) <= 0 Then Begin
      Close(EMailFile);
      Exit;
    End;
    Writeln('þ Converting Feedback...');
    For X := 0 To ( FileSize(EMailFile) - 1 )
    Do Begin
      Seek(EMailFile,X);
      Read(EMailFile,EMail);
      Email.Line := MakeText('FEEDBACK.TXT','FEEDBACK.MAP',Cfg.TextDir + FName(EMail.Line));
      Seek(EMailFile,X);
      Write(EMailFile,EMail);
    End;
    Close(EMailFile);
    Close(TextFile);
    Close(MailFile);
  End;

  { Change news using NEWS.TXT and NEWS.MAP. }
  Procedure Change_News;
  Var NewsFile : File Of NewsRec;  { File opened using Cfg.DataDir }
      News : NewsRec;  { Data read from NewsFile }
      X,Y : Word;
  Begin
    If Not Dos_Exists(Cfg.DataDir + 'NEWS.')
      Then Exit;
    Assign(NewsFile,Cfg.DataDir + 'NEWS.');
    Reset(NewsFile);
    If FileSize(NewsFile) <= 0
    Then Begin
      Close(NewsFile);
      Exit;
    End;
    Writeln('þ Converting News...');
    For X := 0 To ( FileSize(NewsFile) - 1 )
    Do Begin
      Seek(NewsFile,X);
      Read(NewsFile,News);
      News.Location := MakeText('NEWS.TXT','NEWS.MAP',Cfg.TextDir + FName(News.Location));
      Seek(NewsFile,X);
      Write(NewsFile,News);
    End;
    Close(NewsFile);
    Close(TextFile);
    Close(MailFile);
  End;

  { Access STATUS.DAT. }
  Procedure Nuke_AutoMess;
  Var SFile : File Of StatRec;  { File opened using Cfg.VisionDir }
      Stat : StatRec;  { Data read from SFile }
  Begin
    If Not Dos_Exists(Cfg.VisionDir + 'STATUS.DAT')
      Then Exit;
    Assign(SFile,Cfg.VisionDir + 'STATUS.DAT');
    Reset(SFile);
    Read(SFile,Stat);
    Stat.ToNext := -1;
    Seek(SFile,0);
    Write(SFile,Stat);
    Close(SFile);
  End;

  { Update U.EmailAnnounce during Nuke_Forms. }
  Procedure Nuke_Forms;
  Var UFile : File Of UserRec;  { File opened using Cfg.DataDir }
      U : UserRec;  { Data read from UFile }
      X,Y : Byte;
  Begin
    If Not Dos_Exists(Cfg.DataDir + 'USERS.')
      Then Exit;
    Assign(UFile,Cfg.DataDir + 'USERS.');
    Reset(UFile);
    Writeln('þ One Moment...');
    For X := 1 to FileSize(UFile) - 1
    Do Begin
      Seek(UFile,X);
      Read(UFile,U);
      For Y := 1 to 5
        Do U.Infoform[y] := -1;
      U.EmailAnnounce := -1;
      Seek(UFile,X);
      Write(UFile,U);
    End;
    Close(UFile);
  End;

  { Access BBSLIST.DAT. }
  Procedure Nuke_BBS;
  Var F : File;  { File opened using Cfg.Datadir }
  Begin
    Assign(F,Cfg.Datadir + 'BBSLIST.DAT');
    Erase(F);
  End;

Var F : File;  { File opened using Cfg.Datadir }
Begin
  Writeln('Text Conversion Program, 0.69 -> 0.70á');
  Writeln('For use with ViSiON/2 BBS Only!');
  Writeln('Written By Crimson Blade'#10#13);
  Writeln;
  ReadCfg;
  LastTextFile := '';
  Change_All_Conferences;
  Change_EMail;
  Change_Feedback;
  Change_News;
  Nuke_AutoMess;
  Nuke_Forms;
  Nuke_BBS;
  Assign(F,'MSG_CONV.EXE');
  Erase(F);
End.