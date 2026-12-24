from PIL import Image,ImageDraw,ImageColor
import json, random as r, os, math
os.chdir(os.path.dirname(os.path.abspath(__file__)))
r.seed(24)
out='#211c32'
def tint(c,m):
 return '#%02x%02x%02x'%tuple(min(255,max(0,int(t*m))) for t in ImageColor.getrgb(c))
def box(x,y,w,h,c,o=None):d.rectangle((x,y,x+w-1,y+h-1),c,o)
def oval(x,y,w,h,c,o=None):d.ellipse((x-w,y-h,x+w,y+h),c,o)
def line(a,b,c,w=1):d.line([a,b],c,w)
def poly(a,c,o=None):d.polygon(a,c,o)
def layer(name,x,y):
 global d,im
 im=Image.new('RGBA',(56,72));d=ImageDraw.Draw(im);parts[name]=[x,y,im]
parts={}
def export():
 obj={}
 for k,(x,y,im) in parts.items():
  runs=[]
  for j in range(72):
   i=0
   while i<56:
    col=im.getpixel((i,j));z=i+1
    while z<56 and im.getpixel((z,j))==col:z+=1
    if col[3]:runs.append([i-x,j-y,z-i,'%02x%02x%02x'%col[:3]])
    i=z
  obj[k]=[x,y,runs]
 parts.clear()
 return obj
cast=[]
def hibiscus(x,y):
 for dx,dy in [(0,-2),(2,-1),(1,1),(-1,1),(-2,-1)]:oval(x+dx,y+dy,1,1,'#ff5539')
 box(x-1,y-1,2,2,'#ffdf59');box(x+1,y-2,1,1,'#fff6af')
for n in range(11):
 skin=['#f6b889','#eeb078','#cc916b','#b97750','#ffbd97','#f0b37f','#efb38b','#d49667','#f3ac7d','#eab58b','#eeb078'][n]
 hair=['#864625','#392538','#2a2433','#392630','#f3dea5','#d7a259','#925942','#653b27','#d85c24','#d8ccbe','#392538'][n]
 shirt=['#262538','#273149','#524976','#292739','#22726b','#c29262','#252437','#432e2a','#18573f','#aa678f','#f3e5bc'][n]
 jean=['#3c405c','#34405b','#292639','#5176a3','#e1b478','#426992','#a8bbc6','#211d29','#2d63b5','#563969','#34405b'][n]
 w=[10,9,10,9,10,16,10,14,18,13,9][n];h=[12,10,12,11,12,14,10,13,15,11,10][n];y=[23,19,25,22,21,21,19,23,23,21,19][n]
 for side in [-1,1]:
  x=28+side*(w//2)
  layer('Foot'+str(side),x,51)
  box(x-w//3-1,49,w*2//3+3,18,out);box(x-w//3,50,w*2//3+1,15,jean);box(x-w//3,51,2,12,tint(jean,1.3));box(x-w//3,54,w*2//3+1,3,tint(jean,.7))
  box(x-5,64,11,6,out);box(x-4,65,9,3,'#368ae0' if n==7 else '#534456');box(x-4,68,9,1,'#faf1d5');box(x+1,65,2,2,'#eeebdf')
 layer('Jacket',28,40)
 box(28-w,y+9,2*w+1,46-y,shirt,out);oval(28,45,w,10,shirt,out)
 box(29-w,y+11,2*w-1,39-y,shirt);box(29-w,y+11,3,36-y,tint(shirt,1.35));box(26+w,y+12,2,37-y,tint(shirt,.72));box(30-w,51,w*2-3,2,tint(shirt,.65))
 if n in [5,7,8]:
  oval(28,46,w+1,11,shirt,out);oval(25,43,w-3,8,tint(shirt,1.13))
  for x in [28-w//2,28+w//2]:oval(x,39,w//2,6,tint(shirt,.78));oval(x,37,w//2,6,shirt)
 if n in [0,1,3,4,7]:
  poly([(23,y+9),(33,y+9),(28,y+20)],'#f5eddf' if n==3 else tint(shirt,.53))
  box(28,y+14,1,39-y,'#938c91')
  if n==3:box(25,y+11,7,20,'#fff7e6')
  if n==0:
   for i in range(3):box(31+i*2,43-i,1,2+i,'#eee8da')
   box(21,46,5,1,'#48415a');box(30,46,6,1,'#eeeeef')
 if n==4:
  for x,j in [(22,40),(33,46),(23,49),(34,37)]:
   line((x-3,j+2),(x+3,j-4),'#62ca81',2);hibiscus(x,j)
  for t in (40,44,48,52):box(28,t,1,2,'#fff6bc')
  for t in [-1,1]:poly([(28+t,37),(28+7*t,31),(28+6*t,39)],'#4fc2a1','#142c3c')
 if n==9:
  poly([(24,34),(32,34),(40,54),(16,54)],'#eee0bd',out);box(23,43,11,6,'#cfb482')
 if n==10:
  box(24,27,9,10,skin);box(23,35,11,2,'#d7c6a9')
 if n==7:
  for t in [-1,1]:line((28+t*4,35),(28+t*5,47),'#a27e63')
  box(34,39,7,2,'#efe0c8');box(35,42,5,1,'#eee4c9')
 if n==6:box(33,50,1,6,'#efebd8');oval(33,57,2,2,'#fffbd9',out)
 if n==8:box(16,54,25,2,'#34334b');box(26,54,5,3,'#efb641',out)
 for side in [-1,1]:
  x=28+side*(w+1);j=y+11;end=59 if n in [1,10] else 54
  layer('Arm'+str(side),x,j+1)
  box(x-4,j,9,end-j-2,shirt,out);box(x-3,j+1,3,end-j-5,tint(shirt,1.38))
  if n==0:
   for t in (-2,0,2):box(x+t,j+2,1,end-j-7,'#eee3d7')
  oval(x,end-2,3,4,skin,out)
  if n==1:
   for t in [-2,0,2]:line((x+t,end),(x+t,end+4-abs(t)),skin)
  if n in [4,10]:
   box(x-3,j+7,7,end-j-9,skin);box(x-4,j+6,9,2,'#173c3d' if n==4 else skin)
   if n==4:hibiscus(x,j+3)
  if side==1 and n==7:
   line((x,53),(x-4,38),out,5);line((x,53),(x-4,38),'#827fa3',2)
   oval(x-4,36,5,5,'#c7c6dd',out);box(x-8,36,9,2,'#68607b')
  if side==1 and n==9:
   line((x,32),(x,64),'#be7242',3);box(x-5,61,12,7,'#ffc857',out)
  if side==1 and n in [2,4,6]:
   if n==2:
    box(x-4,28,10,28,'#47445b',out)
    for k in range(8):
     for t in range(3):box(x-2+2*t,30+3*k,1,2,'#bfc9de')
   elif n==4:
    box(x-2,39,4,10,'#255842',out);box(x-4,45,8,13,'#478049',out);box(x-3,49,6,5,'#ffcb71')
   else:poly([(x-1,56),(x-4,25),(x+3,25),(x+1,56)],'#b07446',out);box(x-2,28,1,12,'#ffd183')
 layer('Head',28,y+7)
 if n==4:box(14,14,29,20,hair,out)
 for s in [-1,1]:oval(28+s*h,y+1,3,4,skin,out)
 oval(28,y,h,h,skin,out);oval(28,y+3,h-1,h-3,skin)
 oval(28,y+5,h-2,h-5,tint(skin,.88));oval(27,y,h-2,h-3,skin)
 if n in [1,2,4]:
  for i in range(35):
   t=r.uniform(.2,2.94);x=28+int((h-2)*math.cos(t));j=y+int((h-2)*math.sin(t));box(x,j,1,1,tint(skin,.60))
 if n==0:
  for j in [17,12,8]:
   for i in range(14,44,4):
    z=j+int(.03*(i-28)**2)+r.randint(-2,1);u=r.randint(3,5)
    oval(i,z,u,u,tint(hair,.60),out);oval(i,z-1,u-1,u-1,hair);oval(i+1,z,2,2,tint(hair,.75));line((i-2,z-2),(i,z-3),tint(hair,1.53))
  for s in [-1,1]:
   x=28+s*13;oval(x,y+5,2,2,'#cdcbe4',out);box(x,y+4,1,3,'#ffffff');box(x-1,y,3,3,'white');box(x,y+1,2,4,'#e1f3fc')
 else:
  top=y-h
  oval(28,top+3,h+1,6,hair,out)
  for i in range(28-h,29+h,3):
   j=top+(3 if n==3 else r.randint(5,11));k=r.choice([-2,-1,1,2]);poly([(i,top),(i+3,top+2),(i+k,j)],tint(hair,r.uniform(.79,1.23)))
  line((22,top),(29,top-2),tint(hair,1.4),2)
  if n in [2,8]:
   d.arc((25-h,top-5,31+h,y+7),179,361,out,3)
   for s in [-1,1]:
    x=28+s*(h+1);box(x-2,y-4,6,11,'#645997' if n==8 else '#292536',out);box(x,y-2,1,6,'#ed6379' if n==2 else '#ac9ef4')
 for s in [-1,1]:
  x=28+s*5
  line((x-2,y-3),(x+2,y-3+s),tint(hair,.55),2)
  box(x-2,y,5,3,'#fff0d6');box(x-1,y,3,4,out);box(x-1,y,1,1,'white')
  if n in [0,2,3,5,9]:
   box(x-4,y-2,9,7,None,'#302b3d');box(x-3,y-1,2,1,'#ccffff')
 if n in [0,2,3,5,9]:box(27,y,3,1,out)
 oval(28,y+4,3 if n==8 else 1,2 if n==8 else 1,'#d27a55')
 line((25,y+6),(31,y+6),'#833d3a')
 if n in [5,8]:box(25,y+6,7,2,'#fff4d8');box(27,y+8,4,1,'#a7463c')
 if n in [1,10]:box(23,y+4,11,2,out);box(26,y+8,5,3,out)
 if n==0:
  box(24,y+6,9,1,'#a75248');box(25,y+7,7,1,'#df8a77')
  for x in [25,31]:
   box(x,y+6,1,3,'#665468');box(x+1,y+7,1,2,'#ecffff')
  box(20,y+5,1,1,'#743d36');box(35,y+5,1,1,'#914938')
  for x in [15,41]:
   oval(x,y+7,2,2,'#8894b0',out);box(x-1,y+7,3,1,'#fffefa');box(x-1,y,3,3,'#ffffff');box(x,y+1,2,4,'#e1f3fc')

 if n==5:
  for x in [17,31]:box(x,41,9,1,'#ac785a')
  box(27,39,2,11,'#aa7853');box(27,42,1,1,'#ece0aa');box(27,47,1,1,'#ece0aa')
 if n==7:
  for s in [-1,1]:
   oval(28+s*8,13,8,7,'#5d3520',out)
   for i in range(7):
    line((28+s*i,7),(28+s*(i+9),24-i//2),'#835130' if i%2 else '#472818',1)
  poly([(21,19),(28,9),(35,19)],skin)
 if n==9:
  oval(28,6,7,5,hair,out);box(22,9,13,2,'#975073')
 cast.append(export())
json.dump(cast,open('actors.json','w'))

