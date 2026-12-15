unit Unit1;

{$mode objfpc}{$H+}

interface

uses
 Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls, Math, Types;

type
 TPoint3=record
  x,y,z:real;
 end;

 TForm1=class(TForm)
  Button1:TButton;
  Button2:TButton;
  Image1:TImage;
  RadioGroup1:TRadioGroup;
  procedure Button1Click(Sender:TObject);
  procedure Button2Click(Sender:TObject);
  procedure RadioGroup1Click(Sender:TObject);
  procedure FormCreate(Sender:TObject);
 private
  fig:integer;
  procedure DrawFigure;
 end;

var Form1:TForm1;

implementation

{$R *.lfm}

procedure TForm1.DrawFigure;
var
 v:array[1..6] of TPoint3;
 p:array[1..6] of TPoint;
 n,i,j,pass:integer;
 hidden:boolean;
 x,y,z,k,scale:real;
begin
 if fig=1 then begin
  n:=4;
  v[1].x:=1;  v[1].y:=1;  v[1].z:=1;
  v[2].x:=-1; v[2].y:=-1; v[2].z:=1;
  v[3].x:=-1; v[3].y:=1;  v[3].z:=-1;
  v[4].x:=1;  v[4].y:=-1; v[4].z:=-1;
 end
 else begin
  n:=6;
  v[1].x:=1;  v[1].y:=0;  v[1].z:=0;
  v[2].x:=-1; v[2].y:=0;  v[2].z:=0;
  v[3].x:=0;  v[3].y:=1;  v[3].z:=0;
  v[4].x:=0;  v[4].y:=-1; v[4].z:=0;
  v[5].x:=0;  v[5].y:=0;  v[5].z:=1;
  v[6].x:=0;  v[6].y:=0;  v[6].z:=-1;
 end;
 scale:=Min(Image1.Width,Image1.Height)/5;
 for i:=1 to n do begin
  x:=v[i].x*cos(Pi/6)+v[i].z*sin(Pi/6);
  z:=-v[i].x*sin(Pi/6)+v[i].z*cos(Pi/6);
  y:=v[i].y*cos(Pi/8)-z*sin(Pi/8);
  z:=v[i].y*sin(Pi/8)+z*cos(Pi/8);
  if RadioGroup1.ItemIndex=1 then k:=4/(4-z) else k:=1;
  p[i].x:=Image1.Width div 2+Round(x*scale*k);
  p[i].y:=Image1.Height div 2-Round(y*scale*k);
 end;
 with Image1.Picture.Bitmap do begin
  PixelFormat:=pf24bit;
  SetSize(Image1.Width,Image1.Height);
  Canvas.Brush.Color:=clWhite;
  Canvas.FillRect(Rect(0,0,Width,Height));
  Canvas.Pen.Color:=clBlack;
  for pass:=0 to 1 do
   for i:=1 to n-1 do
    for j:=i+1 to n do begin
     if (fig=1) or not (((i=1) and (j=2)) or ((i=3) and (j=4)) or ((i=5) and (j=6))) then begin
      if fig=1 then
       hidden:=((i=1) and (j=4)) or ((i=2) and (j=4)) or ((i=3) and (j=4))
      else if RadioGroup1.ItemIndex=0 then
       hidden:=((i=1) and (j=4)) or ((i=1) and (j=6)) or ((i=4) and (j=6))
      else
       hidden:=((i=1) and (j=4)) or ((i=1) and (j=6)) or ((i=2) and (j=6)) or ((i=3) and (j=6)) or ((i=4) and (j=6));
      if ((pass=0) and hidden) or ((pass=1) and not hidden) then begin
       if hidden then begin Canvas.Pen.Style:=psDash; Canvas.Pen.Width:=1; end
       else begin Canvas.Pen.Style:=psSolid; Canvas.Pen.Width:=2; end;
       Canvas.MoveTo(p[i].x,p[i].y);
       Canvas.LineTo(p[j].x,p[j].y);
      end;
     end;
    end;
  Canvas.Pen.Style:=psSolid;
 end;
 Image1.Invalidate;
end;

procedure TForm1.FormCreate(Sender:TObject);
begin
 fig:=1;
 RadioGroup1.ItemIndex:=0;
 DrawFigure;
end;

procedure TForm1.Button1Click(Sender:TObject);
begin
 fig:=1;
 DrawFigure;
end;

procedure TForm1.Button2Click(Sender:TObject);
begin
 fig:=2;
 DrawFigure;
end;

procedure TForm1.RadioGroup1Click(Sender:TObject);
begin
 DrawFigure;
end;

end.
