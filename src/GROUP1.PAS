{ Interactive group selection. }
{$R-,S-,I-,D-,F-,V-,B-,N-,L+,O+}

unit group1;

interface

uses gentypes;

Const CurGroup : Integer = 0;
Var   CG : GroupRec;  { Working GroupRec record }

procedure selectgroup;
procedure deletegroup;
procedure listmembers;
procedure readdmember;
procedure removemember;
procedure setclass;
procedure setcreator;
procedure addbylevel;

implementation

uses dos, mnet, configrt, gensubs, subs1, userret, subs2, group;

    { Select group and update curgroup. }
    procedure selectgroup;
    var n:integer;  { Result of lookupgroup }
        g:grouprec;  { Working grouprec record }
    begin
      delete (inpt,1,1);
      repeat
        if length(inpt)=0 then writestr (^R'Select group ['^A'?/List'^R'] : &');
        if length(inpt)=0 then exit;
        if inpt='?' then begin
          listgroups;
          n:=0;
          inpt[0]:=#0
        end else begin
          n:=lookupgroup (inpt);
          if n=0 then begin
            writeln ('Group not found!');
            exit
          end
        end
      until n>0;
      seekgfile (n);
      nread (gfile,g);
      if groupaccess(g) then begin
        curgroup:=n;
        cg:=g
      end else writeln ('You can''t access that group.')
    end;

    { Test whether curgroup = 0. }
    function nocurgroup:boolean;
    begin
      nocurgroup:=curgroup=0;
      if curgroup=0 then writeln (^R'No group as been '^S'S'^R'elected!')
    end;

    { Write a line for notcreator. }
    function notcreator:boolean;
    var b:boolean;
    begin
      if nocurgroup then b:=true else begin
        b:=(unum<>cg.creator) and (not issysop);
        if b then writeln ('You aren''t the creator of this group!')
      end;
      notcreator:=b;
    end;

    { Write curgroup using seekgfile. }
    procedure writecurgroup;
    begin
      seekgfile (curgroup);
      nwrite (gfile,cg)
    end;

    { Delete group and update curgroup. }
    procedure deletegroup;
    var cnt:integer;
        g:grouprec;  { Working grouprec record }
    begin
      if notcreator then exit;
      WriteStr (^R'Delete group '^A+cg.name+^R'? !');
      if not yes then exit;
      writelog (13,2,cg.name);
      for cnt:=curgroup to filesize(gfile)-1 do begin
        seekgfile (cnt+1);
        nread (gfile,g);
        seekgfile (cnt);
        nwrite (gfile,g)
      end;
      seek (gfile,filesize(gfile)-1);
      truncate (gfile);
      curgroup:=0
    end;

    { List members. }
    procedure listmembers;
    var cnt:integer;
    begin
      if nocurgroup then exit;
      writeln (^R'Creator'^A':           '^S,lookupuname (cg.creator));
      writeln (^R'Number of members'^A': '^S,cg.nummembers,^M);
      for cnt:=1 to cg.nummembers do begin
        if break then exit;
        Write(^R);
        write (cnt:2,'. ');
        Writeln(^S+lookupuname (cg.members[cnt]))
      end
    end;

    { Read dmember using InputBox. }
    procedure readdmember;
    var n:integer;  { Result of lookupuser }
    begin
      if notcreator then exit;
      write(^P'User to add'^O': ');
      InputBox(30);
      if length(inpt)=0 then exit;
      n:=lookupuser (inpt);
      if n=0
        then writeln ('User not found!')
        else begin
          addmember (cg,n);
          writecurgroup
        end
    end;

    { Remove member using listmembers. }
    procedure removemember;

      { Remove membernum and update cg.nummembers. }
      procedure removemembernum (n:integer);
      var cnt:integer;
      begin
        cg.nummembers:=cg.nummembers-1;
        for cnt:=n to cg.nummembers do cg.members[cnt]:=cg.members[cnt+1];
        writecurgroup;
        writeln ('Member removed.')
      end;

    var cnt,n:integer;  { Count and n for removemembernum }
    begin
      if notcreator then exit;
      repeat
        writestr (^R'User to remove ('^S'?/List'^R'): &');
        if length(inpt)=0 then exit;
        if inpt='?' then begin
          inpt[0]:=#0;
          listmembers
        end
      until length(inpt)>0;
      n:=lookupuser (inpt);
      if n=0 then begin
        writeln ('User not found!');
        exit
      end;
      for cnt:=1 to cg.nummembers do if cg.members[cnt]=n then begin
        removemembernum (cnt);
        exit
      end;
      writeln ('User isn''t in the group!')
    end;

    { Set class and update cg.class. }
    procedure setclass;
    begin
      if notcreator then exit;
      writeln ('Current class: '^S,groupclassstr [cg.class],^M);
      cg.class:=getgroupclass;
      writecurgroup
    end;

    { Set creator and update cg.creator. }
    procedure setcreator;
    var m:mstr;
        n:integer;  { Result of lookupuser }
    begin
      if notcreator then exit;
      writeln ('Current creator: '^S,lookupuname(cg.creator),^M);
      writestr ('Enter new creator: &');
      if length(inpt)=0 then exit;
      n:=lookupuser(inpt);
      if n=0 then begin
        writeln ('User not found!');
        exit
      end;
      cg.creator:=n;
      writecurgroup;
      if (n<>unum) and (not issysop) then curgroup:=0
    end;

    { Add bylevel using nread. }
    procedure addbylevel;
    var n,cnt:integer;  { N and count for addbylevel }
        u:userrec;  { Working userrec record }
    begin
      if notcreator then exit;
      writestr ('Let in all people over level: &');
      n:=valu(inpt);
      if n=0 then exit;
      seek (ufile,1);
      for cnt:=1 to numusers do begin
        nread (ufile,u);
        if (length(u.handle)>0) and (u.level>=n) then begin
          if cg.nummembers=maxgroupsize then begin
            writeln ('Sorry, group is full!');
            exit
          end;
          addmember (cg,cnt)
        end
      end
    end;

begin
end.