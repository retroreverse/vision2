{ Shared BBS types and record layouts. }
{$R-,S-,I-,D-,F-,V-,B-,N-,L+ }

Unit GenTypes;

Interface

Uses Dos;

Const Versionnum = '0.84b';
      VisVer = 'vo.84b';
      Version = 'ViSiON/2 vo.84 BETA - Sub-Version: A';
      ThisVersionCode = 84;
      MaxUsers = 30000;
      MaxMessageSize = 100;
      MaxLastCallers = 20;
      MaxTopics = 10;
      Maxcats = 10;
      Maxcatalogsize = 50;
      Maxgroupsize = 50;
      Maxsyslogdat = 125;
      Maxsyslogsize = 1000;

      E_Door = 3;
      E_Controlbreak = 9;
      e_badconfig = 100;
      e_fatalfileerror = 90;

{ All of these are extended keystroke values. }

      Breakoutchar=    0;   {Control-Break}
      Chatchar=        60;  {F1}
      Sysopcomchar=    59;  {F2}
      Vertchatchar=    61;  {F3}
      Linechat=        62;  {F4}
      Sysnextchar=     65;  {F7}
      Timelockchar=    66;  {F8}
      Inlockchar=      67;  {F9}
      Outlockchar=     68;  {F10}
      Printerechochar= 114; {Ctrl-PrtSc}
      Availtogglechar= 30;  {Alt-A}
      Bottomchar=      48;  {Alt-B}
      Gotodoschar=     32;  {Alt-D}
      Texttrapchar=    18;  {Alt-E}
      Hangupchar=      35;  {Alt-H}
      Notimechar=      37;  {Alt-K}
      Lesstimechar=    38;  {Alt-L}
      Moretimechar=    50;  {Alt-M}
      Tempsysopchar=   20;  {Alt-T}
      Linenoisechar=   44;  {Alt-Z}
      Leftarrow=       75;
      Rightarrow=      77;
      Uparrow=         72;
      Downarrow=       80;

Type AnyStr = String[255];
     Lstr   = String[80];
     Mstr   = String[30];
     Sstr   = String[15];

     AutoSig = Array[1..5] Of Lstr;

     AccessType = (bylevel,
                   keepout,
                   letin,
                   invalid);

     Availtype = (available,
                  bytime,
                  notavailable);

     ConfigType = (lowercase,
                   eightycols,
                   linefeeds,
                   postprompts,
                   moreprompts,
                   asciigraphics,
                   ansigraphics,
                   udsysop,
                   bulletinsysop,
                   votingsysop,
                   emailsysop,
                   doorssysop,
                   mainsysop,
                   databasesysop,
                   wanted,
                   hotkeys,
                   showtime,
                   vt52,
                   fseditor,
                   no_net,
                   no_udsec,
                   no_msgsec,
                   no_rumors,
                   no_email,
                   no_chat,
                   no_ul,
                   no_dl,
                   usebars,
                   showrumors,
                   Avatar);

     GroupClass = (publicgroup,
                   privategroup,
                   personalgroup);

     Voteset = Array [1..maxtopics] Of Byte;
     BoardOrder = Array [0..255] of byte;

Type UserRec = Record
      Handle : Mstr;  { +0x00 Handle in UserRec }
      Realname : String[40];  { Account holder's real name }
      Password : Mstr;  { Password in UserRec }
      Phonenum : String[15];  { Contact telephone number }
      SysOpNote : String[35];  { Sys op note in UserRec }
      PrivateNote : String[50];  { Private note in UserRec }
      Prompt : Lstr;  { Prompt in UserRec }
      Expires,  { Expires in UserRec }
      Laston : Longint;  { Most recent login }
      Timbank,  { Timbank in UserRec }
      Numon,  { Numon in UserRec }
      Timetoday,  { Timetoday in UserRec }
      NUp,  { N up in UserRec }
      Ndn,  { Ndn in UserRec }
      Nbu,  { Nbu in UserRec }
      Uploads,  { Uploads in UserRec }
      Downloads : Integer;  { Downloads in UserRec }
      Totaltime : Real;  { Totaltime in UserRec }
      Voted : Voteset;  { Voted in UserRec }
      UDLevel,  { Ud level in UserRec }
      UDPoints,  { Ud points in UserRec }
      Level,  { Level in UserRec }
      TimePerDay : Integer;  { Time per day in UserRec }
      EmailAnnounce : LongInt;  { Email announce in UserRec }
      Infoform : Array[1..5] of LongInt;  { Infoform entries in UserRec }
      Color1,  { Color1 in UserRec }
      Color2,  { Color2 in UserRec }
      Color3,  { Color3 in UserRec }
      Color4,  { Color4 in UserRec }
      Color5,  { Color5 in UserRec }
      Color6,  { Color6 in UserRec }
      Color7,  { Color7 in UserRec }
      DisplayLen,  { Display length in UserRec }
      Graphics : Byte;  { Graphics in UserRec }
      Config : Set of Configtype;  { Config in UserRec }
      KUp,  { K up in UserRec }
      KDown:longint;  { K down in UserRec }
      UDKratio,  { Ud kratio in UserRec }
      UDFratio,  { Ud fratio in UserRec }
      Pcr,  { Pcr in UserRec }
      MsgLength,  { Message length in UserRec }
      HackAttempts,  { Hack attempts in UserRec }
      LastRevision : Integer;  { Last revision in UserRec }
      MsgHdr,  { Message header in UserRec }
      DefMsgConf,  { Default message conference in UserRec }
      DefFileConf : Byte;  { Default file conference in UserRec }
      Lastnummsgs,  { Lastnummsgs in UserRec }
      Lastnumfiles : Integer;  { Lastnumfiles in UserRec }
      FileList : Array [1..9] of Boolean;  { File list entries in UserRec }
      DefProto : Char;  { Default proto in UserRec }
      Flags : String[26]; { A-Z Flags }
      KDownToday : Longint;  { K down today in UserRec }
      MaxQwk,  { Maximum QWK in UserRec }
      DailyKBLimit : Integer;  { Daily KB limit in UserRec }
      PlayLottery,  { Play lottery in UserRec }
      UseDemons : Boolean;  { Use demons flag in UserRec }
      DemonChance,  { Demon chance in UserRec }
      ListType : Byte;  { List type in UserRec }
      TimeLock : Boolean;  { Time lock flag in UserRec }
      AutoSig : LongInt;  { Auto sig in UserRec }
     End;

     UserSpecsRec = Record
       Name : mstr;  { +0x00 Name in UserSpecsRec }
       MinLevel,  { Minimum level in UserSpecsRec }
       MaxLevel,  { Maximum level in UserSpecsRec }
       MinLaston,  { Minimum laston in UserSpecsRec }
       MaxLaston : integer;  { Maximum laston in UserSpecsRec }
       MinPcr,  { Minimum pcr in UserSpecsRec }
       MaxPcr : real  { Maximum pcr in UserSpecsRec }
     End;

     MailPtrRec = Record
       TextPtr : Longint;  { +0x00 Text pointer in MailPtrRec }
       Deleted : Boolean;  { Deleted flag in MailPtrRec }
       TotalLines : Integer;  { Total lines in MailPtrRec }
     End;

     BoardRec = Record
       Boardname,  { Boardname in BoardRec }
       Sponsor,  { Sponsor in BoardRec }
       Postflags,  { Postflags in BoardRec }
       Areaflags,  { Areaflags in BoardRec }
       NetName : Mstr;  { Net name in BoardRec }
       Level,  { Level in BoardRec }
       Plevel,  { Plevel in BoardRec }
       Messages,  { Messages in BoardRec }
       Autodel : Integer;  { Autodel in BoardRec }
       EchoType,  { Echo type in BoardRec }
       Echo : Byte;  { Echo in BoardRec }
       Shortname,  { Shortname in BoardRec }
       Address : Sstr;  { Address in BoardRec }
       Fido_Dir : Lstr;  { Fido directory in BoardRec }
       UseNet : Boolean;  { Use net flag in BoardRec }
       LastScan : Longint;  { Last scan in BoardRec }
       OriginLine : String[50];  { Origin line in BoardRec }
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

     MailRec = Record
       Title,  { Title in MailRec }
       Sentby : Mstr;  { Sender's name }
       When : Longint;  { When in MailRec }
       Anon,  { Anon in MailRec }
       Read,  { Read in MailRec }
       Return : Boolean;  { Return flag in MailRec }
       SentTo,  { Sent to in MailRec }
       FileIndex : Integer;  { File index in MailRec }
       Line : Longint;  { Line in MailRec }
     End;

     CataLogRec = Record
       NumMail,  { Number mail in CataLogRec }
       Additional : Integer;  { Additional in CataLogRec }
       Mail : Array [1..maxcatalogsize] of MailRec  { Mail entries in CataLogRec }
     End;

     GroupRec = Record
       Name : Mstr;  { +0x00 Name in GroupRec }
       Class : Groupclass;  { Class in GroupRec }
       Creator,  { Creator in GroupRec }
       NumMembers : Integer;  { Number members in GroupRec }
       Members : Array [1..maxgroupsize] of integer  { Members entries in GroupRec }
     End;

     Message = Record
       Text : Array[1..MaxMessageSize] Of Lstr;  { +0x00 Text entries in Message }
       Title,  { Title in Message }
       SendTo : Mstr;  { Intended recipient }
       Note : Lstr;  { Note in Message }
       Anon : Boolean;  { Anon flag in Message }
       NumLines : Integer;  { Number of lines }
       Add_AutoSig : Boolean;  { Add auto sig flag in Message }
     End;

     TopicRec = Record
       TopicName : Lstr;  { +0x00 Topic name in TopicRec }
       NumVoted,  { Number voted in TopicRec }
       AddLevel : Integer;  { Add level in TopicRec }
       Mandatory : Boolean  { Mandatory flag in TopicRec }
     End;

     ChoiceRec = Record
       Choice : Lstr;  { +0x00 Selected option }
       NumVoted : Integer  { Number voted in ChoiceRec }
     End;

     RumorRec = Record
       Title,  { Title in RumorRec }
       Author,  { Author in RumorRec }
       Author2 : Mstr;  { Author2 in RumorRec }
       Rumor : Lstr;  { Rumor in RumorRec }
       When : Longint;  { When in RumorRec }
       Level : Integer;  { Level in RumorRec }
     End;

     LastRec = Record
       Name : Mstr;  { +0x00 Name in LastRec }
       Callnum : Integer;  { Callnum in LastRec }
       When : longint;  { When in LastRec }
       MinsOn : Word;  { Mins on in LastRec }
       Baud : Lstr;  { Serial connection speed }
       AC : String[3]  { Ac in LastRec }
     End;

     BaseRec = Record
       Numcats,  { Numcats in BaseRec }
       Numents,  { Numents in BaseRec }
       Level : Integer;  { Level in BaseRec }
       BaseName : Mstr;  { Base name in BaseRec }
       Catnames : Anystr  { Catnames in BaseRec }
     End;

     EntryRec = Record
       Data : Anystr;  { +0x00 Data in EntryRec }
       When : Longint;  { When in EntryRec }
       AddedBy : Integer  { Added by in EntryRec }
     end;

     ParsedEntry = Array [1..maxcats] of anystr;

     BigDescrip = Array[1..10] Of String[48];

     UDRec = Record             { 1 File per Area }
       FileName : String[12];  { +0x00 File name in UDRec }
       Path     : String[50];  { Path in UDRec }
       When     : Longint;  { When in UDRec }
       WhenRated: Longint;  { When rated in UDRec }
       FileSize : Longint;  { Length of the file in bytes }
       IndexPtr : Word  { Index pointer in UDRec }
     End;

     UDIndexRec = Record        { 1 File per Conference }
       Sentby,  { Sentby in UDIndexRec }
       Password,  { Password in UDIndexRec }
       Sendto       : Mstr;  { Intended recipient }
       Points       : Integer;  { Points in UDIndexRec }
       Descrip      : BigDescrip;  { Descrip in UDIndexRec }
       DownLoaded   : Integer;  { Down loaded in UDIndexRec }
       Crash,  { Crash in UDIndexRec }
       Newfile,  { Newfile in UDIndexRec }
       SpecialFile,  { Special file in UDIndexRec }
       Return       : Boolean  { Return flag in UDIndexRec }
     End;

     AreaRec = record
       Name,  { Name in AreaRec }
       XmodemDir : Lstr;  { Xmodem directory in AreaRec }
       Flag,  { Flag in AreaRec }
       Upflag,  { Upflag in AreaRec }
       Downflag,  { Downflag in AreaRec }
       Sponsor,  { Sponsor in AreaRec }
       Password : Mstr;  { Password in AreaRec }
       Level,  { Level in AreaRec }
       TotalUDs : Integer;  { Total u ds in AreaRec }
       Uploads,  { Uploads in AreaRec }
       Downloads : Boolean;  { Downloads flag in AreaRec }
       Leech : Boolean  { Leech flag in AreaRec }
     End;

     WindowRec = Record
       X1,Y1,  { X1 and y1 in WindowRec }
       X2,Y2,  { X2 and y2 in WindowRec }
       CX,CY,  { Cx and cy in WindowRec }
       Color : Byte  { Color in WindowRec }
     End;

     Fib = TextRec;

     DoorRec = Record
       Name      : Mstr;  { +0x00 Name in DoorRec }
       Level,  { Level in DoorRec }
       NumUsed   : Integer;  { Number used in DoorRec }
       Info      : LongInt;  { Info in DoorRec }
       BatchName : Lstr;  { Batch name in DoorRec }
       GetParams,  { Get params in DoorRec }
       Full_Drop : Boolean;  { Full drop flag in DoorRec }
     End;

     MinuteRec = Record
       Started : Boolean;  { +0x00 Started flag in MinuteRec }
       StarteDat : Integer;  { Starte dat in MinuteRec }
       Total : Real  { Total in MinuteRec }
     End;

     LogRec = Record
       Menu,  { Menu in LogRec }
       Subcommand : Integer;  { Subcommand in LogRec }
       Param : String[41];  { Param in LogRec }
       When : Longint  { When in LogRec }
     end;

     SysLogDatRec = record
       Menu,  { Menu in SysLogDatRec }
       Subcommand : Integer;  { Subcommand in SysLogDatRec }
       Text : Mstr  { Text in SysLogDatRec }
     End;

     ProtoRec = Record
       Letter : Char;  { +0x00 Letter in ProtoRec }
       Desc : String[30];  { Description in ProtoRec }
       ProgName : String[12];  { Prog name in ProtoRec }
       CommFmt : String[60];  { Comm fmt in ProtoRec }
     End;

     Newsrec = Record
        Level,  { Level in Newsrec }
        MaxLevel : Integer;  { Maximum level in Newsrec }
        Location : LongInt;  { Location in Newsrec }
        From : Mstr;  { From in Newsrec }
        When : Longint;  { When in Newsrec }
        Title : String[28];  { Title in Newsrec }
        Always : Boolean;  { Always flag in Newsrec }
      End;

    NuvRec = Record
      Who : Mstr;  { +0x00 Who in NuvRec }
      Voters : Array[1..30] of Mstr;  { Voters entries in NuvRec }
      Comment : Array[1..30] of String[50];  { Comment entries in NuvRec }
      Votes : Array[1..30] of Boolean;  { Votes entries in NuvRec }
      TotalVoters : Byte;  { Total voters in NuvRec }
      When : Longint;  { When in NuvRec }
    End;

    BBSRec = Record
      Name,  { Name in BBSRec }
      Leftby : Mstr;  { Leftby in BBSRec }
      Baud : String[4];  { Serial connection speed }
      Phone : String[12];  { Phone in BBSRec }
      Ware : Sstr;  { Ware in BBSRec }
      Extended : Longint;  { Extended in BBSRec }
    End;

     Node_Net_Rec = Record
       Pass,  { Pass in Node_Net_Rec }
       Name  : Mstr;  { Name in Node_Net_Rec }
       Phone : String[12];  { Phone in Node_Net_Rec }
       Baud  : Word;  { Serial connection speed }
       LastDate : Longint;  { Last date in Node_Net_Rec }
       Node  : String[10];  { Node in Node_Net_Rec }
       BaseSelection : Array[1..255] Of Boolean;  { Base selection entries in Node_Net_Rec }
       Send  : Boolean;  { Send flag in Node_Net_Rec }
       Conference,  { Conference in Node_Net_Rec }
       Dial_Tries,  { Dial tries in Node_Net_Rec }
       Second_Delay,  { Second delay in Node_Net_Rec }
       Delay_Before_Send : Byte;  { Delay before send in Node_Net_Rec }
     End;

     Node_Rec = Record
       Bul : BulRec;  { +0x00 Bul in Node_Rec }
       NetIdNum : Byte;  { Net ID number in Node_Rec }
       Name : Sstr;  { Name in Node_Rec }
     End;

     NewScanRec = Record
       Name : Mstr;  { +0x00 Name in NewScanRec }
       LastRead : Array[0..255] of Word;  { Last read entries in NewScanRec }
       NewScanConfig,  { New scan config in NewScanRec }
       Access1,  { Access1 in NewScanRec }
       Access2,  { Access2 in NewScanRec }
       FileNewScan : Set Of Byte;  { File new scan in NewScanRec }
     End;

     MultiNodeRec = Record
       Name,  { Name in MultiNodeRec }
       Status : Mstr;  { Status in MultiNodeRec }
       AC : String[3];  { Ac in MultiNodeRec }
       Baud : String[20];  { Serial connection speed }
     End;

     Node_Message = Record
       Message : Lstr;  { +0x00 Message in Node_Message }
       Author  : Mstr;  { Author in Node_Message }
       Receiver: Mstr;  { Receiver in Node_Message }
       When    : Longint;  { When in Node_Message }
       NodeFrom: Byte;  { Node from in Node_Message }
       NukeNode: Boolean;  { Nuke node flag in Node_Message }
     End;

     EmulationRec = Record
       Name       : Mstr;  { +0x00 Name in EmulationRec }
       TextDir    : Lstr;  { Text directory in EmulationRec }
       AllowBars  : Boolean;  { Allow bars flag in EmulationRec }
       MinLevel,  { Minimum level in EmulationRec }
       MaxLevel   : Integer;  { Maximum level in EmulationRec }
       E_Flags    : String[26];  { E flags in EmulationRec }
       Identity   : Byte;  { Identity in EmulationRec }
     End;

     BatchRec = Record
       Filename : Sstr;  { +0x00 Filename in BatchRec }
       Path : String[50];  { Path in BatchRec }
       By : Mstr;  { By in BatchRec }
       Points : Integer;  { Points in BatchRec }
       Mins : Real;  { Mins in BatchRec }
       Size : Longint;  { Size in BatchRec }
       WholeFileName : Lstr;  { Whole file name in BatchRec }
       Area,Filenum : Integer;  { Area and filenum in BatchRec }
       Conf : Byte;  { Conference in BatchRec }
     End;

     BatchList = Array[1..1] of BatchRec;

     MenuRec=                               { *.MNU : Menu records }
     Record
       HelpMenu       : String[12];         { tutorial help file }
       Acs            : Mstr;               { access requirements }
       Title          : String[20];         { title of menu }
       Password       : SStr;               { password required }
       File_Name,                           { name of command file }
       FallBack       : String[8];          { fallback menu }
       ForceHelpLevel : Integer;            { forced help level for menu }
       ClrScrBefore,  { Clr scr before in GENTYPES }
       UsePrompt      : Boolean;  { Use prompt flag in GENTYPES }
       Prompt1        : Lstr;  { Prompt1 in GENTYPES }
       Prompt2        : Lstr;  { Prompt2 in GENTYPES }
       Mes_Conf,  { Mes conference in GENTYPES }
       File_Conf      : Byte;  { File conference in GENTYPES }
       Force_HotKey   : Boolean;  { Force hot key flag in GENTYPES }
     End;

     CommandRec=                            { *.CFG : Command records }
     Record
       Descrip  : Mstr;                     { description of command }
       Keys     : Sstr;                     { key(s) to activate command }
       Command  : Lstr;                     { command-execution keys }
       Acs      : Mstr;                     { access requirements }
       Hidden   : Boolean                   { is command hidden? }
     End;

     CommandArray = Array[1..1] Of CommandRec;

     BaudRateType = (b300,
                     b600,
                     b1200,
                     b2400,
                     b4800,
                     b9600,
                     b19200,
                     b38400,
                     b57600,
                     b115200);

     BaudSet = Set Of BaudRateType;

Const BaudArray : Array [b300..b115200] of Longint =
      (300,
       600,
       1200,
       2400,
       4800,
       9600,
       19200,
       38400,
       57600,
       115200);

      FirstBaud = b300;
      LastBaud  = b115200;

      FilesInBatch : Byte = 0;

      RegSysOp  : Mstr = 'þ';
      RegBBS    : Lstr = 'ú';

Var   ConnectStr : Anystr;  { Connect string in GENTYPES }
      BatchDown  : ^BatchList;  { Pointer to batch down storage }
      Commands   : ^CommandArray;  { Pointer to commands storage }

Implementation

Begin
  Commands := NIL;
End.
