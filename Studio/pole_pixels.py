bl_info={"name":"Pole Pixel Studio","author":"Pole","version":(1,0,0),"blender":(4,3,0),"category":"Animation","location":"3D View > N > Pixels"}
import bpy,math,os,zlib,struct
from mathutils import Vector
def atlas(path):
 scene=bpy.context.scene
 old=scene.frame_current
 width,height=56*12,72*(1+max(o['actor'] for o in scene.objects if 'actor' in o))
 buf=bytearray(width*height*4)
 objs=sorted([o for o in scene.objects if "actor" in o and o.type=='MESH'],key=lambda o:o['layer'])
 for f in range(12):
  scene.frame_set(f+1)
  for ob in objs:
   mesh=ob.data
   i=ob['actor']
   m=ob.matrix_world
   verts=[(p.x-i*72+28,72-p.z) for p in (m@v.co for v in mesh.vertices)]
   for face in mesh.polygons:
    if face.normal.y>-.9: continue
    pts=[verts[k] for k in face.vertices]
    col=bytes.fromhex(ob.material_slots[face.material_index].material.name[1:7]+'ff')
    for y in range(max(0,int(min(p[1] for p in pts))),min(72,math.ceil(max(p[1] for p in pts)))):
     mid=y+.5
     cuts=[x+(u-x)*(mid-v)/(w-v) for (x,v),(u,w) in zip(pts,pts[1:]+pts[:1]) if min(v,w)<=mid<max(v,w)]
     if len(cuts)<2:continue
     for x in range(max(0,math.ceil(min(cuts)-.5)),min(56,math.ceil(max(cuts)-.5))):
      b=((i*72+y)*width+56*f+x)*4
      buf[b:b+4]=col
 scene.frame_set(old)
 def chunk(k,data):
  return struct.pack('>I',len(data))+k+data+struct.pack('>I',zlib.crc32(k+data))
 raw=b''.join(b'\0'+buf[j:j+width*4] for j in range(0,len(buf),width*4))
 with open(path,'wb') as out:
  out.write(b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',width,height,8,6,0,0,0))+chunk(b'IDAT',zlib.compress(raw,9))+chunk(b'IEND',b''))
class POLE_OT_export(bpy.types.Operator):
 bl_idname="pole.atlas"
 bl_label="Export actors.png"
 def execute(self,context):
  if not any('actor' in o for o in context.scene.objects):return {'CANCELLED'}
  atlas(bpy.path.abspath(context.scene.pole_target))
  self.report({'INFO'},'Atlas exported')
  return {'FINISHED'}
class POLE_OT_snap(bpy.types.Operator):
 bl_idname="pole.snap"
 bl_label="Snap selection to pixels"
 bl_options={'UNDO','REGISTER'}
 def execute(self,context):
  for o in context.selected_objects:
   o.location.x=round(o.location.x);o.location.z=round(o.location.z)
  return {'FINISHED'}
class POLE_PT_panel(bpy.types.Panel):
 bl_space_type='VIEW_3D'
 bl_region_type='UI'
 bl_category='Pixels'
 bl_label='Pole Pixel Studio'
 def draw(self,context):
  self.layout.operator('pole.snap')
  self.layout.prop(context.scene,'pole_target',text='Atlas')
  self.layout.operator('pole.atlas')
classes=(POLE_OT_export,POLE_OT_snap,POLE_PT_panel)
def register():
 for c in classes:bpy.utils.register_class(c)
 bpy.types.Scene.pole_target=bpy.props.StringProperty(default="//../Pole/art/actors.png",subtype='FILE_PATH')
def unregister():
 del bpy.types.Scene.pole_target
 for c in reversed(classes):bpy.utils.unregister_class(c)

