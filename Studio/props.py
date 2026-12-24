from PIL import Image,ImageDraw
from pathlib import Path
art=Path(__file__).resolve().parents[1]/'Pole/art'
atlas=Image.new('RGBA',(64*16,64))
ink='#201931';cream='#fff0ce';gold='#ffc453';red='#f44555';shadow='#4d3755'
def rect(x,y,w,h,c,b=ink):d.rectangle((x,y,x+w-1,y+h-1),c,b,2)
def disk(x,y,w,h,c,b=ink):d.ellipse((x-w,y-h,x+w,y+h),c,b,2)
def poly(p,c):d.polygon(p,c,ink,2)
def bar(p,c,w=2):d.line(p,c,w)
for i in range(16):
 im=Image.new('RGBA',(64,64));d=ImageDraw.Draw(im)
 if i==0:
  rect(13,0,38,25,'#4e6041');rect(10,14,44,12,'#8e9255')
  rect(7,22,50,29,'#bf7550')
  for x in [9,20,31,42]:
   rect(x,29,14,28-(x//19),'#edaa70');rect(x+3,31,7,5,'#ffce94',None)
   rect(x+2,43,9,7,'#ffd3ab','#ad6044')
  disk(10,36,8,13,'#ed9966');rect(7,29,7,9,'#ffd3ab','#ad6044')
  bar([(13,20),(48,20)],gold)
 elif i==1:
  rect(15,0,33,23,'#50573e');rect(11,11,42,15,'#363044')
  rect(10,18,44,33,'#835033')
  for j in range(3):bar([(17,20+j*6),(44,24+j*6)],cream);bar([(44,20+j*6),(17,24+j*6)],cream)
  rect(6,42,52,19,ink)
  for j in range(5):rect(8+j*10,53,8,9,'#574257')
  disk(32,43,25,11,'#aa6541');bar([(16,40),(24,38),(43,38)],'#f5a66b',3)
 elif i==2:
  for y in [10,41]:
   rect(5,y,44,13,shadow)
   for x in range(8,49,6):rect(x,y+2,4,9,'#837989',None)
  rect(7,19,40,26,'#637545');rect(10,22,33,19,'#9dac5e')
  disk(27,31,14,13,'#708041');rect(32,27,30,9,'#a6b55f');rect(55,25,8,13,'#687744')
  poly([(15,26),(21,33),(28,26),(21,39)],gold)
 elif i==3:
  poly([(14,50),(20,57),(52,22),(43,12)],'#4a435c');disk(46,17,14,14,'#84859f')
  for x in range(37,56,5):bar([(x,11),(x,24)],cream)
  bar([(33,18),(57,18)],ink,3);bar([(27,33),(35,40)],red,4)
 elif i==4:
  poly([(24,3),(39,3),(40,21),(47,29),(47,57),(43,61),(19,61),(16,57),(16,29),(23,21)],'#255944')
  rect(22,3,19,8,'#d68744');rect(17,29,29,24,'#f8db95')
  disk(31,40,9,9,'#436440');bar([(23,33),(31,41),(39,33)],cream)
  bar([(31,33),(31,46)],'#ffa038',3);bar([(18,50),(44,50)],'#ed551d',4)
 elif i==5:
  for x,y,w in [(32,45,24),(35,31,17),(31,21,11),(35,12,7)]:
   disk(x,y,w,10,'#9a552f');bar([(x-w//2,y-6),(x+2,y-6)],'#e5a060',3)
  for x in [24,41]:disk(x,38,4,5,cream)
 elif i==6:
  for w,c in [(10,ink),(6,'#ff94e4')]:
   bar([(22,45),(22,18),(52,11),(52,39)],c,w)
  for x,y in [(15,47),(45,41)]:disk(x,y,11,8,'#ff9bdf')
  bar([(20,24),(52,17)],ink,3)
 elif i==7:
  poly([(2,30),(9,24),(25,28),(51,22),(60,24),(62,38),(50,40),(25,34),(9,37),(2,33)],'#ba7043')
  bar([(28,29),(56,25)],'#fadb93',3)
  for x in range(10,23,4):bar([(x,28),(x,34)],cream)
 elif i in [8,9,10,11]:
  col=['#fdaf5e','#7dfec1','#9d84ed','#ff5e39'][i-8]
  if i==8:
   disk(32,33,26,21,'#b57149')
   for x in (11,45):poly([(x,30),(x-4,9),(x+12,23)],col)
   disk(33,43,16,10,col)
   for x in (25,40):disk(x,44,2,3,ink)
  if i==9:
   poly([(10,55),(15,19),(30,6),(45,19),(54,55)],'#398d76');disk(31,28,15,12,ink)
   rect(24,38,15,6,cream);rect(29,34,6,15,cream)
   rect(47,4,6,19,cream);rect(41,10,17,6,cream)
  if i==10:
   for j in range(4):
    y=16+j*10;bar([(6,y-7),(18,y),(44,y),(57,y-7)],ink,7);bar([(6,y-7),(18,y),(44,y),(57,y-7)],col,3)
   disk(32,29,17,22,'#60478d');disk(32,51,7,5,red)
  if i==11:
   bar([(31,22),(38,9),(47,9)],ink,6);disk(50,9,7,7,gold,red)
   disk(32,37,23,22,shadow);bar([(18,41),(31,51),(43,41)],col,4)
  for x in [21,40]:disk(x,29,5,6,col if i!=8 else cream);disk(x,29,2,3,ink)
 elif i==12:
  rect(17,8,30,48,'#502f38')
  for y in [14,27,40]:rect(19,y,26,8,'#ad7555')
  rect(28,18,8,28,gold);rect(18,27,28,8,gold)
 elif i==13:
  disk(32,32,28,28,'#257667');disk(32,32,22,22,'#62b684');bar([(17,34),(29,46),(46,17)],cream,6)
 elif i==14:
  disk(32,32,24,24,'#87475d')
  for j in [17,25,33,41]:bar([(j,17),(j,47)],gold,4)
  bar([(12,23),(52,23)],cream,5);bar([(12,39),(52,39)],cream,5)
 else:
  disk(32,32,23,23,'#472e42');disk(32,32,16,16,'#f84d29');disk(32,32,8,8,'#ffe792')
 atlas.paste(im,(i*64,0))
atlas.save(art/'props.png')

