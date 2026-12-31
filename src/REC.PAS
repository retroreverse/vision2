{ Cypher Version 1.07 }

Const MaxMessageSize = 200;         (* Total Number of Message Lines   *)
      CBaudS:Array [1..7] of Longint =
        (1200,2400,4800,9600,19200,38400,57600);

Type  BaudRateTyp = (B1200,B2400,B4800,B9600,B19200,B38400,
                     B57600);
      BaudRateSet = Set of BaudRateTyp;
      CCIndex = Record
        Indx:LongInt;  { +0x00 Indx in CCIndex }
        Len:Word;  { Length in CCIndex }
      End;

Const BaudRateArr : Array [B1200..B57600] of LongInt =
                    (1200,2400,4800,9600,19200,38400,57600);

(* Cypher BBS Multi-Node *)
      MaxNodes = 10;                (* Maximum # of Cypher Multi-Nodes *)
      MaxSend_Lines = 70;           (* Maximum Node Chat Buffer Lines  *)
      ChatDoneStr = 'IZZZ DONEE';   (* Done with Multi-Node Chat Str   *)
      Browse = 'Browsing';          (* Browsing String                 *)
      Node_Denied = 'REQ DENIED';   (* Request Denied String!          *)

      AnsiModes:Array [0..2] Of String[6] = ('None  ','ANSI  ','Avatar');
      ProtTypes:Array [0..2] of String =
      ('Available','Not Available','Not Batch');
      NetArray : Array[0..3] of String = ('VizNET     ','CelerityNET','FidoNET    ',
                                          'All        ');
      BoardType: Array[0..3] of String = ('Public','Private','Pvt-Pub',
                                          'Read-Only');
      Months_A : Array[1..12] of String[20] = ('January','February','March',
                                               'April','May','June','July',
                                               'August','September','October',
                                               'November','December');
      N_Days   : Array [1..7] of String[10] = ('Sunday',  'Monday',
                                               'Tuesday', 'Wednesday',
                                               'Thursday','Friday',
                                               'Saturday');
Type LStr      = String[80];      { String of 80 Chars }
     DStr      = String[45];      { String of 45 Chars }
     MStr      = String[30];      { String of 30 Chars }
     SStr      = String[15];      { String of 15 Chars }

     AvailType = (Available,Bytime,NotAvailable);
     MsgArray  = Array [1..MaxMessageSize] of Lstr;
     VoteArry  = Array [1..10] of Byte;
     InfoArry  = Array [1..5] of Integer;
     LastArry  = Array [0..40,1..40] of Word;
     Days      = Array [1..7] of Boolean;

     MenuPtr   = ^MenuItem;   { The Prompt is Found in PROMPTS.PRM }
                              { Where it's Like                    }
     MNURec    = Record       { MAIN: Prompt Here                  }
       Task      : Byte;  { +0x00 Task in MNURec }
       ClrScrn,  { Clr scrn in MNURec }
       AutoRun   : Boolean;  { Auto run flag in MNURec }
       Extra     : String[20];  { Extra in MNURec }
       Executer  : Char;  { Executer in MNURec }
       Level     : Integer;  { Level in MNURec }
       Flags     : String[26];  { Flags in MNURec }
     End;

     MenuItem  = Record
       Menu      : MNURec;  { +0x00 Menu in MenuItem }
       Next      : MenuPtr;  { Next in MenuItem }
     End;

     PackedTimeRec = Record
       Date,Time:Word;  { +0x00 Date and time in PackedTimeRec }
     End;

     UserRec = Record
       Handle,MailTo,Note,State,City:Mstr;  { +0x00 Handle, mail to, note, state and city in UserRec }
       RealName:Lstr;  { Account holder's real name }
       Password:Sstr;  { Password in UserRec }
       VoiceNum,DataNum:String[14];  { Voice number and data number in UserRec }
       Expiration,Birth:String[8];  { Expiration and birth in UserRec }
       Flags:String[26];  { Flags in UserRec }
       Level,HiLevel,HiUdr,Calls,Posts,EMail,TimeToday,UdLevel,UdPoints,  { Level, hi level, hi udr, calls, posts, e mail, time today, ud level and ud points in UserRec }
       Uploads,Downloads,HackAttempts,LastMessages,LastUps:Integer;  { Uploads, downloads, hack attempts, last messages and last ups in UserRec }
       Downk,Upk,Laston,LastNow:Longint;  { Downk, upk, laston and last now in UserRec }
       TotalTime:Real;  { Total time in UserRec }
       Voted:VoteArry;  { Voted in UserRec }
       RegularColor,PromptColor,StatColor,InputColor,Prompt2Color,  { Regular color, prompt color, stat color, input color and prompt2 color in UserRec }
       WindwBordColor,WindwStatColor,WindwMenuColor,SLength:Byte;  { Windw bord color, windw stat color, windw menu color and s length in UserRec }
       Newuser:Boolean;  { Newuser flag in UserRec }
       Ansi:Byte;     { 0 = None, 1 = ANSI, 2 = Avatar }
       Clear,FSEditor,MailBox,Expert,HotKey,Block,Cent,Shadow,Lowered,  { Clear, fs editor, mail box, expert, hot key, block, cent, shadow and lowered in UserRec }
       UsePlaque,OwnPrompt,Full_Newscan,DeleteAble:Boolean;  { Use plaque, own prompt, full newscan and delete able flag in UserRec }
       InfoForm:InfoArry;  { Info form in UserRec }
       LastRead:LastArry;  { Last read in UserRec }
       YourPrompt:Lstr;  { Your prompt in UserRec }
       File_Config_Bits:Byte;  { Bits: 01 = Filename, 02 = Cost,  04 = Size,
                                       08 = Uploader, 16 = Group, 32 = When,
                                       64 = Description }
       CypherVersion:Sstr;  { Cypher version in UserRec }
     End;

     Message = Record
       LeftTo,  { Left to in Message }
       LeftBy     : MStr;  { Left by in Message }
       Title      : MStr;  { Title in Message }
       When       : LongInt;  { When in Message }
       Anon,  { Anon in Message }
       Private    : Boolean;  { Private flag in Message }
       NumLines   : Integer;  { Number of lines }
       Text       : MsgArray;  { Text in Message }
       ContextID  : Word;          { Random Number Between 2..60000 }
     End;


     NUVoteRec = Record
       UserName:MStr;  { +0x00 User name in NUVoteRec }
       YesVote,NoVote,Form:Integer;  { Yes vote, no vote and form in NUVoteRec }
       WhoVoted:Array [1..20] of MStr;  { Who voted entries in NUVoteRec }
     End;

     LevelRec = Record
       Level,Lower,UserTime,Conf,Udr,XPcr,DPcr:Integer;  { +0x00 Level through d pcr in LevelRec }
       Status:Sstr;  { Status in LevelRec }
       FExp:Boolean;  { F exp flag in LevelRec }
     End;

     ActionLog_Rec = Record
       Action:Lstr;  { +0x00 Action in ActionLog_Rec }
       When:Longint;  { When in ActionLog_Rec }
     End;

     ProtocolRec = Record
       Key:String[1];  { +0x00 Key in ProtocolRec }
       Name,ProtFile:Sstr;  { Name and prot file in ProtocolRec }
       Upcommand,Downcommand,LogFile:Lstr;  { Upcommand, downcommand and log file in ProtocolRec }
       Status:Integer;  { Status in ProtocolRec }
     End;

     MailRec = Record
       Title,SentBy,SentTo:Mstr;  { +0x00 Title, sent by and sent to in MailRec }
       When:Longint;  { When in MailRec }
       Index:Word;  { Index in MailRec }
       Anon,Read:Boolean;  { Anon and read flag in MailRec }
     End;

     AreaRec = Record
       Name,AreaDir:Lstr;  { +0x00 Name and area directory in AreaRec }
       ASysop,Flags:Mstr;  { A sysop and flags in AreaRec }
       Level,Files:Integer;  { Level and files in AreaRec }
       FBytes:LongInt;  { F bytes in AreaRec }
       Upload,Download,FreeArea:Boolean;  { Upload, download and free area flag in AreaRec }
     End;

     UdRec = Record
       FileName:SStr;  { +0x00 File name in UdRec }
       Path:Lstr;  { Path in UdRec }
       SentBy,SentTo:Mstr;  { Sent by and sent to in UdRec }
       Descrip:Array [1..5] Of DStr;  { Descrip entries in UdRec }
       DLPass:SStr;  { Download pass in UdRec }
       Group:String[4];  { Group in UdRec }
       Points:Integer;  { Points in UdRec }
       When,Filesize:Longint;  { When and filesize in UdRec }
       NewFile:Boolean;  { New file flag in UdRec }
     End;

     BQueue = ^BatchRec;

     BatchRec = Record
       BR   : UDRec;  { +0x00 Br in BatchRec }
       Next : BQueue;  { Next in BatchRec }
     End;

     MAreaRec = Record
       Name,Sysop:Mstr;  { +0x00 Name and sysop in MAreaRec }
       Level,AutoDel,PostLvl,SysLvl,NetCode,BrdType:Integer;  { Level through brd type in MAreaRec }
       Flags,SysFlags:String[26];  { Flags and sys flags in MAreaRec }
       FidoNET_NetNode:SStr;  { Fido net net node in MAreaRec }
       Fido_Directory:LStr;  { Fido directory in MAreaRec }
       FidoNetOrigin:String[60];  { Fido net origin in MAreaRec }
       EchoNet,RealNames:Boolean;  { Echo net and real names flag in MAreaRec }
     End;

     MsgRec = Record
       Title:Lstr;  { +0x00 Title in MsgRec }
       Leftby,LeftTo:Mstr;  { Leftby and left to in MsgRec }
       When:Longint;  { When in MsgRec }
       Anon,Received,Private:Boolean;  { Anon, received and private flag in MsgRec }
       Location:Word;  { Location in MsgRec }
       PLvl:Integer;  { P lvl in MsgRec }
       Id:Word;  { ID in MsgRec }
       Where1,Where2:Lstr;  { Where1 and where2 in MsgRec }
     End;

     FRRec = Record              { File Requests Record Structure }
       Entry1:String[40];  { +0x00 Entry1 in FRRec }
       Entry2:String[30];  { Entry2 in FRRec }
       When:LongInt;  { When in FRRec }
     End;

     RumorRec = Record
       Rumor:String[78];  { +0x00 Rumor in RumorRec }
       Sentby:Mstr;  { Sender's name }
       Extra:Lstr;  { Extra in RumorRec }
       Title,DateBy:Sstr;  { Title and date by in RumorRec }
       Anonr:Boolean;  { Anonr flag in RumorRec }
     End;

     InfoRec = Record
       InfoDescrip:String[38];  { +0x00 Info descrip in InfoRec }
       InfoLevel:Integer;  { Info level in InfoRec }
       Forced:Boolean;  { Forced flag in InfoRec }
     End;

     FBackRec = Record
       Title,SentBy,LeftTo:Mstr;  { +0x00 Title, sent by and left to in FBackRec }
       When:Longint;  { When in FBackRec }
       Location:Word;  { Location in FBackRec }
     End;

     ConfRec = Record
       Name:Mstr;  { +0x00 Name in ConfRec }
       Password:Sstr;  { Password in ConfRec }
       Level:Integer;  { Level in ConfRec }
       Flags:String[26];  { Flags in ConfRec }
     End;

     NewsRec = Record
       Level:Integer;  { +0x00 Level in NewsRec }
       Location:Word;  { Location in NewsRec }
       LessPCR,LessUDR:Integer;  { Less pcr and less udr in NewsRec }
       From:Mstr;  { From in NewsRec }
       Title:String[28];  { Title in NewsRec }
       Flags:String[26];  { Flags in NewsRec }
       When:Longint;  { When in NewsRec }
       AllRead:Boolean;  { All read flag in NewsRec }
     End;

     BBSRec = Record
       Name:String[40];  { +0x00 Name in BBSRec }
       Number,Ware:String[12];  { Number and ware in BBSRec }
       Maxbaud:String[5];  { Maxbaud in BBSRec }
       Leftby:Mstr;  { Leftby in BBSRec }
     End;

     TopicRec = record
       TopicName:Lstr;  { +0x00 Topic name in TopicRec }
       Flags:String[26];  { Flags in TopicRec }
       NumVoted,MLev:Integer;  { Number voted and m lev in TopicRec }
       AllowAdd:Boolean;  { Allow add flag in TopicRec }
     End;

     ChoiceRec = Record
       Choice:Mstr;  { +0x00 Selected option }
       Numvoted:Integer;  { Numvoted in ChoiceRec }
     End;

     LastRec = Record
       Name:Mstr;  { +0x00 Name in LastRec }
       CallNum,When:Longint;  { Call number and when in LastRec }
       Baud:Sstr;  { Serial connection speed }
     End;

     StatRec = Record
       StatInfo:String[60];  { +0x00 Stat info in StatRec }
       SysopAvail:AvailType;  { Sysop avail in StatRec }
       LastDayUp:Sstr;  { Last day up in StatRec }
       NumCallers,NumDaysUp,CallsToday,EMails,NewUsers,NewMail,NewFeedBack,  { Number callers, number days up, calls today, e mails, new users, new mail and new feed back in StatRec }
       NewCalls,NewPosts,NewUploads,TotMessages,TotFiles:Word;  { New calls, new posts, new uploads, tot messages and tot files in StatRec }
       NumMinsIdle,NumMinsUsed,NumMinsXfer:MinuteRec;  { Number mins idle, number mins used and number mins transfer in StatRec }
       Msgs,Fls,Netted_Today:Integer;  { Messages, fls and netted today in StatRec }
       NetEventDate,DailyEventDate:Sstr;  { Net event date and daily event date in StatRec }
       More_Events:Array [1..5] of Sstr;  { More events entries in StatRec }
     End;