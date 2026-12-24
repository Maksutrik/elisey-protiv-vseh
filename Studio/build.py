import bpy,json,os,math,sys
root=os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0,root)
import pole_pixels
bpy.ops.wm.read_factory_settings(use_empty=True)
sc=bpy.context.scene
sc.frame_end=12;sc.render.fps=8
pal={}
for i,parts in enumerate(json.load(open(os.path.join(root,'actors.json')))):
 group=bpy.data.collections.new(['Елисей','Владимир','Тимур','Денис','Лёва','Иван','Виталий','Серёга','Димарик','Бабушка','Владимир в майке'][i]);sc.collection.children.link(group)
 for l,(k,(x,y,runs)) in enumerate(parts.items()):
  me=bpy.data.meshes.new(k);ob=bpy.data.objects.new(k,me);group.objects.link(ob)
  ob['actor']=i;ob['layer']=l
  vs=[];fs=[];cols=[];slots={}
  for a,b,w,c in runs:
   if c not in pal:
    m=bpy.data.materials.new('#'+c);m.diffuse_color=[(v/255)**2.2 for v in bytes.fromhex(c)]+[1];pal[c]=m
   if c not in slots:slots[c]=len(slots);me.materials.append(pal[c])
   t=len(vs);z= -b-1
   depth=4 if 'Arm' in k or 'Foot' in k else 8
   vs.extend([(a+dx,dy,z+dz) for dy in [-depth,depth] for dx,dz in [(0,0),(w,0),(w,1),(0,1)]])
   for face in [(0,1,2,3),(7,6,5,4),(0,4,5,1),(1,5,6,2),(2,6,7,3),(3,7,4,0)]:
    fs.append([v+t for v in face]);cols.append(slots[c])
  me.from_pydata(vs,[],fs);me.polygons.foreach_set('material_index',cols);me.update()
  for f in range(12):
   t=math.sin(math.pi*f/2);dance=f>=8;side=-1 if '-1' in k else 1
   bob=(abs(t)*(3 if dance else (2 if f>=4 else 1)))
   if i==6 and t<0:bob=0
   rot=0;dx=0
   if 'Foot' in k:
    rot=t*side*(.4 if dance else .24) if f>=4 else 0
    bob=max(0,side*t*3) if f>=4 else 0
   if 'Arm' in k:
    rot=side*(1.9+t*.85) if dance else side*(.1+.2*t if f>=4 else .06*t)
    if i==7 and side==1 and f<8:rot=-.18+t*.15
   if k=='Head':rot=t*(.22 if dance else .04);dx=2*t if dance else 0
   if i in [1,10] and f>=4:bob+=2
   ob.location=(i*72+x-28,-l*2,72-y+bob);ob.location.x+=dx;ob.rotation_euler.y=-rot
   ob.keyframe_insert(data_path='location',frame=f+1);ob.keyframe_insert(data_path='rotation_euler',frame=f+1)
for name,j in [('Idle',1),('Walk',5),('Dance',9)]:sc.timeline_markers.new(name,frame=j)
from mathutils import Euler
for area in bpy.context.screen.areas:
 if area.type=='VIEW_3D':
  s=area.spaces.active;s.region_3d.view_rotation=Euler((math.pi/2,0,0)).to_quaternion();s.region_3d.view_distance=147;s.region_3d.view_location=(72,0,36);s.region_3d.view_perspective='ORTHO';s.overlay.show_overlays=False;s.shading.light='FLAT';s.shading.color_type='MATERIAL'
sc.frame_set(1)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(root,'Actors.blend'),compress=True)
pole_pixels.atlas(os.path.join(root,'../Pole/art/actors.png'))

