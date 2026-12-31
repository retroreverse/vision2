{ Message area conversion. }
{$I- V-}

Program MesFix;

Uses Dos, Crt, GenTypes, ConfigRt, General;

Type BulRec71 = Record
       Title,  { Title in BulRec71 }
       Leftby,  { Leftby in BulRec71 }
       Sentto,  { Sentto in BulRec71 }
       Status,  { Status in BulRec71 }
       Realname : Mstr;  { Account holder's real name }
       When,  { When in BulRec71 }
       Line : Longint;  { Line in BulRec71 }
       Anon,  { Anon in BulRec71 }
       Recieved,  { Recieved in BulRec71 }
       V2_Net,  { V2 net in BulRec71 }
       FidoNet : Boolean;  { Fido net flag in BulRec71 }
       Plevel,  { Plevel in BulRec71 }
       Repnumber : Integer;  { Repnumber in BulRec71 }
       Origin1,  { Origin1 in BulRec71 }
       Origin2 : Lstr;  { Origin2 in BulRec71 }
       Replies : Byte;  { Replies in BulRec71 }
       Id : Word  { ID in BulRec71 }
     End;

     BulRec = Record
       Title,  { Title in BulRec }
       Leftby,  { Leftby in BulRec }
       Sentto,  { Sentto in BulRec }
       Status,  { Status in BulRec }
       Realname : Mstr;  { Account holder's real name }
       When,  { When in BulRec }
       Line : Longint;  { Line in BulRec }
       Anon,  { Anon in BulRec }
       Recieved,  { Recieved in BulRec }
       V2_Net,  { V2 net in BulRec }
       FidoNet,  { Fido net in BulRec }
       Scanned : Boolean;  { Scanned flag in BulRec }
       Plevel,  { Plevel in BulRec }
       Repnumber : Integer;  { Repnumber in BulRec }
       Origin1,  { Origin1 in BulRec }
       Origin2 : Lstr;  { Origin2 in BulRec }
       Replies : Byte;  { Replies in BulRec }
       Id : Word  { ID in BulRec }
     End;

Var
  OldFile : File Of BulREC71;  { File of BulREC71 records }
  NewFile : File Of BulREC;  { File of BulREC records }
  AFile   : File of BoardREC;  { File of BoardREC records }
  Area    : BoardREC;  { Working BoardREC record }
  Old     : BulREC71;  { Old in MESFIX }
  New     : BulREC;  { Working BulREC record }
  X,Y     : Integer;  { X and y }

  { Convert the selected message area to the new record layout. }
  Procedure Convert_Area(Which,Conf : Byte);
  Var F : File;  { File opened using Cfg.BoardDir }
      X : Byte;
      I : Word;
  Begin
    Writeln('Converting Message Area: ',Area.BoardName);
    If Not Exist(Cfg.BoardDir + Area.ShortName + '.' + Strr(Conf))
      Then Exit;
    Assign(F,Cfg.BoardDir + Area.ShortName + '.'+Strr(Conf));
    Rename(F,Cfg.BoardDir + 'TEMP');
    I := IoResult;
    Close(OldFile);
    Assign(OldFile,Cfg.BoardDir + 'TEMP');
    Reset(OldFile);
    I := IoResult;
    Assign(Newfile,Cfg.BoardDir + Area.ShortName + '.' + Strr(Conf));
    ReWrite(NewFile);
    I := IoREsult;
    For X := 1 to FileSize(OldFile)
    Do Begin
      Seek(OldFile,X-1);
      Read(OldFile,Old);
      FillChar(New,SizeOf(New),0);
      NEW.Title := OLD.Title;
      NEW.Leftby := OLD.LeftBy;
      NEW.Sentto := OLD.SentTo;
      NEW.Status := OLD.Status;
      NEW.Realname := OLD.RealName;
      NEW.When := OLD.When;
      NEW.Line := OLD.Line;
      NEW.Anon := OLD.Anon;
      NEW.Recieved := OLD.Recieved;
      NEW.V2_Net := OLD.V2_NET;
      NEW.FidoNet := OLD.FIDONET;
      NEW.Scanned := TRUE;
      NEW.Plevel := OLD.PLevel;
      NEW.Repnumber := OLD.RepNumber;
      NEW.Origin1 := OLD.Origin1;
      NEW.Origin2 := OLD.Origin2;
      NEW.Replies := OLD.Replies;
      NEW.Id := OLD.ID;
      Write(NewFile,New);
    End;
    Close(NewFile);
    Close(OldFile);
    Erase(OldFile);
    I := IoResult;
  End;

Var I : Word;
Begin
  ClrScr;
  ReadCfg;
  TextAttr := 9;
  Writeln('ViSiON/2 Message HEADER Convertor - (Add''s SCANNED Variable)');
  Writeln('Only Run This Program ONCE!');
  Write('Hit Enter to Continue or Ctrl-Break Now: ');
  Readln;

  X := 1;
  Repeat
    If Exist(Cfg.BoardDir + 'BOARDDIR.'+Strr(X))
    Then Begin
      Assign(AFile,Cfg.BoardDir + 'BOARDDIR.'+Strr(X));
      Reset(AFile);
      For Y := 1 to FileSize(AFile)
      Do Begin
        Seek(AFile,Y-1);
        Read(AFile,Area);
        Convert_Area(Y,X);
      End;
      Close(AFile);
    End;
    Inc(X);
  Until (X > 20);

End.