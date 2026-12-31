{ File area record conversion. }
{$M $5555,0,0}
{$I- V-}

Program FileFix;

Uses Dos, Crt, GenTypes, ConfigRt, General;

Type OldUDRec = Record
       Sentby,  { Sentby in OldUDRec }
       Password,  { Password in OldUDRec }
       Sendto : Mstr;  { Intended recipient }
       When,  { When in OldUDRec }
       WhenRated : Longint;  { When rated in OldUDRec }
       Group,  { Group in OldUDRec }
       Filename : Sstr;  { Filename in OldUDRec }
       Path : String[50];  { Path in OldUDRec }
       Points : Integer;  { Points in OldUDRec }
       FileSize : Longint;  { Length of the file in bytes }
       Descrip : BigDescrip;  { Descrip in OldUDRec }
       DownLoaded : Integer;  { Down loaded in OldUDRec }
       Crash,  { Crash in OldUDRec }
       Newfile,  { Newfile in OldUDRec }
       SpecialFile,  { Special file in OldUDRec }
       Return : Boolean  { Return flag in OldUDRec }
     End;

Var
  OldFile : File Of OldUDRec;  { File of OldUDRec records }
  NewFile : File Of UDRec;  { File of UDRec records }
  AFile   : File of AreaRec;  { File of AreaRec records }
  IFile   : File of UDIndexREC;  { File of UDIndexREC records }
  Area    : AreaRec;  { Working AreaRec record }
  Old     : OldUDRec;  { Working OldUDRec record }
  New     : UDRec;  { Working UDRec record }
  Index   : UDIndexREC;  { Working UDIndexREC record }
  X,Y     : Byte;  { X and y }

  { Convert the selected file area to the new record layout. }
  Procedure Convert_Area(Which,Conf : Byte);
  Var F : File;  { File opened using Cfg.DataDir }
      X : WORD;
      I : Word;
  Begin
    Writeln('Converting Area: ',Area.Name);
    If Not Exist(Cfg.DataDir + 'AREA' + Strr(Which) + '.' + Strr(Conf))
      Then Exit;
    Assign(F,Cfg.DataDir + 'AREA'+Strr(Which)+'.'+Strr(Conf));
    Rename(F,Cfg.DataDir + 'TEMP');
    I := IoResult;
    Close(OldFile);
    Assign(OldFile,Cfg.DataDir + 'TEMP');
    Reset(OldFile);
    I := IoResult;
    Assign(Newfile,Cfg.DataDir + 'AREA'+Strr(Which)+'.'+Strr(Conf));
    ReWrite(NewFile);
    I := IoREsult;
    For X := 1 to FileSize(OldFile)
    Do Begin
      Seek(OldFile,X-1);
      Read(OldFile,Old);
      FillChar(New,SizeOf(New),0);
      FillChar(Index,SizeOf(Index),0);
      New.Filename      := Old.Filename;
      New.Path          := Old.Path;
      Index.Password    := Old.Password;
      Index.SentBy      := Old.SentBy;
      Index.SendTo      := Old.SendTo;
      New.When          := Old.When;
      New.WhenRated     := Old.WhenRated;
      Index.Points      := Old.Points;
      New.FileSize      := Old.FileSize;
      Index.Descrip     := Old.Descrip;
      Index.Downloaded  := Old.Downloaded;
      Index.Crash       := Old.Crash;
      Index.Return      := Old.Return;
      Index.SpecialFile := Old.SpecialFile;
      Index.NewFile     := Old.NewFile;
      NEW.INDEXPTR      := FILESIZE(IFile);
      Write(NewFile,New);
      Write(IFile,Index);
    End;
    Close(NewFile);
    Close(OldFile);
    Erase(OldFile);
    I := IoRESULT;
  End;

Var I : Word;
Begin
  ClrScr;
  ReadCfg;
  TextAttr := 9;
  Writeln('ViSiON/2 File Area Convertor - CONVERTS OLD 10 LINE VERSION TO NEW FORMAT!');
  Writeln('If you do not have ten line descriptions run FILEFIX.EXE FIRST.');
  Write('Hit Enter to Continue or Ctrl-Break Now: ');
  Readln;

  X := 1;
  Repeat
    If Exist(Cfg.DataDir + 'AREADIR.'+Strr(X))
    Then Begin
      Assign(IFile,Cfg.DataDir + 'AREAINDX.'+STRR(X));
      REWRITE(IFILE);
      Assign(AFile,Cfg.DataDir + 'AREADIR.'+Strr(X));
      RESET(AFILE);
      For Y := 1 to FileSize(AFile)
      Do Begin
        Seek(AFile,Y-1);
        Read(AFile,Area);
        Convert_Area(Y,X);
      End;
      Close(AFile);
      Close(IFile);
    End;
    Inc(X);
  Until (X > 20);

  ClrScr;
  Writeln;
  Writeln('All Done.');
End.