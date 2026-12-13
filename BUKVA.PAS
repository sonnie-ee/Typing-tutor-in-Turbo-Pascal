program klaviatura;
uses Graph, crt;
type tBukv=record
     x, y: integer;
     lit: char;
end;
mass=array[1..20] of tBukv;
var gd, gm, num, max, t, i, dy, w, stat, color, tc, sx, sy, ds, n: integer;
s: string;
m: mass;
c: char;
begin
     randomize;
     gd:=VGA;
     gm:=VGAHi;
     InitGraph(gd, gm, 'C:\tools\TP7\bgi');
     max:=2;
     num:=0;
     t:=5;
     dy:=1;
     w:=1000;
     stat:=0;
     tc:=1;
     sx:=60;
     sy:=40;
     ds:=2;
     n:=-1;
     setcolor(15);
     setfillstyle(1, 9);
     fillellipse(320, 480, 50, 50);
     outtextxy(560, 30, 'сбито: ');
     repeat
           setcolor(15);
           setfillstyle(1, 10);
           bar(sx-30, sy, sx+30, sy+35);
           fillellipse(sx, sy+10, 45, 12);
           setfillstyle(1, 2);
           line(sx+n*40, sy+16, sx+n*55, sy+20);
           line(sx+n*40, sy+6, sx+n*55, sy);
           line(sx+n*55, sy, sx+n*55, sy+20);
           floodfill(sx+n*50, sy+10, 15);
           setfillstyle(1, 11);
           fillellipse(sx-15, sy+27, 4, 4);
           fillellipse(sx, sy+27, 4, 4);
           fillellipse(sx+15, sy+27, 4, 4);

           if num<max
           then begin
                     dec(t);
                     if t=0
                     then begin
                               t:=random(50)+30;
                               inc(num);
                               m[num].y:=100;
                               m[num].x:=-50+random(100)+sx;
                               m[num].lit:=chr(random(26)+ord('a'));
                          end;
                end;
           setcolor(15);
           outtextxy(560, 30, 'сбито: ');
           str(stat, s);
           outtextxy(610, 30, s);

           for i:=1 to num do
           begin
                if tc=0
                then begin
                          color:=random(7)+9;
                          tc:=random(25)+5;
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
                               setfillstyle(1, 14);
                               setcolor(14);
                               fillellipse(m[i].x, m[i].y, 10, 10);
                               fillellipse(m[i].x+10, m[i].y, 10, 10);
                               fillellipse(m[i].x-10, m[i].y+6, 7, 7);
                               setfillstyle(1, 12);
                               setcolor(12);
                               fillellipse(m[i].x-5, m[i].y-8, 5, 5);
                               fillellipse(m[i].x+8, m[i].y-6, 6, 6);
                               setfillstyle(1, 14);
                               fillellipse(m[i].x, m[i].y, 5, 5);
                               setfillstyle(1, 0);
                              {bar(m[i].x-30, m[i].y-35, m[i].x+30, m[i].y+100);
                              }m[i]:=m[num];
                               dec(num);
                               stat:=stat+1;
                               w:=w-7;
                               if max<5
                               then max:=max+1;
                          end;
                end;
           delay(w);
           sx:=sx+ds*(-1)*n;
           if(sx<=60) or (sx>=580)
           then n:=-n;
           if t>0
           then t:=t-1
           else t:=random(5)+5;
           for i:=1 to num do
               m[i].y:=m[i].y+dy;
           for i:=1 to num do
               begin
                    setcolor(0);
                    setfillstyle(1, 0);
                    bar(m[i].x-50, m[i].y-50, m[i].x+50, m[i].y+60);
                    if m[i].y>400
                    then c:=#27;
               end;
           if stat>=100
           then c:=#27;
           setfillstyle(1, 0);
           bar(608, 20, 640, 40);
           bar(sx-65, sy-30, sx+65, sy+35);
     until c=#27;
     setfillstyle(1, 0);
     bar(0, 90, 630, 480);
     setcolor(15);
     settextstyle(13, 0, 20);
     str(stat, s);
     outtextxy(610, 30, s);
     if stat>=100
     then begin
               outtextxy(50, 200, 'вы выиграли');
               setfillstyle(1, 14);
               fillellipse(200, 200, 30, 30);
               setcolor(0);
               arc(200, 200, 240, 300, 20);
               setfillstyle(1, 0);
               fillellipse(210, 195, 3, 3);
               fillellipse(190 , 195, 3, 3);
               setfillstyle(1, 13);
               setcolor(14);
               fillellipse(213, 203, 5, 3);
               fillellipse(187, 203, 5, 3);
          end
     else begin
               outtextxy(50, 200, 'вы проиграли');
               setfillstyle(1, 14);
               fillellipse(200, 200, 30, 30);
               setcolor(0);
               arc(200, 230, 60, 120, 20);
               setfillstyle(1, 0);
               fillellipse(210, 195, 3, 3);
               fillellipse(190, 195, 3, 3);
               setfillstyle(1, 13);
               setcolor(14);
               fillellipse(213, 203, 5, 3);
               fillellipse(187, 203, 5, 3);
          end;
     readln;
end.