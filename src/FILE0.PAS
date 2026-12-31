{$R-,S-,I-,D-,F+,V-,B-,N-,L+,O+ }

Unit File0;
                          {/ low level file area routines /}
Interface

Uses GenTypes;

Procedure SeekAFile(n:Integer);
Function NumAreas : Integer;
Procedure SeekUDFile(N : Integer);
Function NumUDS : Integer;
Procedure LoadUDREC(X : Word);
Procedure AssignUD (Close_It:Boolean);
Function SponsorON : Boolean;
Function GetFName(Path : Lstr; Name : Mstr) : Lstr;
Procedure Getpathname(FName : Lstr; Var Path : Lstr; Var Name : Sstr);
Procedure Clear_Batchdown;
Procedure DoDescrip(VAR Descrip : BigDescrip; FileName : SStr);
Procedure AddFile(ud:udrec);

Const CurArea : Byte = 1;
      Def     : Integer = 0;

Var UD    : UDRec;  { Working UDRec record }
    Index : UDIndexRec;  { Working UDIndexRec record }
    Area  : AreaREC;  { Working AreaREC record }

Implementation

Uses Dos, Crt, MNET, ConfigRT, GenSubs, StatRet, Windows, Subs1, Subs2;

  { Position the area file at the requested record. }
  Procedure SeekAFile(n:Integer);
  Begin
    Seek(AFile,N - 1)
  End;

  { Count the available file areas. }
  Function NumAreas : Integer;
  Begin
    NumAreas := FileSize(afile)
  End;

  { Position the file listing at the selected entry. }
  Procedure SeekUDFile(N : Integer);
  Begin
    Seek(UDfile,N - 1)
  End;

  { Count file area entries. }
  Function NumUDS : Integer;
  Begin
    NumUDs := FileSize(udfile)
  End;

  { Load udrec using SeekUDFile. }
  Procedure LoadUDREC(X : Word);
  Begin
    SeekUDFile(X);
    NRead(UDFile,UD);
    Seek(UDIndex,UD.IndexPTR);
    NRead(UDIndex,Index);
  End;

  { Bind the file handle to the selected area. }
  Procedure AssignUD (Close_It:Boolean);
  Var M:Mstr;
  Begin
    If IsOpen(UDFile) Then
      Close(UDfile);
    M := Cfg.DataDir + 'AREA' + Strr(CurArea) + '.' + Strr(FileConf);
    Assign(UDFile,M);
    If Exist(M)
      Then Reset(UDFile)
      Else Rewrite(UDFile);
  End;

  { Evaluate SponsorON using Match and Area. }
  Function SponsorON : Boolean;
  Begin
    SponsorON := Match(Area.Sponsor,Unam) OR ISSYSOP;
  End;

  { Retrieve f name. }
  Function GetFName(Path : Lstr; Name : Mstr) : Lstr;
  Var L : Lstr;
  Begin
    L := Path;
    If Length(l)<>0 Then
      If Not(l[Length(l)] In [':','\']) Then
    l := l + '\';
    l := l + name;
    GetFName:=l
  End;

  { Split a file specification into its path and name. }
  Procedure Getpathname(FName : Lstr; Var Path : Lstr; Var Name : Sstr);
  Var _Name: NameStr;  { Name for Getpathname }
      _Ext : ExtStr ;  { Extension for Getpathname }
  Begin
    FSplit(fname,path,_name,_ext);
    Name := _name + _ext ;
  End;

  { Clear batchdown and update FilesInBatch. }
  Procedure Clear_Batchdown;
  Begin
    FilesInBatch := 0;
    FillChar(BatchDown^,SizeOf(BatchDown^),0);
  End;

  { Update BeginWithSpacesOk during DoDescrip. }
  Procedure DoDescrip(VAR Descrip : BigDescrip; FileName : SStr);
  Var K : Char;

    { Write output for DoDescrip. }
    Procedure Clr;
    Begin
      Write(#27+'[K');
    End;

  Begin
    AnsiCls;
    Writeln(^R'File Description Of'^A': '^S+FileName+'  '^R'['^A'Q'^R']uits'^M);
    For K := ^A to ^J Do
      Writeln(^R'['^A+Char(Ord(K) + 64)+^R'] : '+Descrip[Ord(K)]);
    Repeat
      GoXy(1,1);
      K := Upcase(WaitForChar(False));
      If K In ['A'..'J'] Then Begin
        GoXy(1,14);
        BeginWithSpacesOk := True;
        WriteLn(^R'Old Description ('^S'Line '+Strr(Ord(K)-64)+^R'): '^S+Descrip[Ord(K)-64]);
        WriteStr(^R'New Description ('^S'Line '+Strr(Ord(K)-64)+^R'): *');
        If Inpt = '' Then Begin
          WriteStr('Set to Null? !');
          If Yes
            Then Descrip[Ord(K) - 64] := '';
        End Else Descrip[Ord(K) - 64] := Inpt;
        BeginWithSpacesOk := False;
        GoXy(1,14);
        Clr; Writeln; Clr; Writeln; Clr;
        GoXy(7,Ord(K) - 62);
        Clr;
        Write(Descrip[Ord(K) - 64]);
      End;
    Until (K = 'Q') or (HungUpOn);
  End;

  { Add file and update UD.IndexPtr. }
  Procedure AddFile(ud:udrec);
  Var Lock : Boolean;  { Lock from LockFile }
  Begin
    UD.IndexPtr := FileSize(UDIndex);
    Lock := LockFile(UDFile,MNLock);
    SeekUDFile(NumUds + 1);
    NWrite(UDFile,UD);
    Lock := LockFile(UDFile,MNUNLock);
    Lock := LockFile(UDIndex,MNLock);
    Seek(UDIndex,FileSize(UDIndex));
    NWrite(UDIndex,Index);
    Lock := LockFile(UDIndex,MNUNLock);
    Inc(Log.ULoads);
  End;

Begin
End.