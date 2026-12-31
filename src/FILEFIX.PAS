{ File area conversion. }
{$I- V-}

Program FileFix;

Uses Dos, Crt, GenTypes, ConfigRt, General;

Type OldUDRec = Record
       Sentby,  { Sentby in OldUDRec }
       Password,  { Password in OldUDRec }
       Sendto : Mstr;  { Intended recipient }
       When,  { When in OldUDRec }
       Whenrated : Longint;  { Whenrated in OldUDRec }
       Group,  { Group in OldUDRec }
       Filename : Sstr;  { Filename in OldUDRec }
       Path : String[50];  { Path in OldUDRec }
       Points : Integer;  { Points in OldUDRec }
       Filesize : Longint;  { Length of the file in bytes }
       Descrip : Lstr;  { Descrip in OldUDRec }
       Downloaded : Integer;  { Downloaded in OldUDRec }
       Crash,  { Crash in OldUDRec }
       Newfile,  { Newfile in OldUDRec }
       Specialfile,  { Specialfile in OldUDRec }
       Return : Boolean  { Return flag in OldUDRec }
     End;

     BigDescrip = Array[1..10] Of String[48];

     UDRec = record
       Sentby,  { Sentby in UDRec }
       Password,  { Password in UDRec }
       Sendto : Mstr;  { Intended recipient }
       When,  { When in UDRec }
       WhenRated : Longint;  { When rated in UDRec }
       Group,  { Group in UDRec }
       Filename : Sstr;  { Filename in UDRec }
       Path : String[50];  { Path in UDRec }
       Points : Integer;  { Points in UDRec }
       FileSize : Longint;  { Length of the file in bytes }
       Descrip : BigDescrip;  { Descrip in UDRec }
       DownLoaded : Integer;  { Down loaded in UDRec }
       Crash,  { Crash in UDRec }
       Newfile,  { Newfile in UDRec }
       SpecialFile,  { Special file in UDRec }
       Return : Boolean  { Return flag in UDRec }
     End;

Var
  OldFile : File Of OldUDRec;  { File of OldUDRec records }
  NewFile : File Of UDRec;  { File of UDRec records }
  AFile : File of AreaRec;  { File of AreaRec records }
  Area : AreaRec;  { Working AreaRec record }
  Old : OldUDRec;  { Working OldUDRec record }
  New : UDRec;  { Working UDRec record }
  Index : SearchRec;  { Working SearchRec record }
  U : UserRec;  { Working UserRec record }
  UFile : File of UserRec;  { File of UserRec records }
  X,Y : Byte;  { X and y }

  { Convert the selected file area to the new record layout. }
  Procedure Convert_Area(Which,Conf : Byte);
  Var F : File;  { File opened using Cfg.DataDir }
      X : Byte;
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
      New.Filename := Old.Filename;
      New.Path := Old.Path;
      New.Password := Old.Password;
      New.SentBy := Old.SentBy;
      New.SendTo := Old.SendTo;
      New.When := Old.When;
      New.WhenRated := Old.WhenRated;
      New.Points := Old.Points;
      New.FileSize := Old.FileSize;
      FillChar(New.Descrip,SizeOf(New.Descrip),0);
      New.Descrip[1] := Old.Descrip;
      New.Downloaded := Old.Downloaded;
      New.Crash := Old.Crash;
      New.Return := Old.Return;
      New.SpecialFile := Old.SpecialFile;
      New.NewFile := Old.NewFile;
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
  Writeln('ViSiON/2 File Area Convertor - v69-70A to v70B (Add''s 10 Line Description)');
  Writeln('Only Run This Program ONCE!');
  Write('Hit Enter to Continue or Ctrl-Break Now: ');
  Readln;

  X := 1;
  Repeat
    If Exist(Cfg.DataDir + 'AREADIR.'+Strr(X))
    Then Begin
      Assign(AFile,Cfg.DataDir + 'AREADIR.'+Strr(X));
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

  ClrScr;
  Writeln('- Fixing User Configrable File Listings -');
  I := IoResult;
  Assign(UFile,Cfg.DataDir + 'USERS');
  Reset(UFile);
  If IoResult <> 0 Then Begin
    Writeln('Fatal Error: Unable to find USERS.');
    Exit;
  End;
  For X := 1 to ( FileSize(UFile) - 1) Do Begin
    Seek(UFile,X);
    Read(UFile,U);
    Writeln('Updateing: ',U.Handle);
    FillChar(U.FileList,SizeOf(U.FileList),0);
    For Y := 1 to 5
      Do U.FileList[y] := True;
    Seek(UFile,X);
    Write(UFile,U);
  End;
  Close(UFile);
  Writeln;
  Writeln('All Done.');
End.