from PIL import Image,ImageDraw,ImageColor
import os,random as r,math
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)),'../Pole/art'))
r.seed(318)
R=r.randint;C=r.choice
def mix(a,b,t):return tuple(int(u*(1-t)+v*t) for u,v in zip(ImageColor.getrgb(a),ImageColor.getrgb(b)))
def rect(x,y,w,h,c):d.rectangle((x,y,x+w-1,y+h-1),c)
def e(x,y,w,h,c,o=None):d.ellipse((x-w,y-h,x+w,y+h),c,o)
def p(a,c,o=None):d.polygon(a,c,o)
def line(a,c,w=1):d.line(a,c,width=w)
def tree(x,y,s,cols):
 rect(x-2,y-s,5,s,'#704233')
 for t in range(4):
  b=y-int(t*s*.17)-s//9;j=b-int(s*.45);w=int(s*(.29-.045*t))
  p([(x-w,b),(x,j),(x+w,b)],cols[0]);p([(x-w,b-3),(x,j),(x+3,b-7)],cols[1]);line([(x-w,b-3),(x,j)],cols[2],2)
def grass(x,y,pal,u):
 for _ in range(u):
  a=x+R(-6,6);b=y+R(-2,2);z=R(2,6)
  line([(a,b),(a+R(-2,2),b-z)],C(pal))
def flower(x,y,s=1):
 line([(x,y),(x-1,y-5*s)],'#38734b',s)
 rect(x,y-3*s,3*s,s,'#a4c848')
 col=C(['#fff9ce','#fffbed','#ffbe44','#ff8061','#cdadff'])
 rect(x-3*s,y-6*s,5*s,2*s,col);rect(x-2*s,y-7*s,3*s,4*s,col);rect(x-s,y-6*s,s*2,s*2,'#ee9133')
im=Image.new('RGB',(640,360));d=ImageDraw.Draw(im)
for y in range(222):rect(0,y,640,1,mix('#3585c5','#ffe799',int(y/3)*3/222))
for i in range(8,0,-1):e(454,112,29+6*i,29+6*i,mix('#ffefae','#98c4bd',i/9))
e(454,112,30,30,'#ffffcd')
for x,y,s in [(35,57,20),(200,25,11),(318,83,22),(563,56,22),(398,138,12),(110,146,23),(513,117,13),(640,139,23)]:
 for j in range(14):
  a=x+R(-s*3,s*3);b=y-R(0,s//3);w=R(6,s+6);h=R(4,s)
  for z,col in [(3,'#f8bc92'),(0,'#ffdea4'),(-3,'#fff7cf')]:e(a,b+z,w,h,col)
 rect(x-3*s,y+s//2,6*s,s//2,'#ffebc1')
 for _ in range(8):rect(x+R(-4*s,4*s),y+R(s//2,s),R(6,42),2,'#fff1c8')
for i,col in enumerate(['#a492a4','#737e9b','#476d87']):
 last=200
 for x in range(641):
  j=int(151+27*i+14*math.sin(x*.025+i)+12*math.sin(x*.011+i*5)+6*math.cos(x*.055)+R(-2,2))
  rect(x,j,1,250-j,col)
  if i==0 and j<144:rect(x,j,1,144-j+R(1,8),'#f8c298')
  if i==2 and R(0,4)==0:tree(x,j+5,R(8,23),['#476d73','#537e75','#759982'])
for i,col in enumerate(['#afba50','#839d3e','#558739','#336d45']):
 for x in range(640):
  j=int(205+i*17+10*math.sin(x*.017+i)+R(-2,2));rect(x,j,1,360-j,col)
  if i<3 and R(0,3)==0:rect(x,j+R(1,13),R(3,14),1,'#c7ce62')
for x in [0,20,45,63,295,334,351,546,577,608,630]:tree(x,244+R(-9,6),R(43,97),['#214453','#296151','#689042'])
for x in range(-10,660,30):
 y=249+int(4*math.cos(x*.026))
 for z in [y-10,y-4]:rect(x,z,31,5,'#694137');rect(x,z,31,2,'#db9247')
 rect(x,y-16,6,22,'#4e3437');rect(x,y-16,4,19,'#ad6135');rect(x,y-17,5,3,'#ffbd67')
for y in range(252,360):
 rect(0,y,640,1,mix('#9db845','#225444',int((y-252)/7)*7/108))
 t=(y-252)/108;x=442+int(37*math.sin(t*5));w=int(15+155*t)
 rect(x-w,y,w*2,1,C(['#da924f','#efb960','#f4be6c']))
 for _ in range(18):
  a=R(0,639)
  if abs(a-x)>w-2:grass(a,y,['#bed340','#759339','#538334','#387343'],4)
  else:rect(a,y,R(1,6),1,'#ffd688')
for _ in range(265):
 x=R(0,640);y=R(267,362)
 if abs(x-440)>100:flower(x,y,1 if y<325 else C([1,2]))
for x,y in [(5,360),(615,360),(280,380)]:
 for _ in range(120):
  a=x+R(-57,57);b=y+R(-26,12);e(a,b,6,5,C(['#183c3f','#245040','#326737']))
  if R(0,3)==0:flower(a,b,2)
im.save('menu.png')
im=Image.new('RGB',(1536,1024),'#78ab50');d=ImageDraw.Draw(im)
for _ in range(3600):
 x=R(0,1536);y=R(0,1024);col=C(['#84b350','#7eae4b','#73a44e','#73a149','#8ab853'])
 for j in range(5):e(x+R(-30,30),y+R(-14,14),R(10,32),R(4,17),col)
for _ in range(16000):
 x=R(0,1536);y=R(0,1024)
 if R(1,6)==1:grass(x,y,['#a0c857','#59964d','#518947','#91be4c'],5)
 else:rect(x,y,R(1,5),R(1,2),C(['#689e4d','#93bc53','#97c554']))
for _ in range(280):
 x=R(0,1536);y=R(0,1024)
 if R(0,3):
  for k in range(R(2,6)):flower(x+R(-12,12),y+R(-7,7))
 else:
  e(x,y,9,3,'#528447');e(x,y-3,6,4,'#596c6a');e(x-1,y-5,5,2,'#a3af8f')
for x in range(95,1441,24):
 for y in [95,926]:
  rect(x,y-5,24,5,'#714438');rect(x,y-6,24,2,'#eaaf59');rect(x,y-10,5,16,'#603834');rect(x,y-11,4,9,'#be7941')
for y in range(96,928,16):
 for x in [96,1440]:rect(x,y-8,5,18,'#724239');rect(x,y-9,6,5,'#db9754')
for _ in range(660):
 x=R(0,1536);y=R(0,1024)
 if x<85 or x>1451 or y<85 or y>973:tree(x,y,R(31,60),['#285248','#347546','#71a23e'])
im.save('field.png')
im=Image.new('RGBA',(384,64));d=ImageDraw.Draw(im)
ink='#261e37'
for n,col in enumerate(['#98cf50','#b98cea','#dc7551','#7adebd','#f2d9a1','#649ac3','#b88050','#bd5373','#a494d1','#ed663f','#48608c','#b36bd1']):
 for f in range(2):
  x=16+n*32;y=16+32*f
  shade=mix(col,'#29193c',.48)
  for s in [-1,1]:
   if n in [1,7,11]:
    t=y-11+f*10;p([(x,y+2),(x+s*7,t),(x+s*15,t-2),(x+s*13,y+6),(x+s*8,y+3),(x+s*6,y+9)],col,ink)
   if n in [0,2,6,9]:p([(x,y),(x+s*14,y-10),(x+s*11,y-1),(x,y+4)],col,ink)
   if n not in [1,3,7,11]:rect(x+s*4-2,y+8+(1 if (s==1)==f else -1),6,5,ink)
  e(x,y+5,8,6,shade,ink);e(x,y-2,9,8,col,ink)
  if n==3:e(x,y+3,12,8,col,ink);rect(x-7,y-5,5,2,'white')
  if n==4:rect(x-5,y+2,11,5,col);rect(x-4,y+3,10,1,ink)
  if n in [5,8,10]:p([(x-11,y-3),(x-6,y-11),(x+1,y-15),(x+8,y-9),(x+11,y-3)],shade,ink);rect(x-10,y-5,21,3,col);rect(x-1,y-11,3,10,'#ffc450')
  for s in [-1,1]:
   if n in [6,9,10,11]:p([(x+s*6,y-7),(x+s*11,y-14),(x+s*11,y-5)],'#ffe1aa',ink)
   a=x+s*4;e(a,y,3,3,ink);rect(a-1,y-1,2,2,'#ffcf47' if n>5 else '#fffbdd')
   if n in [0,1,2,6,9]:p([(a-2,y+4),(a+1,y+4),(a,y+7)],'#ffefbb')
  if n in [2,6,8,10]:line([(x+7,y+9),(x+12,y-7)],ink,3);rect(x+8,y-9,7,6,'#ffe7a7' if n!=8 else '#d79aff')
im.save('mobs.png')

