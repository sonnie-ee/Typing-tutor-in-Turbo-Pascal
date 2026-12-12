program klaviatura;
uses Graph, crt;
type tBukv=record
     x, y: integer;
     lit: char;
end;
mass=array[1..20] of tBukv;
var gd, gm, num, max, t, i, dy, w, stat, color, tc: integer;
s: string;
m: mass;
c: char;
begin
     gd:=VGA;
     gm:=VGAHi;
     InitGraph(gd, gm, 'C:\tools\TP7\bgi');
     max:=3;
     num:=0;
     t:=5;
     dy:=1;
     w:=1000;
     stat:=0;
     tc:=1;
     setcolor(15);
     setfillstyle(1, 9);
     fillellipse(320, 480, 50, 50);
     repeat
           randomize;
           if num<max
           then begin
                     dec(t);
                     if t=0
                     then begin
                               t:=random(5)+5;
                               inc(num);
                               m[num].y:=50;
                               m[num].x:=random(600)+20;
                               m[num].lit:=chr(random(26)+ord('a'));
                          end;
                end;

           for i:=1 to num do
           begin
                if tc=0
                then begin
                          color:=random(7)+9;
                          tc:=random(20)+5;
                     end;
                setcolor(15);
                setfillstyle(1, color);
                arc(m[i].x, m[i].y, 0, 180, 30);
                line(m[i].x-30, m[i].y, m[i].x+30, m[i].y);
                floodfill(m[i].x, m[i].y-10, 15);
                line(m[i].x-30, m[i].y, m[i].x, m[i].y+30);
                line(m[i].x, m[i].y, m[i].x, m[i].y+30);
                line(m[i].x+30, m[i].y, m[i].x, m[i].y+30);
                fillellipse(m[i].x, m[i].y+45, 15, 15);
                setcolor(0);
                outtextxy(m[i].x-3, m[i].y+43, m[i].lit);
                tc:=tc-1;
           end;
           if keypressed=true
           then begin
                     c:=readkey;
                     i:=1;
                     while (m[i].lit<>c) and (i<num) do
                           i:=i+1;
                     if i<num
                     then begin
                               setfillstyle(1, 9);
                               setcolor(9);
                               line(320, 440, m[i].x, m[i].y);
                               fillellipse(m[i].x, m[i].y, 20, 20);
                               setfillstyle(1, 0);
                               bar(m[i].x-30, m[i].y-35, m[i].x+30, m[i].y+100);
                               m[i]:=m[num];
                               dec(num);
                               stat:=stat+1;
                               if max<7
                               then begin
                                         max:=max+1;
                                         w:=w-50;
                                    end;
                          end;
                end;
           outtextxy(560, 30, 'сбито: ');
           str(stat, s);
           outtextxy(620, 30, s);
           delay(w);
           if t>0
           then t:=t-1
           else t:=random(5)+5;
           for i:=1 to num do
               m[i].y:=m[i].y+dy;
           for i:=1 to num do
               begin
                    setcolor(0);
                    setfillstyle(1, 0);
                    bar(m[i].x-50, m[i].y-50, m[i].x+50, m[i].y+100);
                    if m[i].y>400
                    then c:=#27;
               end;
           setfillstyle(1, 0);
           bar(550, 20, 640, 40);
     until c=#27;
end.