{ Legacy configuration and string loading. }
{$R-,S-,I-,D-,F+,V-,B-,N-,L+ }

unit configrt;

interface

uses GenTypes, DosMem;

Type ConfigSetType=Record
    Versioncode:byte;  { +0x00 Versioncode in ConfigSetType }
    Longname,  { Longname in ConfigSetType }
    Shortname,  { Shortname in ConfigSetType }
    Sysopname,  { Sysopname in ConfigSetType }
    Visiondir,  { Visiondir in ConfigSetType }
    Textdir,  { Textdir in ConfigSetType }
    Uploaddir,  { Uploaddir in ConfigSetType }
    Boarddir,  { Boarddir in ConfigSetType }
    Overlaypath,  { Overlaypath in ConfigSetType }
    Textfiledir,  { Textfiledir in ConfigSetType }
    Doordir,  { Doordir in ConfigSetType }
    Datadir,  { Datadir in ConfigSetType }
    ExtractDir,  { Extract directory in ConfigSetType }
    Modemsetupstr,  { Modemsetupstr in ConfigSetType }
    Modemhangupstr,  { Modemhangupstr in ConfigSetType }
    Modemdialprefix,  { Modemdialprefix in ConfigSetType }
    Modemdialsuffix,  { Modemdialsuffix in ConfigSetType }
    OffHookStr:lstr;  { Off hook string in ConfigSetType }
    Defbaudrate : Word;  { Defbaudrate in ConfigSetType }
    Boardphone:Sstr;  { Boardphone in ConfigSetType }
    Usecom,  { Usecom in ConfigSetType }
    Anonymouslevel,  { Anonymouslevel in ConfigSetType }
    NumWelcomes,  { Number welcomes in ConfigSetType }
    NumStats,  { Number stats in ConfigSetType }
    NumPrelogon,  { Number prelogon in ConfigSetType }
    Mintimeout,  { Mintimeout in ConfigSetType }
    Sysoplevel,  { Sysoplevel in ConfigSetType }
    Defudlevel,  { Defudlevel in ConfigSetType }
    Defudpoints,  { Defudpoints in ConfigSetType }
    Deflevel,  { Deflevel in ConfigSetType }
    Uploadfactor : Integer;  { Uploadfactor in ConfigSetType }
    Private,  { Private in ConfigSetType }
    Autologin,  { Autologin in ConfigSetType }
    Useconmode,  { Useconmode in ConfigSetType }
    Escinmsgs,  { Escinmsgs in ConfigSetType }
    Bkspinmsgs,  { Bkspinmsgs in ConfigSetType }
    Maxdosshell,  { Maxdosshell in ConfigSetType }
    UseEms:boolean;  { Use ems flag in ConfigSetType }
    Requiredforms:Sstr;  { Requiredforms in ConfigSetType }
    Nuvform:integer;  { Nuvform in ConfigSetType }
    Infoformstr:Array[1..5] of mstr;  { Infoformstr entries in ConfigSetType }
    Infoformlvl:Array[1..5] of integer;  { Infoformlvl entries in ConfigSetType }
    Dotchar:char;  { Dotchar in ConfigSetType }
    Barchar,  { Barchar in ConfigSetType }
    RumChar:String[2];  { Rum character in ConfigSetType }
    Supportedrates,  { Supportedrates in ConfigSetType }
    Downloadrates:baudset;  { Downloadrates in ConfigSetType }
    Availtime,  { Availtime in ConfigSetType }
    UnAvailtime,  { Un availtime in ConfigSetType }
    Xmodemopentime,  { Xmodemopentime in ConfigSetType }
    Xmodemclosetime,  { Xmodemclosetime in ConfigSetType }
    NetStc,  { Net stc in ConfigSetType }
    NetEnc,  { Net enc in ConfigSetType }
    NetStart,  { Net start in ConfigSetType }
    NetEnd:sstr;  { Net end in ConfigSetType }
    Usertime:Array [1..100] of integer;  { Usertime entries in ConfigSetType }
    level2nd,  { Level2nd in ConfigSetType }
    udlevel2nd,  { Udlevel2nd in ConfigSetType }
    logonlevel,  { Logonlevel in ConfigSetType }
    postlevel:integer;  { Postlevel in ConfigSetType }
    anonymousstr,  { Anonymousstr in ConfigSetType }
    systempassword,  { Systempassword in ConfigSetType }
    lowbaudpassword,  { Lowbaudpassword in ConfigSetType }
    newuserpassword,  { Newuserpassword in ConfigSetType }
    sysopmenupassword,  { Sysopmenupassword in ConfigSetType }
    dospassword,  { Dospassword in ConfigSetType }
    netpassword:mstr;  { Netpassword in ConfigSetType }
    remotedoors,  { Remotedoors in ConfigSetType }
    allowdoors:boolean;  { Allowdoors flag in ConfigSetType }
    eventtime,  { Eventtime in ConfigSetType }
    eventbatch,  { Eventbatch in ConfigSetType }
    ForDayStr:sstr;  { For day string in ConfigSetType }
    directvideomode,  { Directvideomode in ConfigSetType }
    checksnowmode,  { Checksnowmode in ConfigSetType }
    hashayes:boolean;  { Hashayes flag in ConfigSetType }
    defcolor1,  { Defcolor1 in ConfigSetType }
    defcolor2,  { Defcolor2 in ConfigSetType }
    defcolor3,  { Defcolor3 in ConfigSetType }
    defcolor4,  { Defcolor4 in ConfigSetType }
    defcolor5,  { Defcolor5 in ConfigSetType }
    defcolor6,  { Defcolor6 in ConfigSetType }
    defcolor7,  { Defcolor7 in ConfigSetType }
    matrixtype:Byte;  { Matrixtype in ConfigSetType }
    mtrx1,  { Mtrx1 in ConfigSetType }
    mtrx2,  { Mtrx2 in ConfigSetType }
    mtrx3,  { Mtrx3 in ConfigSetType }
    mtrx4,  { Mtrx4 in ConfigSetType }
    mtrx5,  { Mtrx5 in ConfigSetType }
    mtrx6,  { Mtrx6 in ConfigSetType }
    mtrxhelp:mstr;  { Mtrxhelp in ConfigSetType }
    defudratio,  { Defudratio in ConfigSetType }
    defudkratio,  { Defudkratio in ConfigSetType }
    defpcr,  { Defpcr in ConfigSetType }
    defmsglength,  { Defmsglength in ConfigSetType }
    defdailykblimit:integer;  { Defdailykblimit in ConfigSetType }
    DefFlags:String[26];  { Default flags in ConfigSetType }
    UseRumors,  { Use rumors in ConfigSetType }
    UseQuotes,  { Use quotes in ConfigSetType }
    UseThisDay:Byte;  { Use this day in ConfigSetType }
    ZipComment,  { Zip comment in ConfigSetType }
    ChangeNote,  { Change note in ConfigSetType }
    WFCHiRes:Boolean;  { Wfc hi res flag in ConfigSetType }
    ZipFileAdd,  { Zip file add in ConfigSetType }
    DSZLOG:Lstr;  { Dszlog in ConfigSetType }
    ExemptLevel,  { Exempt level in ConfigSetType }
    KPerPoint,  { K per point in ConfigSetType }
    MinFreeSpace:Integer;  { Minimum free space in ConfigSetType }
    PointCommision,  { Point commision in ConfigSetType }
    TimePercentBack,  { Time percent back in ConfigSetType }
    PercentLocal : Byte;  { Percent local in ConfigSetType }
    UseBox,  { Use box in ConfigSetType }
    FilterQuote,  { Filter quote in ConfigSetType }
    UseNuv,  { Use nuv in ConfigSetType }
    AutoADDNuv,  { Auto add nuv in ConfigSetType }
    NUVKill,  { Nuv kill in ConfigSetType }
    NUVvalidate:Boolean;  { Nu vvalidate flag in ConfigSetType }
    BoxChar:Char;  { Box character in ConfigSetType }
    NetAcr,  { Net acr in ConfigSetType }
    BoxAbort:Sstr;  { Box abort in ConfigSetType }
    NetName:Mstr;  { Net name in ConfigSetType }
    NUVY,  { Nuvy in ConfigSetType }
    NUVN,  { Nuvn in ConfigSetType }
    NuvUseLevel,  { Nuv use level in ConfigSetType }
    NuvLevel,  { Nuv level in ConfigSetType }
    NuvUDLevel,  { Nuv ud level in ConfigSetType }
    NUVPoints:Integer;  { Nuv points in ConfigSetType }
    CC:Array[1..8] of Byte;  (* Rotating Chat Color *)
    MainMenuStr,  { Main menu string in ConfigSetType }
    FileMenuStr,  { File menu string in ConfigSetType }
    MsgMenuStr,  { Message menu string in ConfigSetType }
    RumorMenuStr,  { Rumor menu string in ConfigSetType }
    BBSMenuStr,  { BBS menu string in ConfigSetType }
    QuickMenuStr,  { Quick menu string in ConfigSetType }
    QwkMenuStr,  { QWK menu string in ConfigSetType }
    NUVMenuStr,  { Nuv menu string in ConfigSetType }
    Q4DayMenuStr,  { Q4 day menu string in ConfigSetType }
    MailMenuStr,  { Mail menu string in ConfigSetType }
    DoorMenuStr:Mstr;  { Door menu string in ConfigSetType }
    MaxMsgConf,  { Maximum message conference in ConfigSetType }
    MaxFileConf:Byte;  { Maximum file conference in ConfigSetType }
    AskMsgConf,  { Ask message conference in ConfigSetType }
    AskFileConf,  { Ask file conference in ConfigSetType }
    HangUpOnNew,  { Hang up on new in ConfigSetType }
    UseAutoAnswer,  { Use auto answer in ConfigSetType }
    UseLottery:Boolean;  { Use lottery flag in ConfigSetType }
    FilePoint,  { File point in ConfigSetType }
    FilePoints,  { File points in ConfigSetType }
    AutoAnswerStr:Mstr;  { Auto answer string in ConfigSetType }
    ChatCost,  { Chat cost in ConfigSetType }
    LotCost,  { Lot cost in ConfigSetType }
    LotChance,  { Lot chance in ConfigSetType }
    LotLevel,  { Lot level in ConfigSetType }
    LotWinnings:Integer;  { Lot winnings in ConfigSetType }
    ScreenSave:Byte;  { Screen save in ConfigSetType }
    DefBottomline,  { Default bottomline in ConfigSetType }
    DefTopFive,  { Default top five in ConfigSetType }
    ExtractCost:Byte;  { Extract cost in ConfigSetType }
    FidoOrigin:Lstr;  { Fido origin in ConfigSetType }
    DefUserNote : Mstr;  { Default user note in ConfigSetType }
    NodeNum : Byte;  { Node number in ConfigSetType }
    TotalNodes : Byte;  { Total nodes in ConfigSetType }
    NodeDir : Lstr;  { Node directory in ConfigSetType }
    InBuffer,OutBuffer : Integer;  { In buffer and out buffer in ConfigSetType }
    LockDTE,Use_One_Liners,Use_Fos : Boolean;  { Lock dte, use one liners and use fos flag in ConfigSetType }
    LockRate : Array[2..9] Of Word;  { Lock rate entries in ConfigSetType }
End;

Type StringRec = Record
      ConnectionStr,  { Connection string in StringRec }
      LockedBaudStr,  { Locked baud string in StringRec }
      ApplyAsNewStr,  { Apply as new string in StringRec }
      GetNupStr,  { Get nup string in StringRec }
      ChatRequestStr,  { Chat request string in StringRec }
      LeaveFBStr,  { Leave fb string in StringRec }
      OriginStr1,  { Origin str1 in StringRec }
      OriginStr2,  { Origin str2 in StringRec }
      Erase5MsgsStr,  { Erase5 messages string in StringRec }
      ChangeBoardStr,  { Change board string in StringRec }
      NewScanBoardStr,  { New scan board string in StringRec }
      ViewTTAgainStr,  { View tt again string in StringRec }
      MsgNewScanStr,  { Message new scan string in StringRec }
      PostOnBoardStr,  { Post on board string in StringRec }
      MsgTitleStr,  { Message title string in StringRec }
      MsgToStr,  { Message to string in StringRec }
      UploadMsgStr,  { Upload message string in StringRec }
      MsgAnonStr,  { Message anon string in StringRec }
      SlashStr,  { Slash string in StringRec }
      FileNewScanStr,  { File new scan string in StringRec }
      NewScanningStr,  { New scanning string in StringRec }
      ChangeFileAreaStr,  { Change file area string in StringRec }
      LogOffStr,  { Log off string in StringRec }
      ChangeAutoMsgStr,  { Change auto message string in StringRec }
      NewUserNameStr,  { New user name string in StringRec }
      CreateAPassword,  { Create a password in StringRec }
      Pausestring,  { Pausestring in StringRec }
      Whatsyouralias,  { Whatsyouralias in StringRec }
      Whatsyourpw,  { Whatsyourpw in StringRec }
      Sysopworkingstr,  { Sysopworkingstr in StringRec }
      Sysopindos,  { Sysopindos in StringRec }
      SystemPasswordStr,  { System password string in StringRec }
      Defprompt,  { Defprompt in StringRec }
      Enterchat,  { Enterchat in StringRec }
      Exitchat,  { Exitchat in StringRec }
      Origin1,  { Origin1 in StringRec }
      Origin2,  { Origin2 in StringRec }
      SysOpIsIn,  { Sys op is in in StringRec }
      SysOpIsOut,  { Sys op is out in StringRec }
      HeaderStr,  { Header string in StringRec }
      Infoform_Prompt,  { Infoform prompt in StringRec }
      NewInfoForm_Prompt,  { New info form prompt in StringRec }
      User_Not_Found,  { User not found in StringRec }
      Design_New_Prompt,  { Design new prompt in StringRec }
      Your_Current_Prompt,  { Your current prompt in StringRec }
      Want_HotKeys,  { Want hot keys in StringRec }
      Want_Rumors,  { Want rumors in StringRec }
      Your_UserNum,  { Your user number in StringRec }
      Welcome_NewUser,  { Welcome new user in StringRec }
      Enter_Number_Header,  { Enter number header in StringRec }
      SkipStats,  { Skip stats in StringRec }
      Enter_Number,  { Enter number in StringRec }
      Enter_UserNote,  { Enter user note in StringRec }
      CurFileArea,  { Current file area in StringRec }
      Enter_RealName,  { Enter real name in StringRec }
      ReEnter_Password,  { Re enter password in StringRec }
      QuoteTop,  { Quote top in StringRec }
      QuoteBottom,  { Quote bottom in StringRec }
      Ask_One_Liner,  { Ask one liner in StringRec }
      Enter_One_Liner,  { Enter one liner in StringRec }
      NewScanDateStr,  { New scan date string in StringRec }
      AddBatchPrompt,  { Add batch prompt in StringRec }
      ListUsers,  { List users in StringRec }
      ViewArchivePrompt,  { View archive prompt in StringRec }
      AreaMsgNewScan,  { Area message new scan in StringRec }
      GetInfoPrompt,  { Get info prompt in StringRec }
      MsgNewScanPrompt,  { Message new scan prompt in StringRec }
      TypeFilePrompt,  { Type file prompt in StringRec }
      ConfPrompt,  { Conference prompt in StringRec }
      FileListPrompt,  { File list prompt in StringRec }
      UploadFileStr,  { Upload file string in StringRec }
      DownloadStr,  { Download string in StringRec }
      ListRange,  { List range in StringRec }
      ContinueStr,  { Continue string in StringRec }
      ViewWhichForm,  {ver o.70á stops here}
      Checking_PhoneNum,  { Checking phone number in StringRec }
      Checking_User_Base,  { Checking user base in StringRec }
      Name_Already_Used,  { Name already used in StringRec }
      Invalid_UserName,  { Invalid user name in StringRec }
      Sys_PW_Is,  { Sys pw is in StringRec }
      You_Are_Not_Validated,  { You are not validated in StringRec }
      You_Have_Mail,  { You have mail in StringRec }
      Read_Mail_Now,  { Read mail now in StringRec }
      Delete_Notice,  { Delete notice in StringRec }
      There_Is_Feedback,  { There is feedback in StringRec }
      Read_Feedback,  { Read feedback in StringRec }
      Login_Now,  { Login now in StringRec }
      New_Users_Are_Waiting,  { New users are waiting in StringRec }
      Vote_On_NewUsers,  { Vote on new users in StringRec }
      AddBBS_Name,  { Add BBS name in StringRec }
      AddBBS_Number,  { Add BBS number in StringRec }
      AddBBS_Baud,  { Add BBS baud in StringRec }
      AddBBS_Type,  { Add BBS type in StringRec }
      AddBBS_Upload,  { Add BBS upload in StringRec }
      View_Extended_BBS,  { View extended BBS in StringRec }
      Joined_Msg_Conf,  { Joined message conference in StringRec }
      Joined_File_Conf,  { Joined file conference in StringRec }
      BBS_Added,  { BBS added in StringRec }
      NUV_Voting_On,  { Nuv voting on in StringRec }
      NUV_Yes_Votes,  { Nuv yes votes in StringRec }
      NUV_No_Votes,  { Nuv no votes in StringRec }
      NUV_Comment_Header,  { Nuv comment header in StringRec }
      Enter_NUV_Comment,  { Enter nuv comment in StringRec }
      NUV_Vote_Prompt,  { Nuv vote prompt in StringRec }
      NUV_Yes_Cast,  { Nuv yes cast in StringRec }
      NUV_No_Cast,  { Nuv no cast in StringRec }
      No_NUV_Pending,  { No nuv pending in StringRec }
      Get_Rumor_Title,  { Get rumor title in StringRec }
      Add_Rumor_Anon,  { Add rumor anon in StringRec }
      Level_To_See_Rumor,  { Level to see rumor in StringRec }
      Enter_Your_Rumor,  { Enter your rumor in StringRec }
      Rumor_Added,  { Rumor added in StringRec }
      Get_Rumor_List,  { Get rumor list in StringRec }
      Carbon_Copy_To,  { Carbon copy to in StringRec }
      Mail_Notify,  { Mail notify in StringRec }
      Send_Mail_To_Who,  { Send mail to who in StringRec }
      Announce_Prompt,  { Announce prompt in StringRec }
      SysOp_Not_Here,  { Sys op not here in StringRec }
      Chat_Request_Will_Cost,  { Chat request will cost in StringRec }
      Still_Wanna_Chat,  { Still wanna chat in StringRec }
      No_Chat_No_FP,  { No chat no fp in StringRec }
      Use_C_to_Stop_Chat,  { Use c to stop chat in StringRec }
      Use_C_To_Start_Chat,  { Use c to start chat in StringRec }
      Feedback_Sent,  { Feedback sent in StringRec }
      U_Have_Read_Mail,  { U have read mail in StringRec }
      Delete_Mail_Now,  { Delete mail now in StringRec }
      Current_Mail_None,  { Current mail none in StringRec }
      List_Current_Mail,  { List current mail in StringRec }
      Pick_This_Header,  { Pick this header in StringRec }
      Show_Title_Or_Range,  { Show title or range in StringRec }
      No_More_Titles_To_List,  { No more titles to list in StringRec }
      List_Messages_For_You,  { List messages for you in StringRec }
      Sub_No_Exist,  { Sub no exist in StringRec }
      Msg_NewScan_Aborted,  { Message new scan aborted in StringRec }
      Msg_NewScan_Prompt,  { Message new scan prompt in StringRec }
      Msg_Reading_Prompt,  { Message reading prompt in StringRec }
      Current_Board_NewScan,  { Current board new scan in StringRec }
      Jump_To_Msg_Number,  { Jump to message number in StringRec }
      Thread_Which_Way,  { Thread which way in StringRec }
      Adding_Msg_Qwk,  { Adding message QWK in StringRec }
      Total_QWK_Sent,  { Total QWK sent in StringRec }
      Sending_QWK_Packet,  { Sending QWK packet in StringRec }
      Quick_Login,  { Quick login in StringRec }
      You_Won_FP_Lot,  { You won fp lot in StringRec }
      You_LOST_FP_Lot,  { You lost fp lot in StringRec }
      Show_Thread_Which_Way,  {New}
      Auto_Validate_File,  { Auto validate file in StringRec }
      Value_Of_File,  { Value of file in StringRec }
      Granting_You_FP,  { Granting you fp in StringRec }
      File_Does_Not_Exist,  { File does not exist in StringRec }
      Crashed_File,  { Crashed file in StringRec }
      Bad_Baud_Rate,  { Bad baud rate in StringRec }
      Unvalidated_File,  { Unvalidated file in StringRec }
      Special_File,  { Special file in StringRec }
      No_Downloads_Here,  { No downloads here in StringRec }
      Private_File,  { Private file in StringRec }
      Passworded_File,  { Passworded file in StringRec }
      Wrong_Password,  { Wrong password in StringRec }
      File_List_Prompt,  { File list prompt in StringRec }
      Bad_File_Selection,  { Bad file selection in StringRec }
      Untagging_File,  { Untagging file in StringRec }
      File_NewScan_Prompt,  { File new scan prompt in StringRec }
      File_Extract_Prompt,  { File extract prompt in StringRec }
      Bad_UD_Ratio,  { Bad ud ratio in StringRec }
      Bad_UDK_Ratio,  { Bad udk ratio in StringRec }
      Bad_K_Limit,  { Bad k limit in StringRec }
      Giving_FP_Credit,  { Giving fp credit in StringRec }
      Good_Download,  { Good download in StringRec }
      Crash_Save_File,  { Crash save file in StringRec }
      Invalid_Upload_Name,  { Invalid upload name in StringRec }
      You_Already_Entered_FN,  { You already entered filename in StringRec }
      File_Already_Online,  { File already online in StringRec }
      File_Description,  { File description in StringRec }
      Extended_File_Setup,  { Extended file setup in StringRec }
      ReEnter_Descrip,  { Re enter descrip in StringRec }
      Notify_Download,  { Notify download in StringRec }
      Can_Only_Tag_50,  { Can only tag 50 in StringRec }
      You_Cannot_Download,  { You cannot download in StringRec }
      File_Already_Marked,  { File already marked in StringRec }
      Not_Enough_FP,  { Not enough fp in StringRec }
      Enter_Area_Password : Lstr;  { Enter area password in StringRec }
    End;

Const ConfigFile : SStr = 'CONFIG.BBS';

Var  Cfg   : ConfigSetType;  { Configuration in CFGRT72 }
     Strng : ^StringRec;  { Working ^StringRec record }

Procedure ReadCfg;
Procedure ReadStrings;

implementation

{ Load configuration settings. }
Procedure Readcfg;
Var Q : File of Configsettype;  { File opened using ConfigFile }
    I : Integer;

    { Write a line for Readcfg. }
    Procedure RightVer(Name:Sstr);
    Begin
      If cfg.versioncode<>thisversioncode then begin
        Writeln;
        Writeln ('According to the version code in '+Name+', your system was set up using');
        Write   ('ViSiON/2 version 0.');
        Write   (Cfg.versioncode);
        Write   (', the current version is 0.');
        Writeln (thisversioncode);
        Writeln;
        Writeln ('If you do not have a configuration conversion program, you must');
        Writeln ('delete '+Name+' and redo your configuration!');
        Halt (e_badconfig)
      End
    End;

Begin
  FillChar(Cfg,SizeOf(Cfg),0);
  Assign (q,ConfigFile);
  Reset (q);
  i:=ioresult;
  if i=0
    then read (q,cfg)
    else
      begin
        writeln (ConfigFile + ' not found!  Please run CONFIG.EXE to setup ViSiON/2!');
        halt (5)
      end;
  system.close (q);
  RightVer(ConfigFile);
End;

{ Read strings using STRINGS.DAT. }
Procedure ReadStrings;
Var S : File of StringRec;  { File of StringRec records }
    I : Integer;
Begin

  FillChar(Strng^,SizeOf(Strng^),0);

  Assign(S,'STRINGS.DAT');
  Reset(S);

  I := IOResult;
  If I = 0
     Then Read(S,Strng^)
     Else
       Begin
         Writeln('STRINGS.DAT not found! Please run STRINGS.EXE to configure strings');
         Halt(5);
       End;

  System.Close(S);

End;

End.+