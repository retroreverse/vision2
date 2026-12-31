{ Line editing and input state. }
{$R-,S-,I-,D-,F-,V-,B-,N-,L+,O+}

unit lineedit;

interface

uses gentypes,configrt,gensubs,subs1,subs2;

function linereedit (var m:message; gettitle:boolean):boolean;

implementation

{ Edit the supplied line interactively. }
function linereedit (var m:message; gettitle:boolean):boolean;
var done,editmode:boolean;  { Done and editmode flag for linereedit }
    curline,r1,r2,cols:integer;  { Curline, r1, r2 and cols for linereedit }

  { Update cols and linereedit for linereedit. }
  procedure init;
  begin
    if eightycols in urec.config
      then cols:=79
      else cols:=39;
    linereedit:=false;
    done:=false;
    editmode:=false;
    curline:=1;
    Write(Direct,#27+'[2J');
    Writeln(^R'['^A'ViSiON/2 '+versionnum,' Message Editor'^R'] (c) 1993 Ruthless Enterprises');
    if m.numlines=0
      then writeln (^B^M^R'['^S'Enter Message - '^P,maxmessagesize,^S' lines maximum'^R']')
      else begin
        writeln (^B^M'Re-editing message.');
        writeln ('Current size: '^S,m.numlines);
        writeln ('Note: Inserting before line 1.');
        writeln ('/A will abort changes.'^M)
      end;
    writeln (^R'['^S'Enter /? for help on / commands'^R']'^B^M)
  end;

  { Set break and update nobreak. }
  procedure setbreak;
  begin
    clearbreak;
    nobreak:=true;
    dontstop:=true;
    wordwrap:=true;
    linecount:=0
  end;

  { Write a line for linereedit. }
  function msgisblank:boolean;
  begin
    if m.numlines>0 then msgisblank:=false else begin
      writeln (^B'Sorry, message blank!');
      msgisblank:=true
    end
  end;

  { Test whether r1 <> 0. }
  function getrange:boolean;
  begin
    parserange (m.numlines,r1,r2,'Range Listing');
    getrange:=r1<>0
  end;

  { Retrieve linenum. }
  function getlinenum (txt:mstr):boolean;
  begin
    writestr (^R'Line # to '^A+txt+^R': *');
    r1:=valu(inpt);
    r2:=r1;
    if (r1>=1) and (r1<=m.numlines)
      then getlinenum:=true
      else begin
        getlinenum:=false;
        writeln (^R'Invalid line!')
      end
  end;

  { Update m.numlines for linereedit. }
  procedure inslines (r1,r2:integer);
  var n,cnt:integer;  { N and count for inslines }
  begin
    n:=r2-r1+1;
    m.numlines:=m.numlines+n;
    for cnt:=m.numlines downto r2+1 do m.text[cnt]:=m.text[cnt-n]
  end;

  { Update m.numlines for linereedit. }
  procedure dellines (r1,r2:integer);
  var n,cnt:integer;  { N and count for dellines }
  begin
    n:=r2-r1+1;
    m.numlines:=m.numlines-n;
    for cnt:=r1 to m.numlines do m.text[cnt]:=m.text[cnt+n]
  end;

  { Insert line and update curline. }
  procedure insertline;
  var cnt:integer;
  begin
    if m.numlines=maxmessagesize then exit;
    inslines (curline,curline);
    m.text[curline]:=inpt;
    curline:=curline+1
  end;

  { Evaluate iseditcommand using inpt. }
  function iseditcommand:boolean;
  begin
    iseditcommand:=(inpt[1]='/') and (length(inpt)>0)
  end;

  { Write a line for linereedit. }
  function userissure:boolean;
  begin
    writeln ('Warning!  Message will be erased!');
    writestr ('Confirm? !');
    userissure:=yes
  end;

  { Write a line for linereedit. }
  procedure topofmsg;
  begin
    writeln (^R'[ '^S'Top of msg '^R']')
  end;

  { Handle abortmes using done and userissure. }
  procedure abortmes;
  begin
    done:=userissure
  end;

  { Update curline for linereedit. }
  procedure backline;
  begin
    if m.numlines<1 then begin
      topofmsg;
      exit
    end;
    writeln (^R'<Correct previous line>');
    curline:=curline-1;
    dellines (curline,curline)
  end;

  { Update curline and editmode for linereedit. }
  procedure continuemes;
  begin
    writeln (^B^R^M'Continue your message...');
    curline:=m.numlines+1;
    editmode:=false
  end;

  { Delete lines using dellines. }
  procedure deletelines;
  begin
    if not getrange then exit;
    if (r1=1) and (r2=m.numlines) then begin
      writestr ('Delete whole message? !');
      if not yes then exit
    end;
    dellines (r1,r2)
  end;

  { Set editmode. }
  procedure seteditmode;
  begin
    if editmode
      then writeln('You are already in edit mode!')
      else editmode:=true
  end;

  { Update wordwrap and buflen for linereedit. }
  procedure fixline;
  var tmp:lstr;
  begin
    if not getlinenum ('fix') then exit;
    setbreak;
    writeln ('Line currently reads:');
    writeln (m.text[r1],^M);
    wordwrap:=false;
    buflen:=cols;
    beginwithspacesok:=true;
    buflen:=79;
    writestr (^R'Enter New Line'^A':'^M'*');
    if length(inpt)<>0 then m.text[r1]:=inpt;
    continuemes
  end;

  { Insert lines and update curline. }
  procedure insertlines;
  begin
    if not getlinenum ('insert before') then continuemes;
    curline:=r1
  end;

  { List mes and update linenum. }
  procedure listmes;
  var cnt,r1,r2:integer;  { Count, r1 and r2 for listmes }
      linenum:boolean;  { Line number }
  begin
    if msgisblank then exit;
    parserange (m.numlines,r1,r2,'List Message');
    if r1=0 then exit;
    writestr ('Line numbers? !');
    linenum:=yes;
    write (^R);
    for cnt:=r1 to r2 do begin
      if linenum then writeln (cnt,':');
      writeln (m.text[cnt]);
      if break then exit
    end
  end;

  { Update buflen and wordwrap for linereedit. }
  procedure centerline;
  var spaces:lstr;  { Spaces for centerline }
  begin
    fillchar (spaces[1],80,32);
    if editmode then begin
      setbreak;
      buflen:=cols;
      wordwrap:=false;
      writestr ('Enter line to center:'^M'*')
    end else delete(inpt,1,1);
    while (length(inpt)>0) and (inpt[1]=' ') do delete (inpt,1,1);
    if length(inpt)=0 then exit;
    spaces[0]:=chr((cols-length(inpt)) div 2);
    inpt:=spaces+inpt;
    insertline
  end;

  { Clear mes and update m.numlines. }
  procedure clearmes;
  begin
    if userissure then begin
      writeln('Starting message over...');
      m.numlines:=0;
      curline:=1
    end
  end;

  { Search andreplace and update sfor. }
  procedure searchandreplace;
  var sfor,repw:lstr;  { Sfor and repw for searchandreplace }
      l:^lstr;  { Result of addr }
      ask:boolean;  { Ask flag for searchandreplace }
      cl,cp,sl,max:integer;  { Cl, cp, sl and maximum for searchandreplace }

    { Call delete and insert for searchandreplace. }
    procedure replace;
    var new,old:lstr;  { New and old for replace }
    begin
      old:=copy (l^,cp,sl);
      new:=repw;
      if length(new)>0 then
        if old[1] in ['A'..'Z']
          then new[1]:=upcase(new[1]);
      delete (l^,cp,sl);
      while length(l^)+length(new)>cols do l^[0]:=pred(l^[0]);
      insert (new,l^,cp);
      cp:=cp+length(new)-1
    end;

    { Call replace for searchandreplace. }
    procedure maybereplace;
    var cnt:integer;
    begin
      if ask then begin
        writeln (^B^M,cl,':'^M,l^);
        for cnt:=1 to cp-1 do write (' ');
        for cnt:=1 to sl do write ('^');
        writeln;
        writestr ('Replace? !');
        if not yes then exit
      end;
      replace
    end;

  begin
    if msgisblank then exit;
    writestr (^R'Search for'^A': *');
    if length(inpt)=0 then exit;
    sfor:=upstring(inpt);
    sl:=length(inpt);
    writestr (^R'Replace with'^A': *');
    repw:=inpt;
    writestr (^R'Ask each time? !');
    ask:=yes;
    max:=length(l^)-sl+1;
    for cl:=1 to m.numlines do begin
      l:=addr(m.text[cl]);
      max:=length(l^)-sl+1;
      cp:=0;
      while cp<max do begin
        cp:=cp+1;
        if match(sfor,copy(l^,cp,sl)) then maybereplace;
        max:=length(l^)-sl+1
      end
    end;
    writeln (^B^M'Search and replace complete')
  end;

  { Save mes and update linereedit. }
  procedure savemes;
  begin
    done:=true;
    if m.numlines=0
      then writeln ('Message blank!')
      else begin
        writeln ('Saving..');
        linereedit:=true
      end
  end;

  { Update m.title for linereedit. }
  procedure retitle;
  begin
    if gettitle then begin
      writeln (^R'Title is'^A': '^S+m.title);
      writestr (^R'Enter new title'^A': &');
      if length(inpt)>0 then m.title:=inpt
    end else writeln ('This message can''t have a title.')
  end;

  { Edit help and update editmode. }
  procedure edithelp;
  begin
    printfile (Cfg.textfiledir+'Edithelp.');
    HoldScreen;
    editmode:=true
  end;

  { Edit command and update editmode. }
  procedure editcommand;
  var k:char;
  begin
    while iseditcommand and (length(inpt)>0) do delete (inpt,1,1);
    if length(inpt)=0 then begin
      editmode:=true;
      exit
    end;
    k:=upcase(inpt[1]);
    case k of
      'A':abortmes;
      'B':backline;
      'C':continuemes;
      'D':deletelines;
      'E':seteditmode;
      'F':fixline;
      'I':insertlines;
      'L':listmes;
      'M':centerline;
      'N':clearmes;
      'R':searchandreplace;
      'S':savemes;
      'T':retitle
      else edithelp
    end
  end;

  { Edit commands using editcommand. }
  procedure editcommands;
  begin
    editcommand;
    while editmode and not done do begin
      writestr (^M^R'Edit Command ('^A'?/help'^R'): *');
      if hungupon then done:=true else editcommand
    end
  end;

  { Retrieve line and update inpt. }
  procedure getline;
  begin
    setbreak;
    inpt:='/E';
    if m.numlines=maxmessagesize then begin
      writeln ('Sorry, message is full!');
      exit
    end;
    if hungupon then exit;
    if m.numlines=maxmessagesize-3 then writeln ('3 lines left!');
    if curline>m.numlines+1 then curline:=m.numlines+1;
    lastprompt:='Continue your message...'^M;
    buflen:=cols;
    getstr(true);
    if inpt=^H
      then if curline>1
        then
          begin
            writeln (^R'[ '^S'Back'^R' ]');
            curline:=curline-1;
            chainstr:=m.text[curline];
            dellines (curline,curline)
          end
        else topofmsg
      else if not iseditcommand then insertline
  end;

  { Retrieve lines and update inpt. }
  procedure getlines;
  begin
    repeat
      getline
    until hungupon or iseditcommand or (m.numlines=maxmessagesize);
    if not iseditcommand then inpt:='/'
  end;

begin
  init;
  repeat
    getlines;
    editcommands
  until done;
  writeln (^B^M^M)
end;

begin
end.